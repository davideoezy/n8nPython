# Dockerfile
FROM n8nio/n8n:latest

# Become root to install OS deps
USER root

# Install Python + pip (Alpine) and a few build libs (safe for pandas wheels)
RUN apk add --no-cache \
    python3 \
    py3-pip \
    py3-virtualenv \
    build-base

# Create a dedicated venv so your Python path is clean and predictable
RUN python3 -m venv /opt/pyenv
ENV VIRTUAL_ENV=/opt/pyenv
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

# Install your Python packages
COPY requirements.txt /tmp/requirements.txt
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r /tmp/requirements.txt

# Back to the default n8n user
USER node