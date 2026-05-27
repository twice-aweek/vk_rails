require "digest"

class ApplicationController < ActionController::API
  private

  def auth_token_for(user_id)
    Digest::SHA256.hexdigest("#{user_id}#{Rails.application.config.x.auth_salt}")
  end

  def bearer_token
    header = request.headers["Authorization"].to_s
    header.start_with?("Bearer ") ? header.delete_prefix("Bearer ").strip : nil
  end

  def valid_user_id?
    params[:user_id].to_s.match?(/\A\d+\z/)
  end

  def authorized_for?(user_id)
    token = bearer_token
    expected = auth_token_for(user_id)

    token.present? &&
      token.bytesize == expected.bytesize &&
      ActiveSupport::SecurityUtils.secure_compare(token, expected)
  end
end
