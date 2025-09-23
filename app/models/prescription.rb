class Prescription < ApplicationRecord
  belongs_to :patient
  validates :name, :dosage, presence: true
end
