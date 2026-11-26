arg DOCKERX_ARCH

from docker.io/kepocnhh/java-21-${DOCKERX_ARCH}:1-a

#

env GRADLE_VERSION='9.5.1'
env GRADLE_HOME="/opt/gradle-${GRADLE_VERSION}"
env PATH="${PATH}:${GRADLE_HOME}/bin"

run TMP_PATH="$(mktemp -d)" \
 && curl -m 32 -L "https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip" \
  -o "${TMP_PATH}/gradle-${GRADLE_VERSION}.zip" \
 && unzip -d '/opt/' "${TMP_PATH}/gradle-${GRADLE_VERSION}.zip" && rm -rf "${TMP_PATH}" \
 && gradle --version

#
