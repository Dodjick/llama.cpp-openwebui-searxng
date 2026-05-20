# llama.cpp-openwebui-searxng
1.  **Клонируйте репозиторий:**
    ```bash
    git clone https://github.com/Dodjick/llama.cpp-openwebui-searxng.git
    cd llama.cpp-openwebui-searxng
    ```
2.  **Скачайте модель в папку models(создайте папку если её нет)**
    ```bash
    mkdir models
    cd models
    curl -L -O https://huggingface.co/{ИМЯ_ПОЛЬЗОВАТЕЛЯ}/{ИМЯ_МОДЕЛИ}/tree/main/{ИМЯ_ФАЙЛА}.gguf
    ```
3.  **Замените название модели в docker-compose**
    `"/models/qwen2.5-1.5b-instruct-q3_k_m.gguf"`
4.  **Создайте docker network и volume**
    ```bash
    docker network create ai-network
    docker volume create open-webui
    ```
4.  **Запустите стек:**
    `docker compose up -d --build`
5. **Откройте веб-интерфейс:**
    Open WebUI: `http://localhost:8081`
    SearXNG: `http://localhost:8888`