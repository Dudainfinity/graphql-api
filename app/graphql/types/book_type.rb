module Types
  class BookType < Types::BaseObject
    description "Um livro"

    field :id, ID, null: false
    field :title, String, null: false
    field :year, Integer, null: true
    field :author, Types::AuthorType, null: false
  end
end
