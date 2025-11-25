local Student = require("Student") -- Import the student class
-- Named the class with the proper variable
local Roster = {
    Students = {}
}
-- Roster is now a metatable that can have functions access it
Roster.__index = Roster

function Roster.Instantiate()
    local self = setmetatable({}, Roster) -- Self can now access the Roster class
    return self
end

-- Adds a student to the Students dict
function Roster:addStudent(id, cla, ola, quiz, exam, final_exam)
    local student1 = Student.Instantiate(id, cla, ola, quiz, exam, final_exam) -- makes a new student object
    self.Students[id] = student1 -- adds it to the dict
end

-- calculates the grade for every student object
function Roster:calcGrades()
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        v:getGrade()
    end
end

-- Gets the average Cla for every student object
function Roster:getAverageCla()
    local avg = 0
    local count = 0 -- counts the amount of students
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        avg = v:returnCla() + avg -- adds each grade to avg
        count = count + 1
    end
    avg = avg / count
    return avg
end

-- Gets the average Ola for every student object
function Roster:getAverageOla()
    local avg = 0
    local count = 0 -- counts the amount of students
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        avg = v:returnOla() + avg -- adds each grade to avg
        count = count + 1
    end
    avg = avg / count
    return avg
end

-- Gets the average Quiz for every student object
function Roster:getAverageQuiz()
    local avg = 0
    local count = 0 -- counts the amount of students
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        avg = v:returnQuiz() + avg -- adds each grade to avg
        count = count + 1
    end
    avg = avg / count
    return avg
end

-- Gets the average exam for every student object
function Roster:getAverageExam()
    local avg = 0
    local count = 0 -- counts the amount of students
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        avg = v:returnExam() + avg -- adds each grade to avg
        count = count + 1
    end
    avg = avg / count
    return avg
end

-- Gets the average final exam for every student object
function Roster:getAverageFinal()
    local avg = 0
    local count = 0 -- counts the amount of students
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        avg = v:returnFinal() + avg -- adds each grade to avg
        count = count + 1
    end
    avg = avg / count
    return avg
end

-- Gets the highest cla grade
function Roster:getHighestCla()
    local highest = 0
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        if tonumber(highest) < tonumber(v:returnCla()) then -- Checks if number is higher than highest
            highest = v:returnCla()
        end
    end
    return highest
end

-- Gets the highest ola grade
function Roster:getHighestOla()
    local highest = 0
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        if tonumber(highest) < tonumber(v:returnOla()) then -- Checks if number is higher than highest
            highest = v:returnOla()
        end
    end
    return highest
end

-- Gets the highest quiz grade
function Roster:getHighestQuiz()
    local highest = 0
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        if tonumber(highest) < tonumber(v:returnQuiz()) then -- Checks if number is higher than highest
            highest = v:returnQuiz()
        end
    end
    return highest
end

-- Gets the highest exam grade
function Roster:getHighestExam()
    local highest = 0
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        if tonumber(highest) < tonumber(v:returnExam()) then -- Checks if number is higher than highest
            highest = v:returnExam()
        end
    end
    return highest
end

-- Gets the highest final exam grade
function Roster:getHighestFinal()
    local highest = 0
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        if tonumber(highest) < tonumber(v:returnFinal()) then -- Checks if number is higher than highest
            highest = v:returnFinal()
        end
    end
    return highest
end

-- Gets the information of one specific student
function Roster:getStudent(id)
    if self.Students[id] ~= nil then -- Checks if student exists
        print("C#", "", "CLA", "OLA", "Quiz", "Exam", "FinalExam")
        self.Students[id]:printGrade() -- Prints out the information of that student
        print()
    else
        print("Student with that C# doesn't exist")
        print()
    end
end

-- prints out all the students
function Roster:printStudents()
    for i, v in pairs(self.Students) do -- Goes through every object in the dict
        v:printGrade()
    end
end
return Roster
