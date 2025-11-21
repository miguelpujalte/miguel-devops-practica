FROM python:3.12-slim

# Evitar .pyc y que el output se quede en buffer
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Carpeta de trabajo dentro del contenedor
WORKDIR /app

# 1) Copiar e instalar dependencias
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 2) Copiar el resto del código
COPY . .

# 3) Comando de inicio
CMD ["python", "main.py"]
