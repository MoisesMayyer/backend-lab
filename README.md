# Backend-lab

Repositório de estudos práticos de desenvolvimento backend e engenharia de software com **Python**, organizado por assunto.

![Python](https://img.shields.io/badge/Python-3.14-3776AB?logo=python&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-0.142-009688?logo=fastapi&logoColor=white)
![SQLAlchemy](https://img.shields.io/badge/SQLAlchemy-2.1-D71F00)
![Pydantic](https://img.shields.io/badge/Pydantic-2.13-E92063)
![Pytest](https://img.shields.io/badge/Pytest-testes-0A9EDC?logo=pytest&logoColor=white)
![Status](https://img.shields.io/badge/exerc%C3%ADcios-em%20andamento-yellow)

## Sumário

- [Estrutura do projeto](#estrutura-do-projeto)
- [Tecnologias e ferramentas](#tecnologias-e-ferramentas)
- [Como executar](#como-executar)
- [Objetivo](#objetivo)

## Estrutura do projeto

| Pasta | Conteúdo |
| --- | --- |
| [exercicios/](exercicios/) | Índice das áreas de estudo |
| [exercicios/python/](exercicios/python/) | Python intermediário e avançado: POO, recursos da linguagem, estruturas de dados e algoritmos |
| [exercicios/fastapi/](exercicios/fastapi/) | Fundamentos, persistência, autenticação e testes de APIs |

## Tecnologias e ferramentas

- Python 3.14; `uv` para ambientes e dependências.
- FastAPI, Uvicorn e Pydantic para APIs e validação.
- SQLAlchemy e SQLite para persistência nos exemplos.
- Passlib com Argon2, PyJWT e python-jose para autenticação.
- pytest e HTTPX para testes.
- Docker e Docker Compose para execução em container.

As dependências são declaradas em `pyproject.toml`, com ferramentas de teste no grupo `dev`. O `uv.lock` registra as versões resolvidas e é utilizado tanto no ambiente local quanto no Docker. O repositório contém exercícios independentes e não é instalado como um pacote Python.

## Como executar

### Com Docker

Instale o Docker com o plugin Compose. O Git continua sendo usado para clonar; o Docker prepara o Python e as dependências para executar os exercícios.

```bash
git clone https://github.com/MoisesMayyer/backend-lab.git
cd backend-lab
docker compose up --build
```

O projeto era chamado `FastAPI-estudos`. Se você já possui um clone, confira o endereço no GitHub antes de atualizar o remoto com `git remote set-url origin <URL-do-repositorio>`.

Acesse a documentação em <http://localhost:8000/docs>. Por padrão, será iniciado o EX001.

Para escolher outro exercício, crie um arquivo `.env` na raiz com a pasta e o módulo desejados. Por exemplo, para o EX012:

```dotenv
EXERCICIO_DIR=exercicios/fastapi/persistencia_dados/cadastro_produtos
APP_MODULE=main:app
PORT=8000
```

Depois, execute `docker compose up --build` novamente. Para retornar ao EX001, remova essas variáveis do `.env`.

O volume usa `:z` para permitir o compartilhamento em hosts Linux com SELinux. A porta é publicada apenas em `127.0.0.1`.

O código em `exercicios/` é compartilhado com o container e a API reinicia ao editar os arquivos Python. Os arquivos JSON e bancos SQLite criados pelos exercícios também ficam nessa pasta e persistem ao parar o container. Se as dependências mudarem, atualize `uv.lock` com `uv lock` e reconstrua com `docker compose up --build`. A imagem inclui o grupo `dev` para permitir executar os testes.

Para executar os testes do EX022, a partir da raiz:

```bash
docker compose run --rm --workdir /app/exercicios/fastapi/testes_api/testes_produtos api python -m pytest
```

Para parar os serviços:

```bash
docker compose down
```

Alguns exercícios precisam de variáveis de ambiente, como configurações de banco de dados ou autenticação. Quando necessário, crie um `.env` na pasta do exercício e consulte seu código e enunciado para identificar as configurações exigidas. O `.env` da raiz configura o Compose; ele não injeta automaticamente as configurações da aplicação. O Compose inicia apenas a API; bancos externos e seus drivers devem ser preparados conforme a necessidade do exercício. Programas de terminal e exercícios que possuem somente enunciado não são iniciados como APIs com essa configuração.

### Sem Docker

Instale o [uv](https://docs.astral.sh/uv/getting-started/installation/) e, na raiz do repositório, execute:

```bash
uv python install 3.14
uv sync --locked
cd exercicios/fastapi/fundamentos_api
uv run python -m uvicorn ex001:app --reload
```

O `uv sync --locked` cria o ambiente `.venv` e instala também o grupo `dev` usando as versões de `uv.lock`. A versão de Python está indicada em `.python-version`; `uv python install 3.14` instala o interpretador caso ele ainda não esteja disponível.

Os comandos são os mesmos no Windows. Não é necessário ativar o ambiente ao usar `uv run`.

Ao alterar as dependências, atualize o lockfile e sincronize o ambiente:

```bash
uv lock
uv sync --locked
uv lock --check
```

Inclua `pyproject.toml` e `uv.lock` no mesmo commit quando as dependências mudarem.

Consulte o [guia de exercícios](exercicios/README.md) para executar os demais exercícios, configurar variáveis de ambiente e rodar os testes.

## Objetivo

Criei este repositório pra aprofundar meus estudos em Python, backend e engenharia de software, colocando em prática o que vou aprendendo sobre algoritmos, arquitetura, bancos de dados, testes e APIs.

Aqui ficam meus estudos, experimentos e um pouco da minha evolução como dev.
