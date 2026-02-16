class Movie < ApplicationRecord
  belongs_to :category

  has_many :reviews, dependent: :destroy
  has_many :castings, dependent: :destroy
  has_many :actors, -> { distinct }, through: :castings
  has_one :trailer, dependent: :destroy
  has_one :heroine, dependent: :destroy
end
