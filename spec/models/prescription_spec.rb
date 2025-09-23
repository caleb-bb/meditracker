require 'rails_helper'

RSpec.describe Prescription, type: :model do
  let(:patient) { Patient.create!(name: "John Doe", dob: Date.today) }

  it "is valid with a name, dosage, and patient" do
    prescription = Prescription.new(name: "Ibuprofen", dosage: "200mg", patient: patient)
    expect(prescription).to be_valid
  end

  it "is invalid without a name" do
    prescription = Prescription.new(dosage: "200mg", patient: patient)
    expect(prescription).not_to be_valid
  end

  it "is invalid without a dosage" do
    prescription = Prescription.new(name: "Ibuprofen", patient: patient)
    expect(prescription).not_to be_valid
  end

  it "is invalid without a patient" do
    prescription = Prescription.new(name: "Ibuprofen", dosage: "200mg")
    expect(prescription).not_to be_valid
  end
end
