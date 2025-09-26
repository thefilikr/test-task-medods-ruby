class CreateBmrCalculations < ActiveRecord::Migration[7.1]
  def change
    create_table :bmr_calculations do |t|
      t.references :patient, null: false, foreign_key: { on_delete: :cascade }
      t.string :formula, null: false
      t.decimal :result, precision: 8, scale: 2, null: false
      t.datetime :calculated_at, null: false

      t.timestamps
    end

    add_index :bmr_calculations, :patient_id, name: "idx_bmr_patient"
  end
end
