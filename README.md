# Personal Manager (Rust + Docker)

Este projeto é uma API Web construída com **Rust (Axum)** e containerizada com **Docker**, focada em performance e previsibilidade.

## 🚀 Tecnologias

* **Linguagem:** Rust (Edition 2021)
* **Framework:** Axum
* **Runtime:** Tokio
* **Container:** Docker

---

## 📋 Pré-requisitos

Certifique-se de que o Docker está rodando:
\`\`\`bash
sudo systemctl status docker
\`\`\`

---

## 🛠️ Como Rodar

### 1. Construir a Imagem
\`\`\`bash
sudo docker build -t personal_manager .
\`\`\`

### 2. Rodar o Container
\`\`\`bash
sudo docker run --rm -p 3000:3000 personal_manager
\`\`\`
* A API ficará disponível em: http://localhost:3000

---

## 📂 Estrutura

* **Dockerfile:** Usa \`rust:1.84\` para garantir estabilidade.
* **.dockerignore:** Ignora a pasta \`target/\` para builds rápidos.
* **Networking:** O servidor ouve em \`0.0.0.0\` para ser acessível fora do container.

EOF