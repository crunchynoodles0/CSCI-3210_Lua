local Roster = require("Roster") -- imports the roster class

class = Roster.Instantiate() -- makes the Roster class

file = io.open("scores.txt", "r") -- Gets the file ready to read

file:read() -- Skips through the first line
for line in file:lines() do -- Reads every line in the file
    local count = 1
    local words = {} -- An array that holds each word
    for word in string.gmatch(line, "%S+") do -- Goes through each word in the line
        words[count] = word -- Gets the proper word set to each point
        count = count + 1
    end
    class:addStudent(words[1], words[2], words[3], words[4], words[5], words[6]) -- Adds a student to the roster class
end
file:close()

class:calcGrades() -- Calculates the grades for all the students

print("What student would you like to find?") -- Asks the user for a specific student
local student = io.read() -- Reads input from user
class:getStudent(student) -- Gets the information of that student

print("What student would you like to find?")
local student = io.read()
class:getStudent(student)

print("C#", "", "CLA", "OLA", "Quiz", "Exam", "FinalExam")
class:printStudents() -- Prints the information of all the students
print()
print(string.format("average \t%.1f\t%.1f\t%.1f\t%.1f\t%.1f", class:getAverageCla(), class:getAverageOla(),
    class:getAverageQuiz(), class:getAverageExam(), class:getAverageFinal())) -- Prints the average for each part
print(string.format("highest \t%d\t%d\t%d\t%d\t%d", class:getHighestCla(), class:getHighestOla(),
    class:getHighestQuiz(), class:getHighestExam(), class:getHighestFinal())) -- Prints the highest grade for each part
