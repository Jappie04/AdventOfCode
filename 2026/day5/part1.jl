function myAppend(currentValue :: Int, valueToAppend :: Int)
    if currentValue == 0
        newValue = valueToAppend
    else
        newValue = currentValue * 10 + valueToAppend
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
    return parse(Int, join(octReprAsArr))
end