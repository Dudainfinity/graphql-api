module Types
  class AuthorType < Types::BaseObject
    description "Um autor e seus livros"

    field :id, ID, null: false
    field :name, String, null: false
    field :bio, String, null: true
    field :books, [ Types::BookType ], null: false, description: "Livros escritos pelo autor"
    field :books_count, Integer, null: false

    def books_count
      object.books.size
    end
  end
end
