from docker.io/kepocnhh/gradle-9-arm64:1-a

#

env MAVEN_VERSION='3.10.2'
env MAVEN_HOME="/opt/apache-maven-${MAVEN_VERSION}"
env PATH="${PATH}:${MAVEN_HOME}/bin"

run TMP_PATH="$(mktemp -d)" \
 && curl -m 32 -L "https://dlcdn.apache.org/maven/maven-3/${MAVEN_VERSION}/binaries/apache-maven-${MAVEN_VERSION}-bin.zip" \
  -o "${TMP_PATH}/gradle-${GRADLE_VERSION}.zip" \
 && unzip -d '/opt/' "${TMP_PATH}/gradle-${GRADLE_VERSION}.zip" && rm -rf "${TMP_PATH}" \
 && mvn --version

#
