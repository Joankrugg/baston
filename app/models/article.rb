class Article < ApplicationRecord
  has_one_attached :photo
  has_many :comments, dependent: :destroy

  scope :current, -> { find_by(is_current: true) }

  def stance_stats
    total = comments.count.to_f
    return { good: 0, bad: 0, nuanced: 0, uninteresting: 0 } if total.zero?

    stances = %w[good bad nuanced uninteresting]
    stances.to_h do |s|
      [s.to_sym, (comments.where(stance: s).count / total * 100).round]
    end
  end

end
