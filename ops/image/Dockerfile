# Agent image for Achates: JDK 21, Node 22, Claude Code, Codex CLI, tools for the build. Built by ops/build-image.
# Lean (elan) and Gradle caches live in the achates-cache volume (/cache), installed on Day 0 (RUNBOOK.md).
# The JDK is pinned: the gate's probe hashes /opt/java/openjdk/release with its quiet CPU (docs/notes/probe.md), so a new JDK needs a new measurement.
FROM eclipse-temurin:21.0.12.1_1-jdk-noble

ARG UID=1000
ARG GID=1000
# Versions whose command-line flags ops/ was checked against (2026-11-20, RUNBOOK Day 0 step 7: one session per model, all success). Override with ops/build-image.
ARG CLAUDE_CODE_VERSION=2.1.330
ARG CODEX_VERSION=0.171.0

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      git make curl ca-certificates gnupg unzip zip xz-utils jq ripgrep less procps tini \
 && curl -fsSL https://deb.nodesource.com/setup_22.x | bash - \
 && apt-get install -y --no-install-recommends nodejs \
 && rm -rf /var/lib/apt/lists/*

RUN npm install -g "@anthropic-ai/claude-code@${CLAUDE_CODE_VERSION}" "@openai/codex@${CODEX_VERSION}" \
 && npm cache clean --force

# A user with your UID and GID, so the files agents create in the repository stay yours.
RUN set -eux; \
    if id -u ubuntu >/dev/null 2>&1; then userdel -r ubuntu || true; fi; \
    if ! getent group "$GID" >/dev/null; then groupadd -g "$GID" agent; fi; \
    useradd -m -u "$UID" -g "$GID" -s /bin/bash agent; \
    mkdir -p /cache && chown "$UID:$GID" /cache

COPY achates-run-agent /usr/local/bin/achates-run-agent
RUN chmod 755 /usr/local/bin/achates-run-agent

ENV GRADLE_USER_HOME=/cache/gradle \
    ELAN_HOME=/cache/elan \
    ACHATES_CACHE=/cache/achates \
    PATH=/cache/elan/bin:$PATH \
    ACHATES_IN_CONTAINER=1 \
    DISABLE_AUTOUPDATER=1 \
    IS_SANDBOX=1

USER agent
WORKDIR /home/agent
ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["bash"]
