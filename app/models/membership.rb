class Membership < ApplicationRecord
  # Membership은 여러 개의 UserMembership을 가집니다.
  has_many :user_memberships, dependent: :destroy

  # Membership은 user_memberships 테이블을 '통해서' 여러 명의 User를 가집니다.
  has_many :users, through: :user_memberships
end