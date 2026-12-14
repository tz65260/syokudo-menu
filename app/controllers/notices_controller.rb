#お知らせ
class NoticesController < ApplicationController
  before_action :authenticate_admin!, except: [:index]
  before_action :set_notice, only: [:edit, :update, :destroy]

  def index
    @notices = Notice.order(created_at: :desc)
  end

  def new
    @notice = Notice.new
  end

  def create
    @notice = Notice.new(notice_params)

    if @notice.save
      redirect_to notices_path, notice: "お知らせを登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @notice.update(notice_params)
      redirect_to notices_path, notice: "更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @notice.destroy
    redirect_to notices_path, notice: "削除しました"
  end

  private

  def set_notice
    @notice = Notice.find(params[:id])
  end

  def notice_params
    params.require(:notice).permit(
      :title,
      :content,
      :image
    )
  end
end