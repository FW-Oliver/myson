class AddManufacturerAndProductNumberToInstruments < ActiveRecord::Migration[8.1]
  def change
    add_column :instruments, :manufacturer, :string
    add_column :instruments, :product_number, :string
  end
end
