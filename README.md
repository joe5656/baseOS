# baseOS - Ubuntu 24.04 + Python 3.12

基于 Ubuntu 24.04 LTS 的 Docker 基础镜像，预装 Python 3.12 及常用开发工具。

## 特性

- **操作系统**: Ubuntu 24.04 LTS (Noble Numbat)
- **Python 版本**: 3.12.x
- **预装工具**:
  - python3, pip3, venv
  - git, curl, wget
  - vim (编辑器)
  - build-essential (编译工具链)
  - libffi-dev, libssl-dev (Python 依赖)
  - ca-certificates (HTTPS 支持)

## 使用方式

### 拉取镜像

```bash
docker pull joe5656/baseos:latest
```

### 作为基础镜像

在您的 Dockerfile 中：

```dockerfile
FROM joe5656/baseos:latest

# 安装项目依赖
COPY requirements.txt .
RUN pip3 install -r requirements.txt

# 复制项目代码
COPY . /workspace/
WORKDIR /workspace

CMD ["python3", "main.py"]
```

### 本地运行

```bash
docker run -it --rm joe5656/baseos:latest /bin/bash
```

## 构建镜像

```bash
git clone https://github.com/joe5656/baseOS.git
cd baseOS
docker build -t joe5656/baseos:latest .
```

## 项目结构

```
baseOS/
├── Dockerfile          # 镜像定义
├── README.md          # 本文档
└── .gitignore         # Git 忽略规则
```

## 环境变量

- `DEBIAN_FRONTEND=noninteractive` - 避免 apt 交互式提示
- `TZ=Asia/Shanghai` - 时区设置（中国标准时间）

## 工作目录

- `/workspace` - 默认工作目录
- 非 root 用户 `dev` (UID 1000) 用于运行容器

## 版本历史

| 标签 | 说明 |
|------|------|
| latest | 最新稳定版（Ubuntu 22.04 + Python 3.10） |
| 22.04-py3.10 | Ubuntu 22.04 + Python 3.10 |

## 相关项目

- **DataCenter**: 数据存储与管理系统（依赖此基础镜像）
- **stockdata**: 股票数据采集项目（依赖此基础镜像）

## 维护

- **维护者**: zhouyi56@hotmail.com
- **GitHub**: https://github.com/joe5656/baseOS
- **Docker Hub**: https://hub.docker.com/r/joe5656/baseos

## 许可证

MIT License
