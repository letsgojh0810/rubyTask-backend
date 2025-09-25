class Api::V1::MembershipsController < ApplicationController
  # GET /api/v1/memberships (모든 멤버십 목록 조회)
  def index
    @memberships = Membership.all
    render json: @memberships
  end

  # POST /api/v1/memberships (새로운 멤버십 생성)
  def create
    @membership = Membership.new(membership_params)
    if @membership.save
      render json: @membership, status: :created
    else
      render json: @membership.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/memberships/:id (멤버십 삭제)
  def destroy
    @membership = Membership.find(params[:id])
    @membership.destroy
    head :no_content # 성공적으로 삭제되었으며 별도의 본문 내용이 없음을 알림
  end

  private

  # 스트롱 파라미터: 허용된 파라미터만 받아 보안을 강화합니다.
  def membership_params
    params.require(:membership).permit(:name, :duration_days, permissions: [:learn, :chat, :analyze])
  end
end

