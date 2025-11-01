class AddSecretCodeToAdmins < ActiveRecord::Migration[7.2]
  def change
    add_column :admins, :secret_code, :string
  end
end
