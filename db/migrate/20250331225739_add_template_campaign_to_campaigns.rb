class AddTemplateCampaignToCampaigns < ActiveRecord::Migration[8.0]
  def change
    add_reference :campaigns, :template_campaign, index: true, foreign_key: { to_table: :campaigns }
  end
end
