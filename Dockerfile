FROM pytorch/pytorch:1.7.1-cuda11.0-cudnn8-runtime

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace/coin

COPY requirements-docker.txt .
RUN python -m pip install --no-cache-dir "pip<25" setuptools wheel && \
    python -m pip install --no-cache-dir -r requirements-docker.txt

RUN python -c "import torch, torchvision; print('torch', torch.__version__, 'cuda', torch.version.cuda, 'torchvision', torchvision.__version__)"

COPY . .

CMD ["/bin/bash"]
