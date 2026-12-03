function testing(pathToInput :: String, test_files :: Vector{Tuple{String, Int}}, func :: Function)
    for (fileName, expected_answer) in test_files
        println("testing $(fileName)")
        given_answer = func(pathToInput * fileName)
        if given_answer == expected_answer
            nothing
        else
            println("Produced answer is $(given_answer), while the answer should have been $(expected_answer)")
        end
    end
end