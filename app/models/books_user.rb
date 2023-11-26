class BooksUser < ApplicationRecord
  belongs_to :book
  belongs_to :user

  enum reading_status: { queued: 0, reading: 1, finished: 2 }
end
