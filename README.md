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
| [exercicios/fastapi/](exercicios/fastapi/) | Fundamentos, persistência, autenticação e testes de APIs |

Novas áreas e projetos serão adicionados conforme os estudos avançarem.

## Tecnologias e ferramentas

- Python
- FastAPI
- Pydantic
- Pytest
- SQLAlchemy
- SQLite
- Uvicorn

Novas tecnologias serão adicionadas conforme avançar nos estudos.

## Como executar

### Com Docker

Instale o Docker com o plugin Compose. O Git continua sendo usado para clonar; o Docker prepara o Python e as dependências para executar os exercícios.

```bash
git clone https://github.com/MoisesMayyer/FastAPI-estudos.git backend-lab
cd backend-lab
docker compose up --build
```

O endereço de clone acima corresponde ao remoto atual do repositório.

Acesse a documentação em <http://localhost:8000/docs>. Por padrão, será iniciado o EX001.

Para escolher outro exercício, crie um arquivo `.env` na raiz com a pasta e o módulo desejados. Por exemplo, para o EX012:

```dotenv
EXERCICIO_DIR=exercicios/fastapi/02_persistencia/CadastroProdutos
APP_MODULE=main:app
PORT=8000
```

Depois, execute `docker compose up --build` novamente. Para retornar ao EX001, remova essas variáveis do `.env`.

O código em `exercicios/` é compartilhado com o container e a API reinicia ao editar os arquivos Python. Os arquivos JSON e bancos SQLite criados pelos exercícios também ficam nessa pasta e persistem ao parar o container. Se as dependências mudarem, reconstrua com `docker compose up --build`.

Para executar os testes do EX022, a partir da raiz:

```bash
docker compose run --rm --workdir /app/exercicios/fastapi/04_testes/TestesProdutos api python -m pytest
```

Para parar os serviços:

```bash
docker compose down
```

Alguns exercícios precisam de variáveis de ambiente, como configurações de banco de dados ou autenticação. Quando necessário, crie um `.env` na pasta do exercício e consulte seu código e enunciado para identificar as configurações exigidas. O `.env` da raiz configura o Compose; ele não injeta automaticamente as configurações da aplicação. O Compose inicia apenas a API; bancos externos e seus drivers devem ser preparados conforme a necessidade do exercício. Programas de terminal e exercícios que possuem somente enunciado não são iniciados como APIs com essa configuração.

### Sem Docker

Abra um terminal na raiz do repositório `backend-lab`.

Crie e ative um ambiente virtual:

```bash
python -m venv .venv
source .venv/bin/activate
```

No Windows, utilize:

```bash
.venv\Scripts\activate
```

Instale as dependências e execute um exercício de fundamentos:

```bash
python -m pip install -r requirements.txt
cd exercicios/fastapi/01_fundamentos
python -m uvicorn ex001:app --reload
```

Consulte o [guia de exercícios](exercicios/README.md) para executar os demais exercícios, configurar variáveis de ambiente e rodar os testes.

## Objetivo

Consolidar meus conhecimentos em desenvolvimento backend com Python e FastAPI, evoluindo dos fundamentos de APIs REST para aplicações com persistência de dados, autenticação, segurança e deploy.

Este repositório documenta minha evolução prática como desenvolvedor backend.
