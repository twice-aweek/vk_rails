class StudentsController < ApplicationController
  def index
    students = Student
               .where(school_id: params[:school_id], class_id: params[:class_id])
               .order(:id)

    render json: { data: students.map { |student| student_json(student) } }
  end

  def create
    student = Student.new(student_params)

    if student.save
      response.set_header("X-Auth-Token", auth_token_for(student.id))
      render json: student_json(student), status: :created
    else
      render json: { errors: student.errors.full_messages }, status: :method_not_allowed
    end
  end

  def destroy
    return head :bad_request unless valid_user_id?
    return head :unauthorized unless authorized_for?(params[:user_id])

    student = Student.find_by(id: params[:user_id])
    return head :bad_request unless student

    student.destroy
    head :no_content
  end

  private

  def student_params
    source = params[:student].present? ? params.require(:student) : params
    source.permit(:first_name, :last_name, :surname, :class_id, :school_id)
  end

  def student_json(student)
    {
      id: student.id,
      first_name: student.first_name,
      last_name: student.last_name,
      surname: student.surname,
      class_id: student.class_id,
      school_id: student.school_id
    }
  end
end
