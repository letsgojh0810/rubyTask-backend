Rails.application.routes.draw do
  # API 버전을 관리하기 위해 네임스페이스를 사용합니다.
  # 모든 경로는 /api/v1/ 로 시작하게 됩니다.
  namespace :api do
    namespace :v1 do
      # /api/v1/memberships 경로에 대한 요청을 MembershipsController가 처리합니다.
      # index(목록 조회), create(생성), destroy(삭제) 액션만 사용합니다.
      resources :memberships, only: [:index, :create, :destroy]

      # /api/v1/users 경로에 대한 요청을 UsersController가 처리합니다.
      resources :users, only: [:index] do
        # 특정 유저에게 멤버십을 할당하거나 삭제하는 경로는 user에 중첩시킵니다.
        # 예: POST /api/v1/users/1/user_memberships
        resources :user_memberships, only: [:create, :destroy]
      end
    end
  end
end

