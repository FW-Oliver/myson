class AddSearchIndexes < ActiveRecord::Migration[8.0]
  def change
    add_index :instruments, :name
    add_index :instruments, :location
  end
end
