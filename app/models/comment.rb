class Comment < ApplicationRecord
  belongs_to :article

  enum :stance, {
    good: "good",
    bad: "bad",
    nuanced: "nuanced",
    uninteresting: "uninteresting"
  }

  validates :user_name, :body, :stance, presence: true

  def day_offset
    return nil unless article&.published_at && created_at
    days = (created_at.to_date - article.published_at.to_date).to_i
    case days
    when 0 then "J+0"
    when 1 then "J+1"
    else "J+#{days}"
    end
  end
end


