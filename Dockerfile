# Используем легковесный образ
FROM debian:slim

# Устанавливаем зависимости, скачиваем и распаковываем Xray
RUN apt-get update && \
    apt-get install -y curl unzip && \
    curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/download/v1.8.4/Xray-linux-64.zip && \
    unzip xray.zip && \
    rm xray.zip && \
    chmod +x xray && \
    mv xray /usr/local/bin/xray && \
    apt-get remove --purge -y curl unzip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Копируем наш файл конфигурации
COPY config.json /etc/xray/config.json

# Запускаем Xray при старте контейнера
CMD ["/usr/local/bin/xray", "run", "-config", "/etc/xray/config.json"]
