function myAppend(currentValue :: Int, valueToAppend :: Int, base=10)
    if currentValue == 0
        newValue = valueToAppend
    else
        newValue = currentValue * base + valueToAppend
    end

    return newValue
end

function myMultiply(currentValue :: Int, valueToMultiply :: Int)
    return currentValue * valueToMultiply
end

function myDivide(currentValue :: Int, valueToDivide :: Int)
    return currentValue ÷ valueToDivide
end

function myReplace(currentValue :: Int, valueToReplace :: Int, valueToReplaceBy :: Int)
    if currentValue == 0
        if valueToReplace == 0
            newValue = valueToReplaceBy
        else
            newValue = 0
        end
        return newValue
    end        

    truncatedValue = currentValue
    newValueAsArray = []
    while truncatedValue > 0
        rightmostDigit = truncatedValue % 10
        if rightmostDigit == valueToReplace
            push!(newValueAsArray, valueToReplaceBy)
        else
            push!(newValueAsArray, rightmostDigit)
        end
        truncatedValue ÷= 10
    end

    newValue = 0
    for index in length(newValueAsArray):-1:1
        newValue = myAppend(newValue, newValueAsArray[index])
    end
    return newValue
end

function decToOct(currentValue :: Int)
    if currentValue < 8
        return currentValue
    end
    if currentValue == 8
        return 10
    end

    max_power = 1
    while currentValue > 8^max_power
        max_power += 1
    end

    remainder = currentValue
    octReprAsArr = []
    for i in max_power-1:-1:0
        push!(octReprAsArr, remainder ÷ (8^i)) 
        remainder = remainder % (8^i)
    end

    newValue = 0
    for int in octReprAsArr
        newValue = myAppend(newValue, int, 10)
    end
    return newValue
end

function bksp(currentValue :: Int)
    if currentValue ÷ 10 == 0
        return 0
    end

    return currentValue ÷ 10
end

function parse_input(fileName :: String)
    file = open(fileName)

    inputLine = readline(file)
    buttons =  split(inputLine, " ")
    allButtons = Dict()
    for button in buttons
        buttonText = button[2:end-1]
        lengthButtonText = length(buttonText)
        if lengthButtonText == 1
            addToDict(allButtons, "append", parse(Int, buttonText))
        elseif lengthButtonText == 2
            if buttonText[1] == '*' 
                addToDict(allButtons, "multiply", parse(Int, buttonText[2]))
            elseif buttonText[1] == '/'
                addToDict(allButtons, "divide", parse(Int, buttonText[2]))
            end
        elseif lengthButtonText == 3
            addToDict(allButtons, "oct", nothing)
        elseif lengthButtonText == 4
            if buttonText == "bksp"
                addToDict(allButtons, "bksp", nothing)
            elseif buttonText[2:3] == "->"
                addToDict(allButtons, "replace", (parse(Int, buttonText[1]), parse(Int, buttonText[4])))
            end 
        end
    end

    # goes well

    firstItPossibleValues = Set(0)

    if haskey(allButtons, "append")
        for appendValue in allButtons["append"]
            newValue = appendValue
            push!(firstItPossibleValues, newValue)
            push!(allPossibleValues, newValue)
        end
    end
    if haskey(allButtons, "replace")
        for (valueToReplace, valueToReplaceBy) in allButtons["replace"]
            if valueToReplace == 0
                newValue = valueToReplaceBy
                push!(firstItPossibleValues, newValue)
                push!(allPossibleValues, newValue)
            end
        end
    end 

    # all goes well
    prevItPossibleValues = Set(0)
    newItPossibleValues = firstItPossibleValues
    while ! issetequal(prevItPossibleValues, newItPossibleValues)
        prevItPossibleValues = newItPossibleValues
        newItPossibleValues = calculateNextItPossibleValues(prevItPossibleValues, allButtons)
    end

    return allPossibleValues
end

function addToDict(dict, key, value)
    if haskey(dict, key)
        push!(dict[key], value)
    else
        dict[key] = [value]
    end
end

function calculateNextItPossibleValues(prevItPossibleValues :: Set, allButtons :: Dict)
    global allPossibleValues
    newItPossibleValues = Set()
    for possibleValue in prevItPossibleValues
        for button in keys(allButtons)
            if button == "append"
                for valueToAppend in allButtons[button]
                    newValue = myAppend(possibleValue, valueToAppend)
                    addToSets(newValue, newItPossibleValues, allPossibleValues)
                end
            elseif button == "multiply"
                for valueToMultiply in allButtons[button]
                    newValue = myMultiply(possibleValue, valueToMultiply)
                    addToSets(newValue, newItPossibleValues, allPossibleValues)
                end
            elseif button == "divide"
                for valueToDivide in allButtons[button]
                    newValue = myDivide(possibleValue, valueToDivide)
                    addToSets(newValue, newItPossibleValues, allPossibleValues)
                end
            elseif button == "oct"
                newValue = decToOct(possibleValue)
                addToSets(newValue, newItPossibleValues, allPossibleValues)
            elseif button == "bksp"
                newValue = bksp(possibleValue)
                addToSets(newValue, newItPossibleValues, allPossibleValues)
            elseif button == "replace"
                for (valueToReplace, valueToReplaceBy) in allButtons[button]
                    newValue = myReplace(possibleValue, valueToReplace, valueToReplaceBy)
                    addToSets(newValue, newItPossibleValues, allPossibleValues)
                end
            else
                println("something went wrong, some extra secret button exists")
            end
        end
    end
    return newItPossibleValues
end

function addToSets(newValue :: Int, set1 :: Set, set2 :: Set)
    if newValue <= 9999
        push!(set1, newValue)
        push!(set2, newValue)
    end
end


function part2(fileName :: String)
    parse_input(fileName)
end