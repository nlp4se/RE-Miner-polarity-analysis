# Imatge base amb Python
FROM python:3.12-slim

# Directori de treball dins del contenidor
WORKDIR /app

# Copiem el requirements i instal·lem
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiem tot el projecte
COPY . .

# Expose the port used by Uvicorn
EXPOSE 3010

# Default command (can be overridden by docker-compose)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "3010"]