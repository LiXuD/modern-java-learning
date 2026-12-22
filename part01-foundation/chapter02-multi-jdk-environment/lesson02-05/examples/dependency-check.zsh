#!/bin/zsh
# Run from the course checkout. Requires locally cached Maven plugins.
set -eu
setopt pipefail
J8=${J8:-$(/usr/libexec/java_home -v 1.8)}
J21=${J21:-$(/usr/libexec/java_home -v 21)}
J25=${J25:-$(/usr/libexec/java_home -v 25)}
maven=${MVN:-$(command -v mvn)}
ref="${0:A:h}/../../lesson02-04/examples/toolchain-lab"
lab=$(mktemp -d)
echo "output=$lab"
cd "$lab"
mkdir -p app/src/main/java/lab lib/src/main/java/lab
"$J21/bin/javac" -version
"$J8/bin/java" -version
sed "s|REPLACE_WITH_JDK_21_HOME|$J21|" "$ref/toolchains.example.xml" > toolchains.xml
cp "$ref/empty-toolchains.xml" .

# A local reactor supplies the ordinary JAR without publishing or installing it.
cat > pom.xml <<'XML'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>learning.java</groupId><artifactId>compat-lab</artifactId><version>1</version>
  <packaging>pom</packaging>
  <modules><module>lib</module><module>app</module></modules>
</project>
XML

write_module_pom() {
  local module=$1 artifact=$2 version=$3 release=$4 dependency=$5
  cat > "$module/pom.xml" <<XML
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>learning.java</groupId><artifactId>$artifact</artifactId><version>$version</version>
  $dependency
  <build><plugins>
    <plugin>
      <artifactId>maven-toolchains-plugin</artifactId><version>3.2.0</version>
      <executions><execution><goals><goal>toolchain</goal></goals></execution></executions>
      <configuration><toolchains><jdk><version>[21,22)</version></jdk></toolchains></configuration>
    </plugin>
    <plugin>
      <artifactId>maven-compiler-plugin</artifactId><version>3.13.0</version>
      <configuration>
        <release>$release</release><source>$release</source><target>$release</target>
      </configuration>
    </plugin>
  </plugins></build>
</project>
XML
}
write_module_pom lib asset-utils 3.0.0 17 ''
write_module_pom app asset-app 1 8 '<dependencies><dependency>
    <groupId>learning.java</groupId><artifactId>asset-utils</artifactId><version>3.0.0</version>
  </dependency></dependencies>'

cat > lib/src/main/java/lab/AssetUtils.java <<'JAVA'
package lab;
public class AssetUtils {
    public static String code() { return "asset=42"; }
}
JAVA
cat > app/src/main/java/lab/App.java <<'JAVA'
package lab;
public class App {
    public static void main(String[] args) {
        System.out.println("started=" + System.getProperty("java.version"));
        if (args.length > 0) System.out.println(AssetUtils.code());
    }
}
JAVA
JAVA_HOME="$J25" "$maven" -V -o -t toolchains.xml -gt empty-toolchains.xml \
  -Dmaven.test.skip=true package > build.log 2>&1 || {
    echo "Maven failed. Check $lab/build.log for missing plugins or toolchains." >&2
    exit 1
  }
grep -E 'Apache Maven|Java version:|Toolchain in maven-compiler-plugin|forked.*release|BUILD SUCCESS' build.log
app=app/target/asset-app-1.jar
cpair="${app}:lib/target/asset-utils-3.0.0.jar"
"$J25/bin/javap" -v -cp "$cpair" lab.App | grep 'major version: 52$'
"$J25/bin/javap" -v -cp "$cpair" lab.AssetUtils | grep 'major version: 61$'

# No argument exercises startup only. An argument triggers the dependency.
"$J25/bin/java" -cp "$cpair" lab.App invoke | grep -x 'asset=42'
"$J8/bin/java" -cp "$cpair" lab.App | grep '^started=1\.8'
if "$J8/bin/java" -cp "$cpair" lab.App invoke > run.log 2>&1; then
  echo 'Expected a dependency loading failure' >&2
  exit 1
fi
grep 'UnsupportedClassVersionError: lab/AssetUtils' run.log

# Rebuild only our own sample library. Keep the application JAR unchanged.
"$J21/bin/javac" --release 8 -d fixed lib/src/main/java/lab/AssetUtils.java
"$J21/bin/jar" cf utils8.jar -C fixed .
"$J8/bin/java" -cp "${app}:utils8.jar" lab.App invoke | grep -x 'asset=42'
echo 'checks=PASS'
