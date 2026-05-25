class Api::V1::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    if resource.persisted?
      token = generate_jwt_token(resource)
      render json: {
        status: { code: 200, message: "Inscription réussie." },
        data: UserSerializer.new(resource).as_json,
        token: token
      }, status: :ok
    else
      render json: {
        status: {
          code: 422,
          message: "Inscription échouée.",
          errors: resource.errors.full_messages
        }
      }, status: :unprocessable_entity
    end
  end

  def generate_jwt_token(user)
    Warden::JWTAuth::UserEncoder.new.call(user, :user, nil).first
  end

  def sign_up_params
    params.require(:user).permit(:email, :password, :password_confirmation, :first_name, :last_name, :phone_number)
  end
end
