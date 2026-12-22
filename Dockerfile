FROM continuumio/miniconda3:latest

ENV PYTHONUNBUFFERED=1

RUN sed -i 's/deb.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list.d/debian.sources \
    && sed -i 's/security.debian.org/mirrors.aliyun.com/g' /etc/apt/sources.list.d/debian.sources

RUN apt-get update && apt-get install -y --no-install-recommends \
    libreoffice \
    libreoffice-l10n-zh-cn \
    fonts-wqy-microhei fonts-wqy-zenhei \
    libx11-6 libxext6 libxrender1 libcups2 libfontconfig1 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY environment_linux.yml .
RUN PIP_INDEX_URL=https://pypi.tuna.tsinghua.edu.cn/simple/ PIP_DEFAULT_TIMEOUT=120 PIP_RETRIES=10 conda env create -f environment_linux.yml

COPY . .

# 复制并设置启动脚本
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

# 新增：复制绑定脚本
COPY bind.sh /app/bind.sh
RUN chmod +x /app/bind.sh

# 容器启动时默认执行脚本
# CMD ["/app/start.sh"]
