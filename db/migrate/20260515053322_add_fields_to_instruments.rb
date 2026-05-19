class AddFieldsToInstruments < ActiveRecord::Migration[8.0]
  def change
    add_column :instruments, :instrument_type, :string
    add_column :instruments, :category, :string
    add_column :instruments, :is_running_low, :boolean, default: false
    add_column :instruments, :is_missing, :boolean, default: false
  end
end
