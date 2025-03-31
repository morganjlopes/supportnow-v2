class CreateCampaignSections < ActiveRecord::Migration[8.0]
  def change
    create_table :campaign_sections do |t|
      t.references :campaign, null: false, foreign_key: true
      t.integer    :visibility, default: 0
      t.string     :name
      t.integer    :section_type, default: 0
      t.integer    :section_size, default: 0
      t.boolean    :is_pinned,    default: false
      t.string     :slug
      t.uuid       :uuid
      t.integer    :position

      t.timestamps
    end

    add_reference :campaign_sections, :created_by, index: true, foreign_key: { to_table: :users }
  end
end
