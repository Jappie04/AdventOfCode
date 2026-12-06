include("buttonFunctions.jl")
include("parse_input.jl")

function part2(fileName :: String)
    allButtons = parse_input(fileName)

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
