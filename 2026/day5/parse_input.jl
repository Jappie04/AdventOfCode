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
    return allButtons
end