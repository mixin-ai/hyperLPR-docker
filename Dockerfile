FROM python:3.11-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 libglib2.0-0 libxcb1 libx11-6 \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir "numpy<2" hyperlpr3

EXPOSE 8715

CMD ["lpr3", "rest", "--port", "8715", "--host", "0.0.0.0"]
