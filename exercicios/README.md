# Exercícios

Blocos de estudo e exercícios de desenvolvimento backend organizados por assunto.

## Python intermediário e avançado

O [roadmap de Python](python/README.md) reúne todos os tópicos de orientação a objetos, recursos da linguagem e estruturas de dados e algoritmos em um único README.

## FastAPI

| Tema | Exercícios | Conteúdo |
| --- | --- | --- |
| [01 — Fundamentos](fastapi/fundamentosApi/) | EX001 a EX010 | Rotas, parâmetros, respostas JSON e lógica Python |
| [02 — Persistência](fastapi/persistenciaDados/) | EX011 a EX015 | SQLAlchemy, CRUD, relacionamentos e Pydantic |
| [03 — Autenticação e autorização](fastapi/autenticacaoAutorizacao/) | EX016 a EX020 | Hash de senhas, JWT, OAuth2, propriedade de recursos e RBAC |
| [04 — Testes](fastapi/testesApi/) | EX021 a EX023 | TestClient, fixtures, validações e isolamento de banco |

Os enunciados de EX001 a EX010 estão em [ENUNCIADO.md](fastapi/fundamentosApi/ENUNCIADO.md) e nas docstrings dos arquivos. Os demais exercícios possuem um `ENUNCIADO.md` na própria pasta, exceto a introdução ao SQLAlchemy, que reúne exemplos de estudo. Os números dos exercícios permanecem nos enunciados.

## Como executar

Prepare o ambiente seguindo as [instruções do README principal](../README.md#como-executar), que incluem Docker e instalação local.

Sem Docker, execute o comando a partir da pasta do exercício. Os exemplos abaixo partem, cada um, da raiz do repositório.

Para uma API com múltiplos arquivos:

```bash
cd exercicios/fastapi/persistenciaDados/cadastroProdutos
python -m uvicorn main:app --reload
```

Para os exercícios em arquivo único:

```bash
cd exercicios/fastapi/fundamentosApi
python -m uvicorn ex001:app --reload
```

Troque a pasta ou o módulo pelo exercício escolhido. A documentação interativa fica em <http://localhost:8000/docs>.

Para executar testes:

```bash
cd exercicios/fastapi/testesApi/testesProdutos
python -m pytest
```

Execute cada suíte na pasta correspondente, pois os exercícios usam módulos com nomes repetidos, como `main`, `schemas` e `database`.

## Configuração local

Alguns exercícios precisam de variáveis de ambiente. Quando necessário, crie um `.env` na pasta do exercício e consulte seu código de configuração e enunciado para identificar as variáveis exigidas e os valores padrão disponíveis.

Para bancos externos, prepare o serviço e instale o driver correspondente à conexão utilizada. Nos testes com banco de dados, utilize um banco exclusivo e descartável, separado do desenvolvimento, pois a suíte pode apagar e recriar tabelas.

## Organização

Exercícios pequenos permanecem em arquivos únicos. Os maiores possuem pastas com nomes descritivos de duas palavras juntas, como `cadastroProdutos`, contendo código, enunciado e testes quando disponíveis.

Leia o enunciado antes de implementar, teste o comportamento e revise a solução conforme aprender novos conceitos.
