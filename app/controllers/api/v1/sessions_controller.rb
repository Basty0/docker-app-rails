class Api::V1::SessionsController < Devise::SessionsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    token = generate_jwt_token(resource)
    render json: {
      status: { code: 200, message: "Connexion réussie." },
      data: UserSerializer.new(resource).as_json,
      token: token
    }, status: :ok
  end

  def respond_to_on_destroy
    if current_user
      render json: {
        status: { code: 200, message: "Déconnexion réussie." }
      }, status: :ok
    else
      render json: {
        status: { code: 401, message: "Session introuvable." }
      }, status: :unauthorized
    end
  end

  def generate_jwt_token(user)
    Warden::JWTAuth::UserEncoder.new.call(user, :user, nil).first
  end
end
