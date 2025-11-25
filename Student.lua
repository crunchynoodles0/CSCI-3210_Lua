-- Gets all the private variables for the student class
local Student = {
    id = 0,
    cla = 0,
    ola = 0,
    quiz = 0,
    exam = 0,
    final_exam = 0,
    total_points = 0,
    letter_grade = 'Z'
}
-- Set it to be a metatable so that other functions can have access to it
Student.__index = Student
-- Instantiates the new object in the class and puts all the information into the student object
function Student.Instantiate(id, cla, ola, quiz, exam, final_exam)
    local self = setmetatable({}, Student) -- Makes self an object that has access to the class
    self.id = id
    self.cla = cla
    self.ola = ola
    self.quiz = quiz
    self.exam = exam
    self.final_exam = final_exam
    return self
end
-- Calculates the grade in points and letter
function Student:getGrade()
    self.total_points = self.cla + self.ola + self.quiz + self.exam + self.final_exam -- Gets the grade total
    -- Gets the letter grade
    if self.total_points >= 90 then
        self.letter_grade = 'A'
    elseif self.total_points >= 87 then
        self.letter_grade = "B+"
    elseif self.total_points >= 83 then
        self.letter_grade = "B"
    elseif self.total_points >= 80 then
        self.letter_grade = "B-"
    elseif self.total_points >= 77 then
        self.letter_grade = "C+"
    elseif self.total_points >= 73 then
        self.letter_grade = "C"
    elseif self.total_points >= 70 then
        self.letter_grade = "C-"
    elseif self.total_points >= 67 then
        self.letter_grade = "D+"
    elseif self.total_points >= 63 then
        self.letter_grade = "D"
    elseif self.total_points >= 60 then
        self.letter_grade = "D-"
    else
        self.letter_grade = "F"
    end
end
-- Gets the cla grade
function Student:returnCla()
    return self.cla
end
-- Gets the ola grade
function Student:returnOla()
    return self.ola
end
-- Gets the quiz grade
function Student:returnQuiz()
    return self.quiz
end
-- Gets the exam grade
function Student:returnExam()
    return self.exam
end
-- Gets the final exam grade
function Student:returnFinal()
    return self.final_exam
end

-- Prints out each student in the proper format
function Student:printGrade()
    print(self.id, self.cla, self.ola, self.quiz, self.exam, self.final_exam, self.letter_grade)

end
return Student
