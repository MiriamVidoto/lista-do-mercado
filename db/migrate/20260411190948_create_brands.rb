class CreateBrands < ActiveRecord::Migration[8.1]
  def change
    create_table :brands do |t|
      t.text :description
      t.string :title

      t.timestamps
    end
  end
end
