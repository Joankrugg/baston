class CreateComments < ActiveRecord::Migration[8.0]
  def change
    create_table :comments do |t|
      t.string :user_name
      t.string :stance
      t.text :body
      t.references :article, null: false, foreign_key: true

      t.timestamps
    end
  end
end
