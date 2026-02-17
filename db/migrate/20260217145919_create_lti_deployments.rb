class CreateLtiDeployments < ActiveRecord::Migration[8.0]
  def change
    create_table :lti_deployments, id: :uuid do |t|
      t.references :lti_platform, null: false, foreign_key: true, type: :uuid
      t.string :deployment_id, null: false

      t.timestamps
    end

    add_index :lti_deployments, [:lti_platform_id, :deployment_id],
              unique: true,
              name: 'idx_deployments_on_platform_and_id'
  end
end
