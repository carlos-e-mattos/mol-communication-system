class Communication < ApplicationRecord
  belongs_to :client

  enum communication_type: { email: 0, sms: 1 }
  enum status: { pending: 0, sent: 1, failure: 2 }

  validates :content, :communication_type, presence: true
end
