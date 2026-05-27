[
  [1, 1, "A"],
  [1, 1, "B"],
  [1, 2, "A"],
  [2, 1, "A"]
].each do |school_id, number, letter|
  SchoolClass.find_or_create_by!(school_id: school_id, number: number, letter: letter)
end
