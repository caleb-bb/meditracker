class Api::PatientsController < ApplicationController
  def index
    render json: Patient.includes(:prescription).as_json(include: :prescriptions)
  end
end
