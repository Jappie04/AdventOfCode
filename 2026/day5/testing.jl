include("part1.jl")
include("pathToInput.jl")

if myAppend(0, 9) != 9
    println("append function did not replace zero by nine")
end
if myAppend(9, 9) != 99
    println("append function did not make 99")
end
if myAppend(123, 5) != 1235
    println("append function did not work")
end

if myMultiply(0, 11) != 0
    println("multiply function did not return 0")
end
if myMultiply(123, 11) != 1353
    println("mutiply function does not multiply correctly")
end

if myDivide(118, 7) != 16
    println("divide doesn't work")
end
if myDivide(16, 6) != 2
    println("divide doesn't work")
end
if myDivide(0, 10) != 0
    println("divide for 0 doesnt work")
end
if myDivide(1, 5) != 0
    println("divide doesnt work")
end

if myReplace(101, 1, 8) != 808
    println("replace doesnt work")
end

if myReplace(0, 0, 8) != 8
    println("replace doesnt work on 0")
end

if decToOct(123) != 173
    println("decimal to octal doesnt work")
end

if decToOct(173) != 255
    println("decimal to oct doesnt work")
end

if decToOct(1) != 1
    println("oct doesnt work")
end
# @show decToOct(10)

if bksp(26) != 2
    println("bksp button doesnt work")
end
if bksp(2) != 0
    println("bksp button doesnt work")
end
if bksp(0) != 0
    println("bksp button doesnt work")
end

allPossibleValues = Set(0)
part1(pathToInput * "input.txt")
println(sum(allPossibleValues))