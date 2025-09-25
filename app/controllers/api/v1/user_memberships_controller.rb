class Api::V1::UserMembershipsController < ApplicationController
  # create, destroy 액션이 실행되기 전에 항상 set_user 메서드를 먼저 실행합니다.
  before_action :set_user

  # POST /api/v1/users/:user_id/user_memberships
  # 멤버십을 사용자에게 부여합니다.
  def create
    # 요청받은 membership_id로 멤버십 정보를 찾습니다.
    membership = Membership.find(params[:membership_id])
    # 멤버십의 기간을 기반으로 만료일을 계산합니다.
    expires_at = Time.current + membership.duration_days.days

    # user_id와 membership_id를 연결하고 만료일을 설정하여 새로운 UserMembership을 생성합니다.
    @user_membership = @user.user_memberships.new(membership: membership, expires_at: expires_at)

    # 데이터베이스에 성공적으로 저장되면 생성된 정보를, 실패하면 에러를 반환합니다.
    if @user_membership.save
      render json: @user_membership, status: :created
    else
      render json: @user_membership.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/users/:user_id/user_memberships/:id
  # 사용자의 특정 멤버십을 삭제합니다.
  def destroy
    # 해당 사용자가 가진 멤버십 중에서 id가 일치하는 것을 찾아 삭제합니다.
    @user_membership = @user.user_memberships.find(params[:id])
    @user_membership.destroy
    # 성공적으로 삭제되었으며 별도의 본문 내용이 없음을 알립니다.
    head :no_content
  end

  private

  # 중복되는 코드를 줄이기 위해 user를 찾는 로직을 private 메서드로 분리합니다.
  def set_user
    # URL의 :user_id 파라미터를 이용해 해당 사용자를 찾습니다.
    @user = User.find(params[:user_id])
  end
end