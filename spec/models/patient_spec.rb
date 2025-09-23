require 'rails_helper'

RSpec.describe Patient, type: :model do
  it "is valid with a name and date of birth" do
    patient = Patient.new(name: "John Doe", dob: Date.today)
    expect(patient).to be_valid
  end

  it "is invalid without a name" do
    patient = Patient.new(dob: Date.today)
    expect(patient).not_to be_valid
  end

  it "is invalid without a date of birth" do
    patient = Patient.new(dob: "Jane Doe")
    expect(patient).not_to be_valid
  end

  it "can have many prescriptions" do
    patient = Patient.create!(name: "Alex Smith", dob: Date.today)
    Prescription.create!(name: "Ibuprofen", dosage: "200mg", patient: patient)
    Prescription.create!(name: "Amoxicillin", dosage: "500mg", patient: patient)

    expect(patient.prescriptions.count).to eq(2)
  end
end
