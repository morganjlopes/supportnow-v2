class AddScopesToCampaignSections < ActiveRecord::Migration[8.0]
  def change
    add_column :campaign_sections, :scopes, :text, array: true
  end
end
