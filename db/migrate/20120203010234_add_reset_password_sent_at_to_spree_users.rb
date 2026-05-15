class AddResetPasswordSentAtToSpreeUsers < ActiveRecord::Migration[5.2]
  def change
    unless column_exists?(:spree_users, :reset_password_sent_at)
      add_column :spree_users, :reset_password_sent_at, :datetime
    end
  end
end
