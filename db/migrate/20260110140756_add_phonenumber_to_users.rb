class AddPhonenumberToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :phonenumber, :string
  end
end
