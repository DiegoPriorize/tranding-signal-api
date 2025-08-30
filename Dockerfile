
# Usar uma imagem base do Python
FROM python:3.9-slim

# Definir variáveis de ambiente para evitar problemas com a instalação
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Definir o diretório de trabalho dentro do container
WORKDIR /app

# Copiar o arquivo de dependências para dentro do container
COPY requirements.txt /app/

# Instalar as dependências do projeto
RUN pip install --upgrade pip &&     pip install --no-cache-dir -r requirements.txt

# Copiar todo o restante do código para o container
COPY . /app/

# Expor a porta que a aplicação vai rodar
EXPOSE 5000

# Comando para rodar a aplicação Flask usando Gunicorn
CMD ["gunicorn", "app:app", "-b", "0.0.0.0:5000"]
