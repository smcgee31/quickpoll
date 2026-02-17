class CreateLaunches < ActiveRecord::Migration[8.0]
  def change
    create_table :launches, id: :uuid do |t|
      t.references :lti_registration, null: false, foreign_key: true, type: :uuid
      t.string :user_id, null: false
      t.string :context_id
      t.string :resource_link_id
      t.text :roles, array: true, default: []
      t.string :name
      t.string :email
      t.string :given_name
      t.string :family_name
      t.jsonb :launch_data, default: {}, null: false

      t.timestamps
    end

    add_index :launches, [:lti_registration_id, :user_id, :context_id],
              name: 'idx_launches_on_reg_user_context'
  end
end
