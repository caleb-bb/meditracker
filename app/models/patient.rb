class Patient < ApplicationRecord

  has_many :prescriptions, dependent: :destroy
  validates :name, presence: true
end
