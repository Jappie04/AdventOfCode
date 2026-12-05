function myAppend(currentValue :: Int, valueToAppend :: Int)
    if currentValue == 0
        newValue = valueToAppend
    else
        newValue = parse(Int, "$currentValue" * "$valueToAppend")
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
    currentValueAsArray = split("$currentValue", "")
    for index in eachindex(currentValueAsArray)
        if currentValueAsArray[index] == "$valueToReplace"
            currentValueAsArray[index] = "$valueToReplaceBy"
        end
    end
    return parse(Int, join(currentValueAsArray))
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