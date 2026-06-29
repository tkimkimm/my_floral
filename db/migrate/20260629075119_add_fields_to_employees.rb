class AddFieldsToEmployees < ActiveRecord::Migration[8.1]
  def change
    add_column :employees, :first_name, :string
    add_column :employees, :last_name, :string
    add_column :employees, :ph_no, :string
    add_column :employees, :dob, :date
    add_column :employees, :active, :boolean
    add_column :employees, :role, :integer

    add_index :employees, :ph_no, unique: true
    add_index :employees, [:first_name, :last_name]
  end
end
