class Client < ApplicationRecord
  has_many :communications, dependent: :restrict_with_error

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end