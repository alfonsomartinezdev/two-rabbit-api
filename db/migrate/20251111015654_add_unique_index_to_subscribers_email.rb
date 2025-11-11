class AddUniqueIndexToSubscribersEmail < ActiveRecord::Migration[8.0]
  def change
      add_index :subscribers, :email, unique: true
  end
end
