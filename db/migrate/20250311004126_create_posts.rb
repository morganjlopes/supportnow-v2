class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.references :postable, polymorphic: true, index: true
      t.string     :name
      t.string     :slug
      t.uuid       :uuid
      t.integer    :post_type,  default: 0
      t.integer    :visibility, default: 0
      t.boolean    :is_pinned,  default: false
      t.datetime   :published_at
      t.jsonb      :tags, default: []

      t.timestamps
    end

    add_reference :posts, :parent, index: true, foreign_key: { to_table: :posts }
  end
end
