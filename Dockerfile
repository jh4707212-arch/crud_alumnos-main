# 1. Usa una imagen base oficial de Python (ligera)
FROM python:3.9-slim

# 2. Establece el directorio de trabajo dentro del contenedor
WORKDIR /app

# 3. Copia el archivo de dependencias
COPY requirements.txt .

# 4. Instala las dependencias que necesita tu CRUD
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copia todo el resto del código de tu proyecto al contenedor
COPY . .

# 6. Expone el puerto en el que correrá la app (Flask usa el 5000 por defecto)
EXPOSE 5000

# 7. El comando que se ejecutará al iniciar el contenedor
CMD ["python", "app.py"] 