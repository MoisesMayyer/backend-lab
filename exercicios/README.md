# Exercícios

Blocos de estudo e exercícios de desenvolvimento backend organizados por assunto.

## Python intermediário e avançado

O [roadmap de Python](python/README.md) reúne todos os tópicos de orientação a objetos, recursos da linguagem e estruturas de dados e algoritmos em um único README.

## FastAPI

| Tema | Exercícios | Conteúdo |
| --- | --- | --- |
| [01 — Fundamentos](fastapi/fundamentos_api/) | EX001 a EX010 | Rotas, parâmetros, respostas JSON e lógica Python |
| [02 — Persistência](fastapi/persistencia_dados/) | EX011 a EX015 | SQLAlchemy, CRUD, relacionamentos e Pydantic |
| [03 — Autenticação e autorização](fastapi/autenticacao_autorizacao/) | EX016 a EX020 | Hash de senhas, JWT, OAuth2, propriedade de recursos e RBAC |
| [04 — Testes](fastapi/testes_api/) | EX021 a EX023 | TestClient, fixtures, validações e isolamento de banco |

Os enunciados de EX001 a EX010 estão em [ENUNCIADO.md](fastapi/fundamentos_api/ENUNCIADO.md) e nas docstrings dos arquivos. Os demais exercícios possuem um `ENUNCIADO.md` na própria pasta, exceto a introdução ao SQLAlchemy, que reúne exemplos de estudo. Os números dos exercícios permanecem nos enunciados.

## Como executar

Prepare o ambiente seguindo as [instruções do README principal](../README.md#como-executar), que incluem Docker e instalação local.

Sem Docker, execute o comando a partir da pasta do exercício. Os exemplos abaixo partem, cada um, da raiz do repositório.

Para uma API com múltiplos arquivos:

```bash
cd exercicios/fastapi/persistencia_dados/cadastro_produtos
uv run python -m uvicorn main:app --reload
```

Para os exercícios em arquivo único:

```bash
cd exercicios/fastapi/fundamentos_api
uv run python -m uvicorn ex001:app --reload
```

Troque a pasta ou o módulo pelo exercício escolhido. A documentação interativa fica em <http://localhost:8000/docs>.

Para executar os testes de produtos:

```bash
cd exercicios/fastapi/testes_api/testes_produtos
uv run python -m pytest
```

Execute cada suíte na pasta correspondente, pois os exercícios usam módulos com nomes repetidos, como `main`, `schemas` e `database`.

## Configuração local

Alguns exercícios precisam de variáveis de ambiente. Quando necessário, crie um `.env` na pasta do exercício e consulte seu código de configuração e enunciado para identificar as variáveis exigidas e os valores padrão disponíveis.

Para bancos externos, prepare o serviço e instale o driver correspondente à conexão utilizada. Nos testes com banco de dados, utilize um banco exclusivo e descartável, separado do desenvolvimento, pois a suíte pode apagar e recriar tabelas.

## Testes isolados

Execute cada suíte em um processo separado. Para proteger arquivos e bancos locais, copie o exercício para uma pasta temporária. Os comandos abaixo são exemplos para Bash, após instalar as dependências na raiz:

```bash
LAB_ROOT="$PWD"
TEST_DIR="$(mktemp -d)"
cp -R exercicios/fastapi/testes_api/testes_tarefas "$TEST_DIR/"
(cd "$TEST_DIR/testes_tarefas" && "$LAB_ROOT/.venv/bin/python" -m pytest)
```

O exercício de tarefas utiliza o `tarefas.json` fornecido. A suíte de produtos já isola seus arquivos com `tmp_path`; pode ser executada pelo comando da seção anterior.

Para clientes, use dois bancos SQLite descartáveis, sem reutilizar URLs do seu `.env`:

```bash
LAB_ROOT="$PWD"
TEST_DIR="$(mktemp -d)"
cp -R exercicios/fastapi/testes_api/testes_clientes "$TEST_DIR/"
(cd "$TEST_DIR/testes_clientes" && URL_DATABASE="sqlite:///$TEST_DIR/app.db" TEST_URL_DATABASE="sqlite:///$TEST_DIR/test.db" "$LAB_ROOT/.venv/bin/python" -m pytest)
```

A suíte de clientes apaga e recria as tabelas do banco de testes. Esses comandos não validam o comportamento em PostgreSQL ou MySQL. As pastas temporárias podem ser removidas após a execução.

## Programas de terminal

Há exemplos independentes de FastAPI na introdução ao SQLAlchemy. Para executar o menu numérico, a partir da raiz:

```bash
cd exercicios/fastapi/persistencia_dados/introducao_sqlalchemy/sql_001
uv run python main.py
```

Esse exemplo cria `banco.db` no diretório atual. O `uv run` utiliza o ambiente do projeto mesmo quando executado a partir da pasta do exercício.

## Organização

Exercícios pequenos permanecem em arquivos únicos. Os maiores possuem pastas com nomes descritivos de palavras separadas por underscore (snake_case), como `cadastro_produtos`, contendo código, enunciado e testes quando disponíveis.

Leia o enunciado antes de implementar, teste o comportamento e revise a solução conforme aprender novos conceitos.
