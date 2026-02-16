class Actor < ApplicationRecord
  has_many :castings, dependent: :destroy
  has_many :movies, -> { distinct }, through: :castings
end
