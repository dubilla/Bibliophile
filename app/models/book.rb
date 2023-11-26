class Books < ApplicationRecord
  validates :title, presence: true
end
