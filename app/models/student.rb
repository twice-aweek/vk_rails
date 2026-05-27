class Student < ApplicationRecord
  belongs_to :school_class,
             class_name: "SchoolClass",
             foreign_key: :class_id,
             counter_cache: :students_count

  validates :first_name, :last_name, :surname, :school_id, presence: true
  validate :class_from_same_school

  private

  def class_from_same_school
    return if school_class.blank?
    return if school_class.school_id == school_id

    errors.add(:class_id, "does not belong to this school")
  end
end
