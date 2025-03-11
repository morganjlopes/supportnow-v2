class CreateSocialProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :social_profiles do |t|
      t.references :profilable, polymorphic: true
      t.integer    :brand
      t.string     :url
      t.text       :bio
      t.string     :username
      t.string     :photo_url

      t.timestamps
    end
  end
end
