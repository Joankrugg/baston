class PagesController < ApplicationController
  def home
    @article = Article.current || Article.order(published_at: :desc).first
    @yesterday_article = Article.where(is_current: false)
                                .order(published_at: :desc)
                                .offset(0)
                                .first
  end
end
