class CreateHeroines < ActiveRecord::Migration[8.1]
  def change
    create_table :heroines do |t|
      t.string :name
      t.references :movie, null: false, foreign_key: true

      t.timestamps
    end
  end
end
