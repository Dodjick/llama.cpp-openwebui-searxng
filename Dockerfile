# --- ЭТАП 1: Сборка ---
#FROM ubuntu:22.04 AS builder
FROM cr.yandex/mirror/ubuntu:22.04 AS builder

RUN apt-get update && apt-get install -y \
    git \
    cmake \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
RUN git clone https://github.com/ggerganov/llama.cpp.git

WORKDIR /app/llama.cpp

# ВАЖНО: Добавляем -DBUILD_SHARED_LIBS=OFF
# Это заставит не создавать .so файлы, а всё зашить внутрь llama-server
# Активируем OpenMP и процессорные инструкции AVX-512 / DL Boost через NATIVE
RUN cmake -B build \
    -DGGML_OPENMP=ON \
    -DGGML_NATIVE=ON \
    -DLLAMA_STATIC=ON \
    -DBUILD_SHARED_LIBS=OFF

# Собираем актуальный бинарник сервера на полную мощность процессора
RUN cmake --build build --parallel --target llama-server

# --- ЭТАП 2: Финальный образ ---
#FROM ubuntu:22.04
FROM cr.yandex/mirror/ubuntu:22.04

# Обязательная библиотека для OpenMP (часто нужна даже для статических сборок на Ubuntu)
RUN apt-get update && apt-get install -y \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Копируем скомпилированный сервер
COPY --from=builder /app/llama.cpp/build/bin/llama-server /usr/local/bin/llama-server

RUN mkdir -p /models

EXPOSE 8080

CMD ["llama-server", "--host", "0.0.0.0", "--port", "8080"]
