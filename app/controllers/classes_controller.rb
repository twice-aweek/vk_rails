class ClassesController < ApplicationController
  def index
    classes = SchoolClass
              .where(school_id: params[:school_id])
              .order(:number, :letter, :id)

    render json: { data: classes.map { |school_class| class_json(school_class) } }
  end

  private

  def class_json(school_class)
    {
      id: school_class.id,
      number: school_class.number,
      letter: school_class.letter,
      students_count: school_class.students_count
    }
  end
end
