class CommentsController < ApplicationController
  before_action :set_post, only: [:create]
    
 def create 
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    if @comment.save
      redirect_to @post, notice: "Comment was successfully created."
    else
      redirect_to @post, alert: "Failed to create comment."
    end
  end

  def destroy
    @comment = Comment.find(params[:id])
    @post = @comment.post
    @comment.destroy
    redirect_to @post, notice: "Comment was successfully destroyed."
  end

   private
    def set_post
        @post = Post.find(params[:post_id])
    end
    
    def comment_params
      params.require(:comment).permit(:content)
    end

  end

    