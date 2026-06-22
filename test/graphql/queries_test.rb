require "test_helper"

class QueriesTest < ActiveSupport::TestCase
  setup do
    @author = Author.create!(name: "Tolkien")
    @author.books.create!(title: "O Hobbit", year: 1937)
    @author.books.create!(title: "O Silmarillion", year: 1977)
  end

  def execute(query, variables: {})
    GraphqlApiSchema.execute(query, variables: variables).to_h
  end

  test "query books retorna todos os livros com o autor aninhado" do
    result = execute(<<~GQL)
      { books { title year author { name } } }
    GQL
    titles = result.dig("data", "books").map { |b| b["title"] }
    assert_includes titles, "O Hobbit"
    assert_equal "Tolkien", result.dig("data", "books", 0, "author", "name")
  end

  test "query books com filtro de busca" do
    result = execute(<<~GQL)
      { books(search: "Hobbit") { title } }
    GQL
    books = result.dig("data", "books")
    assert_equal 1, books.size
    assert_equal "O Hobbit", books.first["title"]
  end

  test "query book por id" do
    book = @author.books.first
    result = execute(<<~GQL, variables: { "id" => book.id.to_s })
      query($id: ID!) { book(id: $id) { title } }
    GQL
    assert_equal book.title, result.dig("data", "book", "title")
  end

  test "author expõe booksCount" do
    result = execute(<<~GQL)
      { authors { name booksCount } }
    GQL
    assert_equal 2, result.dig("data", "authors", 0, "booksCount")
  end

  test "mutation createBook cria um livro" do
    result = execute(<<~GQL, variables: { "authorId" => @author.id.to_s })
      mutation($authorId: ID!) {
        createBook(input: { title: "Novo Livro", year: 2020, authorId: $authorId }) {
          book { title year }
          errors
        }
      }
    GQL
    assert_empty result.dig("data", "createBook", "errors")
    assert_equal "Novo Livro", result.dig("data", "createBook", "book", "title")
    assert_equal 3, @author.books.count
  end

  test "mutation createBook com autor inexistente retorna erro" do
    result = execute(<<~GQL)
      mutation {
        createBook(input: { title: "X", authorId: "0" }) { book { title } errors }
      }
    GQL
    assert_nil result.dig("data", "createBook", "book")
    assert_includes result.dig("data", "createBook", "errors"), "autor não encontrado"
  end
end
