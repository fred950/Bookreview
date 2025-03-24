# Seed Books
book1 = Book.create(title: "Book One", author: "Author A", isbn: "1234567890")
book2 = Book.create(title: "Book Two", author: "Author B", isbn: "0987654321")
book3 = Book.create(title: "Book Three", author: "Author C", isbn: "1122334455")

# Seed Reviews
Review.create(content: "Great book!", rating: 5, book: book1)
Review.create(content: "Not bad", rating: 4, book: book1)
Review.create(content: "Pretty boring", rating: 2, book: book2)
Review.create(content: "A must-read!", rating: 5, book: book3)
Review.create(content: "I enjoyed it", rating: 4, book: book3)

puts "Seeded #{Book.count} books and #{Review.count} reviews."
# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
