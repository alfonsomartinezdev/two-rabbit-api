class AddVerifiedToSubscribers < ActiveRecord::Migration[8.0]
  def change
    add_column :subscribers, :verified, :boolean, default: false, null: false
    add_column :subscribers, :verification_token, :string
    add_column :subscribers, :verification_sent_at, :datetime

    add_index :subscribers, :verification_token, unique: true
  end
end
