class AddIndexesToInstruments < ActiveRecord::Migration[8.0]
  def change

    add_index :instruments, :name
    add_index :instruments, :category
    add_index :instruments, :instrument_type
    add_index :instruments, :location
    add_index :instruments, :manufacturer
    add_index :instruments, :product_number

  end
end
