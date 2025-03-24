class BookApiService
  require "net/http"
  require "json"

  def self.fetch_book_details(isbn)
    url = URI("https://openlibrary.org/api/books?bibkeys=ISBN:#{isbn}&format=json&jscmd=data")
    response = Net::HTTP.get(url)
    data = JSON.parse(response)
    book_data = data["ISBN:#{isbn}"]

    if book_data
      {
        title: book_data["title"],
        author: book_data["authors"]&.first&.dig("name"),
        cover_image: book_data["cover"]&.dig("medium")
      }
    else
      nil
    end
  end
end
