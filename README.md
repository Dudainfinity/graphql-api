<div align="center">
  <h1>GraphQL API</h1>
  <p><strong>API GraphQL de livros e autores, construída com Ruby on Rails 8 e graphql-ruby.</strong></p>
  <p>A mesma ideia de uma API REST, mas com GraphQL — o cliente pede exatamente os campos que quer.</p>
</div>

<div align="center">
  <img src="docs/graphiql.png" alt="GraphiQL executando uma query" width="820" />
</div>

---

## Visão geral

Uma API **GraphQL** sobre um domínio simples (autores e seus livros). GraphQL é a
alternativa moderna ao REST: em vez de vários endpoints com formato fixo, há **um único
endpoint** (`/graphql`) e o cliente descreve, na própria query, exatamente quais campos
e relações quer receber — eliminando over-fetching e under-fetching.

O projeto vem com o **GraphiQL**, o IDE in-browser, em `/graphiql` (imagem acima).

## Exemplos

### Query — autores com seus livros

```graphql
{
  authors {
    name
    booksCount
    books { title year }
  }
}
```

### Query — busca de livros por título

```graphql
{
  books(search: "Hobbit") {
    title
    year
    author { name }
  }
}
```

### Mutation — criar um livro

```graphql
mutation {
  createBook(input: { title: "Novo Livro", year: 2024, authorId: "1" }) {
    book { id title }
    errors
  }
}
```

## Schema

| Tipo       | Campos                                                |
|------------|-------------------------------------------------------|
| `Author`   | `id, name, bio, books, booksCount`                    |
| `Book`     | `id, title, year, author`                             |
| **Query**  | `books(search)`, `book(id)`, `authors`, `author(id)`  |
| **Mutation** | `createBook(title, year, authorId)`                 |

## Como rodar

```bash
git clone https://github.com/Dudainfinity/graphql-api.git
cd graphql-api
bundle install
bin/rails db:prepare db:seed
bin/rails server
```

Abra `http://localhost:3000/graphiql` para explorar a API interativamente, ou consulte
o endpoint diretamente:

```bash
curl -X POST http://localhost:3000/graphql \
  -H "Content-Type: application/json" \
  -d '{"query":"{ authors { name booksCount } }"}'
```

## Testes

```bash
bin/rails test
```

Os testes executam o schema diretamente (`GraphqlApiSchema.execute`) e cobrem as queries
(listagem, busca, busca por id, campo calculado `booksCount`) e a mutation `createBook`
(caminho feliz e erro de autor inexistente).

## Stack

| Camada     | Tecnologia               |
|------------|--------------------------|
| Framework  | Ruby on Rails 8.1        |
| GraphQL    | [graphql-ruby](https://graphql-ruby.org/) 2.4 + GraphiQL |
| Banco      | SQLite                   |
| Testes     | Minitest                 |

## REST vs GraphQL

Este projeto é o par do [MovieAPI](https://github.com/Dudainfinity/MovieAPI) (REST):
juntos mostram as duas abordagens e quando usar cada uma — REST para recursos simples e
cacheáveis; GraphQL quando o cliente precisa de flexibilidade para montar a resposta.

---

Desenvolvido por [Dudainfinity](https://github.com/Dudainfinity).
