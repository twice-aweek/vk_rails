class CreateStudents < ActiveRecord::Migration[7.1]
  def change
    create_table :students do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :surname, null: false
      t.integer :class_id, null: false
      t.integer :school_id, null: false

      t.timestamps
    end

    add_index :students, :class_id
    add_index :students, :school_id
    add_foreign_key :students, :classes, column: :class_id
  end
end
