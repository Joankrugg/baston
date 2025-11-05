class CommentsController < ApplicationController
  def create
    @comment = Comment.new(comment_params)
    if @comment.save
      @article = @comment.article
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @article }
      end
    else
      redirect_to @comment.article, alert: "Impossible de publier ton commentaire."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:user_name, :stance, :body, :article_id)
  end
end
