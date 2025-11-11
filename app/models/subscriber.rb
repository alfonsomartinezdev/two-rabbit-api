class Subscriber < ApplicationRecord
  validates :email, presense: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }

  before_create :set_subscribed_at
  before_validate :normalize_email

  private

  def set_subscribed_at
    self.subscribed_at ||= Time.current
  end

  def normalize_email
    self.email = email.downcase.strip if email.present?
  end



end
