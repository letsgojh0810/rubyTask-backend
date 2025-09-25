class User < ApplicationRecord
  # User는 여러 개의 UserMembership을 가집니다.
  # 만약 User가 삭제되면, 관련된 UserMembership 기록도 함께 삭제됩니다.
  has_many :user_memberships, dependent: :destroy

  # User는 user_memberships 테이블을 '통해서' 여러 개의 Membership을 가집니다.
  has_many :memberships, through: :user_memberships
end

