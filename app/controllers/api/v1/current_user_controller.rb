class Api::V1::CurrentUserController < ApplicationController
  before_action :authenticate_user!

  def show
    render json: {
      status: { code: 200, message: "Utilisateur connecté." },
      data: UserSerializer.new(current_user).as_json
    }, status: :ok
  end
end
