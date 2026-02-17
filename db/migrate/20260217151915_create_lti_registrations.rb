class CreateLtiRegistrations < ActiveRecord::Migration[8.0]
  def change
    create_table :lti_registrations, id: :uuid do |t|
      t.references :lti_deployment, null: false, foreign_key: true, type: :uuid
      t.string :client_id, null: false
      t.text :public_key, null: false
      t.text :private_key, null: false
      t.string :tool_name, null: false
      t.jsonb :configuration, default: {}, null: false

      t.timestamps
    end

    add_index :lti_registrations, :client_id, unique: true
  end
end
