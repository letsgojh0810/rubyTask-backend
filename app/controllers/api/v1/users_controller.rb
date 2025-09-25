class Api::V1::UsersController < ApplicationController
  # GET /api/v1/users
  def index
    # N+1 문제를 방지하기 위해 `includes`를 사용하여 관련된 user_memberships와 membership 정보를 미리 불러옵니다.
    @users = User.includes(user_memberships: :membership)

    # 각 사용자의 정보를 원하는 JSON 형태로 가공하여 응답합니다.
    render json: @users.map { |user|
      {
        id: user.id,
        name: user.name,
        created_at: user.created_at,
        updated_at: user.updated_at,
        # 사용자가 가진 멤버십 정보를 배열 형태로 추가합니다.
        memberships: user.user_memberships.map { |um|
          {
            user_membership_id: um.id,
            name: um.membership.name,
            expires_at: um.expires_at
          }
        }
      }
    }
  end
end

