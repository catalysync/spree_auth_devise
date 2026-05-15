class RenameColumnsForDevise < ActiveRecord::Migration[5.2]
  def up
    return if column_exists?(:spree_users, :password_salt)
    if column_exists?(:spree_users, :crypted_password) && !column_exists?(:spree_users, :encrypted_password)
      rename_column :spree_users, :crypted_password, :encrypted_password
    end
    if column_exists?(:spree_users, :salt) && !column_exists?(:spree_users, :password_salt)
      rename_column :spree_users, :salt, :password_salt
    end
    if column_exists?(:spree_users, :remember_token_expires_at) && !column_exists?(:spree_users, :remember_created_at)
      rename_column :spree_users, :remember_token_expires_at, :remember_created_at
    end
    if column_exists?(:spree_users, :login_count) && !column_exists?(:spree_users, :sign_in_count)
      rename_column :spree_users, :login_count, :sign_in_count
    end
    if column_exists?(:spree_users, :failed_login_count) && !column_exists?(:spree_users, :failed_attempts)
      rename_column :spree_users, :failed_login_count, :failed_attempts
    end
    if column_exists?(:spree_users, :single_access_token) && !column_exists?(:spree_users, :reset_password_token)
      rename_column :spree_users, :single_access_token, :reset_password_token
    end
    if column_exists?(:spree_users, :current_login_at) && !column_exists?(:spree_users, :current_sign_in_at)
      rename_column :spree_users, :current_login_at, :current_sign_in_at
    end
    if column_exists?(:spree_users, :last_login_at) && !column_exists?(:spree_users, :last_sign_in_at)
      rename_column :spree_users, :last_login_at, :last_sign_in_at
    end
    if column_exists?(:spree_users, :current_login_ip) && !column_exists?(:spree_users, :current_sign_in_ip)
      rename_column :spree_users, :current_login_ip, :current_sign_in_ip
    end
    if column_exists?(:spree_users, :last_login_ip) && !column_exists?(:spree_users, :last_sign_in_ip)
      rename_column :spree_users, :last_login_ip, :last_sign_in_ip
    end
    unless column_exists?(:spree_users, :authentication_token)
      add_column :spree_users, :authentication_token, :string
    end
    unless column_exists?(:spree_users, :unlock_token)
      add_column :spree_users, :unlock_token, :string
    end
    unless column_exists?(:spree_users, :locked_at)
      add_column :spree_users, :locked_at, :datetime
    end
    if column_exists?(:spree_users, :openid_identifier)
      remove_column :spree_users, :openid_identifier
    end
  end

  def down
    if column_exists?(:spree_users, :authentication_token)
      remove_column :spree_users, :authentication_token
    end
    if column_exists?(:spree_users, :locked_at)
      remove_column :spree_users, :locked_at
    end
    if column_exists?(:spree_users, :unlock_token)
      remove_column :spree_users, :unlock_token
    end
    if column_exists?(:spree_users, :last_sign_in_ip) && !column_exists?(:spree_users, :last_login_ip)
      rename_column :spree_users, :last_sign_in_ip, :last_login_ip
    end
    if column_exists?(:spree_users, :current_sign_in_ip) && !column_exists?(:spree_users, :current_login_ip)
      rename_column :spree_users, :current_sign_in_ip, :current_login_ip
    end
    if column_exists?(:spree_users, :last_sign_in_at) && !column_exists?(:spree_users, :last_login_at)
      rename_column :spree_users, :last_sign_in_at, :last_login_at
    end
    if column_exists?(:spree_users, :current_sign_in_at) && !column_exists?(:spree_users, :current_login_at)
      rename_column :spree_users, :current_sign_in_at, :current_login_at
    end
    if column_exists?(:spree_users, :reset_password_token) && !column_exists?(:spree_users, :single_access_token)
      rename_column :spree_users, :reset_password_token, :single_access_token
    end
    if column_exists?(:spree_users, :failed_attempts) && !column_exists?(:spree_users, :failed_login_count)
      rename_column :spree_users, :failed_attempts, :failed_login_count
    end
    if column_exists?(:spree_users, :sign_in_count) && !column_exists?(:spree_users, :login_count)
      rename_column :spree_users, :sign_in_count, :login_count
    end
    if column_exists?(:spree_users, :remember_created_at) && !column_exists?(:spree_users, :remember_token_expires_at)
      rename_column :spree_users, :remember_created_at, :remember_token_expires_at
    end
    if column_exists?(:spree_users, :password_salt) && !column_exists?(:spree_users, :salt)
      rename_column :spree_users, :password_salt, :salt
    end
    if column_exists?(:spree_users, :encrypted_password) && !column_exists?(:spree_users, :crypted_password)
      rename_column :spree_users, :encrypted_password, :crypted_password
    end
    unless column_exists?(:spree_users, :unlock_token)
      add_column :spree_users, :unlock_token, :string
    end
    unless column_exists?(:spree_users, :openid_identifier)
      add_column :spree_users, :openid_identifier, :string
    end
  end
end
