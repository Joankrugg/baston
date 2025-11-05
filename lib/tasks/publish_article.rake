namespace :articles do
  desc "Publie l'article du jour (le plus récent)"
  task publish_today: :environment do
    # 1. on désactive tout
    Article.update_all(is_current: false)

    # 2. on prend le plus récent publié
    article = Article.order(published_at: :desc).first

    if article
      article.update!(is_current: true)
      puts "[#{Time.current}] Article publié : #{article.title}"
    else
      puts "[#{Time.current}] Aucun article à publier."
    end
  end
end
