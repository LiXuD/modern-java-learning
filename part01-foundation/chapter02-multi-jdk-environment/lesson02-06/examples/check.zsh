#!/bin/zsh
# Run one lesson step per invocation. Keep each run in a fresh directory.
set -euo pipefail
step=${1:-A}
case "$step" in
  A|B|C|preview|all) ;;
  *) print -u2 'usage: zsh check.zsh [A|B|C|preview|all]'; exit 2 ;;
esac
lesson=${0:A:h:h}
src="$lesson/examples/src/main/java/lab/VersionProbe.java"
work=$(mktemp -d)
print "work=$work"
J25=${J25:-$(/usr/libexec/java_home -F -v 25)}
"$J25/bin/javac" -version

inspect() {
  local file=$1 expected=$2 details
  od -An -tx1 -N8 "$file"
  details=$("$J25/bin/javap" -J-Duser.language=en -v "$file")
  print -r -- "$details" | grep -E '(minor|major) version:'
  local minor=$(print -r -- "$details" | awk '/minor version:/ {print $3}')
  local major=$(print -r -- "$details" | awk '/major version:/ {print $3}')
  [[ "$major.$minor" == "$expected" ]] || { print -u2 "expected $expected"; exit 1; }
}

run_probe() {
  local jdk=$1 cp=$2 runtime=$3 resource=$4 result
  result=$("$jdk/bin/java" -cp "$cp" lab.VersionProbe)
  print -r -- "$result"
  grep -Fx "java.class.version=$runtime" <<< "$result" >/dev/null
  grep -Fx "resource.version=$resource" <<< "$result" >/dev/null
}

expect_version_error() {
  local result rc
  if result=$("$@" 2>&1); then
    print -u2 "Unexpected success: $result"
    exit 1
  else
    rc=$?
  fi
  print -r -- "$result"
  print "exit=$rc"
  [[ "$result" == *UnsupportedClassVersionError* && "$result" != *'entered main'* ]] || exit 1
}

if [[ "$step" != preview ]]; then
  for v in 8 11 17; do
    print "release=$v"
    "$J25/bin/javac" --release "$v" -d "$work/$v" "$src"
    inspect "$work/$v/lab/VersionProbe.class" "$((44 + v)).0"
  done
fi

if [[ "$step" == (B|C|all) ]]; then
  J8=${J8:-$(/usr/libexec/java_home -F -v 1.8)}
  "$J8/bin/java" -version
  "$J25/bin/java" -version
fi

if [[ "$step" == (B|all) ]]; then
  mkdir "$work/native8"
  "$J8/bin/javac" -version
  "$J8/bin/javac" -d "$work/native8" "$src"
  inspect "$work/native8/lab/VersionProbe.class" 52.0
  run_probe "$J8" "$work/native8" 52.0 52.0
  for v in 8 11 17; do
    print "Java 8 / release $v"
    if [[ $v == 8 ]]; then
      run_probe "$J8" "$work/$v" 52.0 52.0
    else
      expect_version_error "$J8/bin/java" -cp "$work/$v" lab.VersionProbe
    fi
    print "Java 25 / release $v"
    run_probe "$J25" "$work/$v" 69.0 "$((44 + v)).0"
  done
fi

if [[ "$step" == (C|all) ]]; then
  jarfile="$work/probe.jar"
  "$J25/bin/jar" --create --file "$jarfile" -C "$work/8" . --release 17 -C "$work/17" .
  "$J25/bin/jar" tf "$jarfile"
  unzip -p "$jarfile" META-INF/MANIFEST.MF | grep -i 'Multi-Release: true'
  run_probe "$J8" "$jarfile" 52.0 52.0
  run_probe "$J25" "$jarfile" 69.0 61.0
fi

if [[ "$step" == (preview|all) ]]; then
  J21=${J21:-$(/usr/libexec/java_home -F -v 21)}
  "$J21/bin/javac" -version
  "$J21/bin/javac" --enable-preview --release 21 -d "$work/preview" \
    "$lesson/../../../preview-lab/jdk21/lesson01-05/Template21.java"
  inspect "$work/preview/Template21.class" 65.65535
  expect_version_error "$J21/bin/java" -cp "$work/preview" Template21
  "$J21/bin/java" --enable-preview -cp "$work/preview" Template21 | grep -Fx 'Hello, Java!'
  expect_version_error "$J25/bin/java" --enable-preview -cp "$work/preview" Template21
fi
print "$step checks=PASS"
