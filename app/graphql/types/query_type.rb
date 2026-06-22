# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :node, Types::NodeType, null: true, description: "Fetches an object given its ID." do
      argument :id, ID, required: true, description: "ID of the object."
    end

    def node(id:)
      context.schema.object_from_id(id, context)
    end

    field :nodes, [Types::NodeType, null: true], null: true, description: "Fetches a list of objects given a list of IDs." do
      argument :ids, [ID], required: true, description: "IDs of the objects."
    end

    def nodes(ids:)
      ids.map { |id| context.schema.object_from_id(id, context) }
    end

    # --- Pontos de entrada da API ---

    field :books, [ Types::BookType ], null: false, description: "Lista todos os livros" do
      argument :search, String, required: false, description: "Filtra por título"
    end
    def books(search: nil)
      scope = Book.includes(:author).order(:title)
      scope = scope.where("title LIKE ?", "%#{search}%") if search.present?
      scope
    end

    field :book, Types::BookType, null: true, description: "Busca um livro por id" do
      argument :id, ID, required: true
    end
    def book(id:)
      Book.find_by(id: id)
    end

    field :authors, [ Types::AuthorType ], null: false, description: "Lista todos os autores"
    def authors
      Author.order(:name)
    end

    field :author, Types::AuthorType, null: true do
      argument :id, ID, required: true
    end
    def author(id:)
      Author.find_by(id: id)
    end
  end
end
