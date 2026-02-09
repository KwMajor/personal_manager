# 🐳 Guia de Operações Docker

Comandos rápidos para gerenciar o ciclo de vida da aplicação **personal_manager**.

## 1. Construir a Imagem (Build)
Sempre que você alterar o código Rust, precisa reconstruir a imagem:

\`\`\`bash
sudo docker build -t personal_manager .
\`\`\`

---

## 2. Rodar a Aplicação (Run)

### Opção A: Modo Interativo (Recomendado para Dev)
Você vê os logs no terminal. Para parar, aperte \`Ctrl+C\`. O container se autodestrói ao sair (\`--rm\`).
\`\`\`bash
sudo docker run --rm -p 3000:3000 --name pm_dev personal_manager
\`\`\`

### Opção B: Modo "Detached" (Rodar no fundo)
O terminal fica livre. O container roda "escondido".
\`\`\`bash
sudo docker run -d -p 3000:3000 --name pm_server personal_manager
\`\`\`

---

## 3. Gerenciar o Container (Se usar o Modo B)

**Ver se está rodando:**
\`\`\`bash
sudo docker ps
\`\`\`

**Ver os logs (erros/prints):**
\`\`\`bash
sudo docker logs -f pm_server
\`\`\`

**Parar o servidor:**
\`\`\`bash
sudo docker stop pm_server
\`\`\`

**Remover o container parado:**
\`\`\`bash
sudo docker rm pm_server
\`\`\`

---

## 4. Dicas Úteis

**Entrar no container (Shell):**
Se precisar investigar arquivos dentro do container rodando:
\`\`\`bash
sudo docker exec -it pm_server /bin/bash
\`\`\`

**Limpeza Geral:**
Se o Docker estiver ocupando muito espaço, limpe imagens antigas e containers parados:
\`\`\`bash
sudo docker system prune -f
\`\`\`
EOF