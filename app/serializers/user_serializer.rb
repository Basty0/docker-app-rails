class UserSerializer
  def initialize(user)
    @user = user
  end

  def as_json
    {
      id: @user.id,
      email: @user.email,
      first_name: @user.first_name,
      last_name: @user.last_name,
      phone_number: @user.phone_number,
      created_at: @user.created_at,
      articles: @user.articles.map { |article| ArticleSerializer.new(article).as_json }
    }
  end
end
