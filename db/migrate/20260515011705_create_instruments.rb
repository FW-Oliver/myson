class CreateInstruments < ActiveRecord::Migration[8.1]
  def change
    create_table :instruments do |t|
      t.string :name
      t.text :description
      t.text :alternative_instruments
      t.text :sets_belonging_to
      t.text :tips_to_test
      t.text :tips_to_clean
      t.string :location

      t.timestamps
    end
  end
end
