# Используем обычный легкий Ubuntu (без CUDA)
FROM ubuntu:22.04

# Устанавливаем инструменты сборки
RUN apt-get update && apt-get install -y \
    git \
    cmake \
    build-essential \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Клонируем репозиторий
WORKDIR /app
RUN git clone https://github.com/ggerganov/llama.cpp.git

# Заходим в папку и собираем
# Флагов типа CUBLAS не указываем — соберется версия только для процессора
WORKDIR /app/llama.cpp
RUN cmake -B build

# Собираем (используем 4 ядра, чтобы не повесить комп)
RUN cmake --build build -j 4

# Папка для моделей
RUN mkdir -p /models

EXPOSE 8080

CMD ["./build/bin/llama-server", "--host", "0.0.0.0", "--port", "8080"]