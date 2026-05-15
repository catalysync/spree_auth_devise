class AddDeletedAtToUsers < ActiveRecord::Migration[5.2]
  def change
    unless column_exists?(:spree_users, :deleted_at)
      add_column :spree_users, :deleted_at, :datetime
    end
    unless index_exists?(:spree_users, :deleted_at)
      add_index :spree_users, :deleted_at
    end
  end
end
