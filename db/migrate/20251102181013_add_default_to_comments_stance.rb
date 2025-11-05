class AddDefaultToCommentsStance < ActiveRecord::Migration[7.1]
  def change
    change_column_default :comments, :stance, from: nil, to: "nuanced"
  end
end
