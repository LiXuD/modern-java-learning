#!/bin/zsh
# macOS. Run each comparison in a fresh output directory.
set -eu
setopt pipefail
cd "${0:A:h}"
jdk8=${J8:-$(/usr/libexec/java_home -v 1.8)}
modern=${MODERN:-$(/usr/libexec/java_home -v 25)}
src=src/main/java/lab
out=$(mktemp -d)
echo "output=$out"
"$jdk8/bin/java" -version
"$modern/bin/javac" -version
mkdir "$out"/{baseline,target,release,strip,modern}
"$jdk8/bin/javac" -d "$out/baseline" "$src/FlipProbe.java"
"$modern/bin/javac" -source 8 -target 8 -d "$out/target" "$src/FlipProbe.java"
"$modern/bin/javac" --release 8 -d "$out/release" "$src/FlipProbe.java"

for mode in baseline target release; do
  echo "=== $mode ==="
  "$modern/bin/javap" -v "$out/$mode/lab/FlipProbe.class" > "$out/$mode.txt"
  grep -E 'minor version: 0$' "$out/$mode.txt"
  grep -E 'major version: 52$' "$out/$mode.txt"
  if [[ $mode == target ]]; then
    grep -F 'invokevirtual' "$out/$mode.txt" | grep -F 'flip:()Ljava/nio/ByteBuffer;'
    if "$jdk8/bin/java" -cp "$out/$mode" lab.FlipProbe > "$out/failure.txt" 2>&1; then
      echo 'Expected a linkage failure on Java 8' >&2
      exit 1
    fi
    grep -E 'NoSuchMethodError.*flip' "$out/failure.txt"
    "$modern/bin/java" -cp "$out/$mode" lab.FlipProbe | grep -x 'value=42'
  else
    grep -F 'invokevirtual' "$out/$mode.txt" | grep -F 'flip:()Ljava/nio/Buffer;'
    "$jdk8/bin/java" -cp "$out/$mode" lab.FlipProbe | grep -x 'value=42'
  fi
done

if "$modern/bin/javac" -XDrawDiagnostics --release 8 -d "$out/strip" "$src/StripProbe.java" > "$out/strip.txt" 2>&1; then
  echo 'Unexpected Java 11 API accepted for Java 8' >&2
  exit 1
fi
grep -E 'cant.resolve.*strip' "$out/strip.txt"
"$modern/bin/javac" --release 11 -d "$out/modern" "$src/StripProbe.java"
"$modern/bin/java" -cp "$out/modern" lab.StripProbe | grep -x Java
echo 'checks=PASS'
