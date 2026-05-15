class ConvertUserRememberField < ActiveRecord::Migration[5.2]
  def up
    if column_exists?(:spree_users, :remember_created_at)
      remove_column :spree_users, :remember_created_at
    end
    unless column_exists?(:spree_users, :remember_created_at)
      add_column :spree_users, :remember_created_at, :datetime
    end
  end

  def down
    if column_exists?(:spree_users, :remember_created_at)
      remove_column :spree_users, :remember_created_at
    end
    unless column_exists?(:spree_users, :remember_created_at)
      add_column :spree_users, :remember_created_at, :string
    end
  end
end
