class CreateVotes < ActiveRecord::Migration[8.0]
  def change
    create_table :votes, id: :uuid do |t|
      t.references :poll, null: false, foreign_key: true, type: :uuid
      t.string :user_id, null: false
      t.integer :option_index, null: false

      t.timestamps
    end

    add_index :votes, [:poll_id, :user_id], unique: true
  end
end
