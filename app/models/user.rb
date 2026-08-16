class User < ApplicationRecord
  validate :password_matches_confirmation

  def authenticate(password)
    return self if self.password == password

    false
  end

  private

  def password_matches_confirmation
    return if password_confirmation.nil?
    return if password == password_confirmation

    errors.add(:password_confirmation, "doesn't match Password")
  end

end
