class CreatePolls < ActiveRecord::Migration[8.0]
  def change
    create_table :polls, id: :uuid do |t|
      t.references :lti_registration, null: false, foreign_key: true, type: :uuid
      t.string :context_id, null: false
      t.string :creator_id, null: false
      t.text :question, null: false
      t.jsonb :options, default: [], null: false

      t.timestamps
    end

    add_index :polls, [:context_id, :created_at]
  end
end
