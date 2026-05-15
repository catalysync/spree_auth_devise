class AddConfirmableToUsers < ActiveRecord::Migration[5.2]
  def change
    unless column_exists?(:spree_users, :confirmation_token)
      add_column :spree_users, :confirmation_token, :string
    end
    unless column_exists?(:spree_users, :confirmed_at)
      add_column :spree_users, :confirmed_at, :datetime
    end
    unless column_exists?(:spree_users, :confirmation_sent_at)
      add_column :spree_users, :confirmation_sent_at, :datetime
    end
  end
end
