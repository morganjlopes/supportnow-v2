class Public::PostsController < ApplicationController
  before_action :_set_post, only: %i[ show ]

  def show
  end

  private

  def _set_post
    @post = Post.find(params.expect(:id))
  end
end
