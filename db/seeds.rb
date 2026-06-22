Book.delete_all
Author.delete_all

tolkien = Author.create!(name: "J.R.R. Tolkien", bio: "Autor de fantasia épica, criador da Terra-média.")
clarke  = Author.create!(name: "Arthur C. Clarke", bio: "Escritor britânico de ficção científica.")
leguin  = Author.create!(name: "Ursula K. Le Guin", bio: "Mestra da ficção científica e fantasia.")

tolkien.books.create!([
  { title: "O Hobbit", year: 1937 },
  { title: "A Sociedade do Anel", year: 1954 },
  { title: "As Duas Torres", year: 1954 }
])
clarke.books.create!([
  { title: "2001: Uma Odisseia no Espaço", year: 1968 },
  { title: "Encontro com Rama", year: 1973 }
])
leguin.books.create!([
  { title: "A Mão Esquerda da Escuridão", year: 1969 },
  { title: "Os Despossuídos", year: 1974 }
])

puts "Autores: #{Author.count} | Livros: #{Book.count}"
