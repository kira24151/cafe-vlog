class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :cafe, null: false, foreign_key: true
      t.date :visited_on
      t.text :content
      t.boolean :is_public

      t.timestamps
    end
  end
end
