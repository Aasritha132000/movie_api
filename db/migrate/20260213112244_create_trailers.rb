class CreateTrailers < ActiveRecord::Migration[8.1]
  def change
    create_table :trailers do |t|
      t.string :title
      t.references :movie, null: false, foreign_key: true

      t.timestamps
    end
  end
end
