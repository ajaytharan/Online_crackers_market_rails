class AddSecretCodeToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :secret_code, :string
  end
end
