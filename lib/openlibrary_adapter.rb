class OpenlibraryAdapter
  def initialize
    @client = Openlibrary::Client.new
  end

  def search(query)
    @client.search(query)
  end

  def get(id)
    @client.get(id)
  end
end
