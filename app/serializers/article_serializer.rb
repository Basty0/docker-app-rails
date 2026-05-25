class ArticleSerializer
  def initialize(article)
    @article = article
  end

  def as_json
    {
      id: @article.id,
      title: @article.title,
      body: @article.body,
      created_at: @article.created_at
    }
  end
end
