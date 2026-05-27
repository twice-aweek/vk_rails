class SchoolClass < ApplicationRecord
  self.table_name = "classes"

  has_many :students, foreign_key: :class_id, dependent: :destroy

  validates :school_id, :number, :letter, presence: true
  validates :letter, length: { maximum: 3 }
  validates :number, numericality: { only_integer: true, greater_than: 0 }
end
