class CreateClasses < ActiveRecord::Migration[7.1]
  def change
    create_table :classes, id: :integer do |t|
      t.integer :school_id, null: false
      t.integer :number, null: false
      t.string :letter, null: false
      t.integer :students_count, null: false, default: 0

      t.timestamps
    end

    add_index :classes, :school_id
    add_index :classes, %i[school_id number letter], unique: true
  end
end
