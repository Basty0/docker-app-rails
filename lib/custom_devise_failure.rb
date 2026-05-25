class CustomDeviseFailure < Devise::FailureApp
  def respond
    json_failure
  end

  def json_failure
    self.status = 401
    self.content_type = "application/json"
    self.response_body = {
      status: { code: 401, message: "Vous devez vous connecter ou vous inscrire." }
    }.to_json
  end
end
