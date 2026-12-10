class CreateCaves < ActiveRecord::Migration[7.2]
  def change
    create_table :caves do |t|
      t.string :name
      t.string :address
      t.float :latitude
      t.float :longitude
      t.text :description

      t.timestamps
    end
  end
end
