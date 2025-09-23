class CreatePrescriptions < ActiveRecord::Migration[8.0]
  def change
    create_table :prescriptions do |t|
      t.string :name
      t.string :dosage
      t.references :patient, null: false, foreign_key: true

      t.timestamps
    end
  end
end
