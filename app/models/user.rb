class User < ApplicationRecord
  has_secure_password

  validates :password, presence: true, on: :create, unless: :google_user?
  validates :password, length: { minimum: 6 }, allow_nil: true

  def google_user?
    provider.present?
  end

  #  THIS METHOD FIXES YOUR ERROR
  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_initialize.tap do |user|
      user.email = auth.info.email
      user.name  = auth.info.name
      user.provider = auth.provider
      user.uid = auth.uid

      # Set a random password for OAuth users (never used)
      user.password = SecureRandom.hex(20) if user.password_digest.blank?

      user.save!
    end
  end
end

