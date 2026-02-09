# 1. Pega uma imagem oficial do Rust (como se fosse um PC com Rust instalado)
FROM rust:1.84

# 2. Cria uma pasta dentro do container para colocar seu código
WORKDIR /usr/src/app

# 3. Copia os arquivos do seu computador (Kubuntu) para dentro do container
COPY . .

# 4. Roda o comando para compilar e instalar o programa dentro do container
RUN cargo install --path .

# 5. Define qual comando vai rodar quando o container iniciar
# IMPORTANTE: Substitua "meu_projeto_rust" pelo nome que está no seu arquivo Cargo.toml
CMD ["personal_manager"]