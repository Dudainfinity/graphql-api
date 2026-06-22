module Mutations
  class CreateBook < BaseMutation
    description "Cria um livro associado a um autor"

    argument :title, String, required: true
    argument :year, Integer, required: false
    argument :author_id, ID, required: true

    field :book, Types::BookType, null: true
    field :errors, [ String ], null: false

    def resolve(title:, author_id:, year: nil)
      author = Author.find_by(id: author_id)
      return { book: nil, errors: [ "autor não encontrado" ] } if author.nil?

      book = author.books.build(title: title, year: year)
      if book.save
        { book: book, errors: [] }
      else
        { book: nil, errors: book.errors.full_messages }
      end
    end
  end
end
