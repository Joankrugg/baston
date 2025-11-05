class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.string :title
      t.text :content
      t.string :source_url
      t.datetime :published_at
      t.boolean :is_current

      t.timestamps
    end
  end
end
