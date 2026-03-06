class Like < ApplicationRecord
  belongs_to :user
  belongs_to :post

  broadcasts_refreshes_to :post
end
