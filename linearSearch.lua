-- Function to generate a random array
function generateArray(size, min, max)
    --[[This line is used to initialize the random number 
    generator in Lua to ensure that each run of 
    the program produces different random numbers.]]
    math.randomseed(os.time()) -- Seed random generator
    local arr = {}
    for i = 1, size do
        table.insert(arr, math.random(min, max))
    end
    return arr
end

-- Function to print the array
function printArray(arr)
    --[[This is a Lua for loop that iterates through an array
    (arr) using ipairs(). It retrieves both the index (i)
    and the value (v) of each element in the array.]]
    for i, v in ipairs(arr) do
        io.write(v .. " ")
    end
    print("\n") -- New line after printing
end

-- Function for Linear Search
function linearSearch(arr, target)
    for i, v in ipairs(arr) do
        if v == target then
            return i -- Return index (1-based)
        end
    end
    return -1 -- Return -1 if not found
end

-- Generate a random array of 10 elements (range: 1 to 100)
local size = 10
local numbers = generateArray(size, 1, 100)

-- Print the generated array
print("Generated Array:")
printArray(numbers)

-- Ask user for a number to find
io.write("Enter a number to search: ")
local target = tonumber(io.read())

-- Perform Linear Search
local index = linearSearch(numbers, target)

-- Output result
if index ~= -1 then
    print("Number found at index: " .. index)
else
    print("Number not found in array.")
end
