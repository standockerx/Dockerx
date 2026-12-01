from docker.io/kepocnhh/debian-trixie-amd64:16-a

#

env ASSERTS_VERSION='0.1.2'
env ASSERTS_HOME="/opt/Bashx.Asserts-${ASSERTS_VERSION}"
env asserts="${ASSERTS_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)"; \
 curl -m 8 -L "https://github.com/stanbashx/Bashx.Asserts/releases/download/${ASSERTS_VERSION}/Bashx.Asserts-${ASSERTS_VERSION}.zip" \
 -o "${TMP_PATH}" && unzip -d "/opt/Bashx.Asserts-${ASSERTS_VERSION}" "${TMP_PATH}" && rm "${TMP_PATH}"

#

env MOCKS_VERSION='0.0.6'
env MOCKS_HOME="/opt/Bashx.Mocks-${MOCKS_VERSION}"
env mocks="${MOCKS_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)"; \
 curl -m 8 -L "https://github.com/stanbashx/Bashx.Mocks/releases/download/${MOCKS_VERSION}/Bashx.Mocks-${MOCKS_VERSION}.zip" \
 -o "${TMP_PATH}" && unzip -d "/opt/Bashx.Mocks-${MOCKS_VERSION}" "${TMP_PATH}" && rm "${TMP_PATH}"

#

env CHECKS_VERSION='0.0.8'
env CHECKS_HOME="/opt/Bashx.Checks-${CHECKS_VERSION}"
env checks="${CHECKS_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)"; \
 curl -m 8 -L "https://github.com/stanbashx/Bashx.Checks/releases/download/${CHECKS_VERSION}/Bashx.Checks-${CHECKS_VERSION}.zip" \
 -o "${TMP_PATH}" && unzip -d "/opt/Bashx.Checks-${CHECKS_VERSION}" "${TMP_PATH}" && rm "${TMP_PATH}"

#

env HASHES_VERSION='0.0.1'
env HASHES_HOME="/opt/Bashx.Hashes-${HASHES_VERSION}"
env hashes="${HASHES_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)"; \
 curl -m 8 -L "https://github.com/stanbashx/Bashx.Hashes/releases/download/${HASHES_VERSION}/Bashx.Hashes-${HASHES_VERSION}.zip" \
 -o "${TMP_PATH}" && unzip -d "/opt/Bashx.Hashes-${HASHES_VERSION}" "${TMP_PATH}" && rm "${TMP_PATH}"

env SECRETS_VERSION='0.0.3'
env SECRETS_HOME="/opt/Bashx.Secrets-${SECRETS_VERSION}"
env secrets="${SECRETS_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)"; \
 curl -m 8 -L "https://github.com/stanbashx/Bashx.Secrets/releases/download/${SECRETS_VERSION}/Bashx.Secrets-${SECRETS_VERSION}.zip" \
 -o "${TMP_PATH}" && unzip -d "/opt/Bashx.Secrets-${SECRETS_VERSION}" "${TMP_PATH}" && rm "${TMP_PATH}"

#

env GITHUBX_VERSION='0.1.0'
env GITHUBX_HOME="/opt/Bashx.GitHubx-${GITHUBX_VERSION}"
env ghx="${GITHUBX_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)"; \
 curl -m 8 -L "https://github.com/stanbashx/Bashx.GitHubx/releases/download/${GITHUBX_VERSION}/Bashx.GitHubx-${GITHUBX_VERSION}.zip" \
 -o "${TMP_PATH}" && unzip -d "/opt/Bashx.GitHubx-${GITHUBX_VERSION}" "${TMP_PATH}" && rm "${TMP_PATH}"

env TGBOTS_VERSION='0.0.9'
env TGBOTS_HOME="/opt/Bashx.TelegramBots-${TGBOTS_VERSION}"
env tgbots="${TGBOTS_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)"; \
 curl -m 8 -L "https://github.com/stanbashx/Bashx.TelegramBots/releases/download/${TGBOTS_VERSION}/Bashx.TelegramBots-${TGBOTS_VERSION}.zip" \
 -o "${TMP_PATH}" && unzip -d "/opt/Bashx.TelegramBots-${TGBOTS_VERSION}" "${TMP_PATH}" && rm "${TMP_PATH}"

#

env CIX_VERSION='0.4.6-UNSTABLE'
env CIX_HOME="/opt/CIx-${CIX_VERSION}"
env cix="${CIX_HOME}/src/main/bash"

run TMP_PATH="$(mktemp)" \
 && curl -m 32 -f -L "https://github.com/stancix/CIx/releases/download/${CIX_VERSION}/CIx-${CIX_VERSION}.tar.gz" -o "${TMP_PATH}" \
 && mkdir "${CIX_HOME}" \
 && tar -xf "${TMP_PATH}" -C "${CIX_HOME}" && rm "${TMP_PATH}"

#

env USER='worker'
env GROUP='workers'
env LOGNAME="${USER}"
env HOME="/home/${USER}"

run mkdir -p "${HOME}" \
 && groupadd --gid 1000 "${GROUP}" \
 && useradd --uid 1000 --gid "${GROUP}" --home-dir "${HOME}" --shell '/usr/local/bin/bash' "${USER}" \
 && chown -R "${USER}:${GROUP}" "${HOME}"

user "${USER}:${GROUP}"

#

env CIX_WORKDIR="${HOME}/.local/src/cix"
env CIX_SHARED="${HOME}/.local/share/cix"

run mkdir -p "${CIX_WORKDIR}" \
 && mkdir -p "${CIX_SHARED}"

workdir "${CIX_WORKDIR}"

#
