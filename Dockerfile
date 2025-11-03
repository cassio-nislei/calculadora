# Usa imagem base leve com Java 17 e Nginx
FROM openjdk:17-jdk-slim

# Instala Nginx e utilitários
RUN apt-get update && apt-get install -y nginx curl && rm -rf /var/lib/apt/lists/*

# Define variáveis de ambiente
ENV JAVA_HOME=/usr/local/openjdk-17
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# Define diretório de trabalho
WORKDIR /calculadora

# Copia todo o conteúdo do projeto para dentro da imagem
COPY . /calculadora/

# Dá permissão de execução ao script
RUN chmod +x /calculadora/start.sh

# Expõe as portas usadas pelos serviços
EXPOSE 80 8080 8081 9091 9092

# Executa o script principal
ENTRYPOINT ["bash", "/calculadora/start.sh"]
