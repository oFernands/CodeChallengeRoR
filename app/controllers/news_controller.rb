class NewsController < ApplicationController
  before_action :authenticate_user!

  def search
    query = params[:query].present? ? params[:query] : "latest"

    @articles = NewsApiService.fetch_all_articles(query)
    @articles = Kaminari.paginate_array(@articles).page(params[:page]).per(10)
  end

  def read_later
    read_laters = current_user.read_laters.includes(:article)

    if params[:tag_id].present?
      tag = Tag.find_by(id: params[:tag_id])
      read_laters = read_laters.with_tag(tag) if tag
    end

    @saved_articles = read_laters.page(params[:page]).per(10)
    # @saved_articles = current_user.read_laters.includes(:article).page(params[:page]).per(10)
  end
end
