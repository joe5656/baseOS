FROM ubuntu:24.04

LABEL maintainer="zhouyi56@hotmail.com"
LABEL description="Base OS image with Ubuntu 24.04 and Python 3.12 for JoePro projects"

# 避免交互式安装
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai

# 安装 Python 3.12 及常用工具
RUN apt-get update && \
    apt-get install -y \
        python3 \
        python3-pip \
        python3-venv \
        python3-dev \
        git \
        curl \
        wget \
        build-essential \
        libffi-dev \
        libssl-dev \
        ca-certificates \
        vim \
        && rm -rf /var/lib/apt/lists/*

# 升级 pip
RUN pip3 install --upgrade pip setuptools wheel

# 设置工作目录
WORKDIR /workspace

# 创建非 root 用户（可选，提高安全性）
RUN useradd -m -u 1000 -s /bin/bash dev && \
    chown -R dev:dev /workspace
USER dev

# 默认命令
CMD ["/bin/bash"]
