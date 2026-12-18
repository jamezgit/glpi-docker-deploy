[![Build Imagem Docker GLPI](https://github.com/jamezgit/glpi-docker-deploy/actions/workflows/docker-build.yml/badge.svg)](https://github.com/jamezgit/glpi-docker-deploy/actions/workflows/docker-build.yml)


\# 🚀 GLPI Automated Docker Deployment



Projeto de containerização e automação de deploy do \*\*GLPI (ITSM)\*\* utilizando \*\*Docker\*\*, \*\*Docker Compose\*\* e \*\*GitHub Actions\*\*.



\## 📌 Sobre o Projeto

Este repositório representa a evolução de um script de provisionamento monolítico em Shell Script para uma arquitetura moderna baseada em contêineres, separando a camada de aplicação (Apache + PHP) da camada de banco de dados (MariaDB).



\### ✨ Principais Recursos

\- \*\*Download Dinâmico:\*\* Consulta a API oficial do GitHub durante o build para baixar sempre a última release estável do GLPI.

\- \*\*Zero-Touch Installation:\*\* Script `entrypoint.sh` aguarda a disponibilidade do banco de dados e executa a instalação via CLI (`glpi:database:install`) automaticamente no primeiro boot.

\- \*\*Persistência de Dados:\*\* Volumes configurados para banco de dados, arquivos anexos e configurações.

\- \*\*CI/CD Integrado:\*\* Pipeline via GitHub Actions validando o build da imagem a cada `push` na branch `main`.



\## 🏗️ Arquitetura

```text

\[ Usuário ] ---> Porta 8080 ---> \[ Contêiner GLPI (Apache/PHP) ] ---> Rede Interna ---> \[ Contêiner MariaDB 10.11 ]

```



\## 🛠️ Como Executar Localmente

1\. Clone este repositório:

&nbsp;  ```bash

&nbsp;  git clone https://github.com

&nbsp;  cd glpi-docker-deploy

&nbsp;  ```

2\. Suba o ambiente completo com Docker Compose:

&nbsp;  ```bash

&nbsp;  docker compose up -d --build

&nbsp;  ```

3\. Acesse no navegador: `http://localhost:8080`

&nbsp;  - \*\*Usuário padrão:\*\* `glpi`

&nbsp;  - \*\*Senha padrão:\*\* `glpi`



