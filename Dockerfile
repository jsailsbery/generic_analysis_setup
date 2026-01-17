# Start with a base image containing Python runtime
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

# Minimal OS deps (add only if you actually need them)
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        git \
        build-essential \
        perl \
        gcc \
        python3-dev \
        vim \
        && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set the working dir
WORKDIR /workspace

# Add the requirements.txt to Docker container and install packages
COPY requirements.txt /workspace/requirements.txt
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r /workspace/requirements.txt

# Start JupyterLab
# Token disabled for convenience on localhost; re-enable if you want auth
EXPOSE 8888
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--ServerApp.token=", "--ServerApp.password="]
