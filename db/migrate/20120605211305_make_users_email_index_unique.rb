class MakeUsersEmailIndexUnique < ActiveRecord::Migration[5.2]
  def up
    unless index_exists?("spree_users", ["email"])
      add_index "spree_users", ["email"], name: "email_idx_unique", unique: true
    end
  end

  def down
    remove_index "spree_users", name: "email_idx_unique"
  end
end
