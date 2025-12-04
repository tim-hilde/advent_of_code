local position = 50

local local_path = os.getenv("PWD")
local input_path = local_path .. "/2025/01/" .. "input.txt"

local input_text = io.open(input_path, "r")

local n_zero = 0

for line in input_text:lines() do
	local motion = string.sub(line, 1, 1)
	local n_rotations = tonumber(string.sub(line, 2))

	if motion == "R" then
		position = position + n_rotations
	else
		position = position - n_rotations
	end

	position = position % 100

	if position == 0 then
		n_zero = n_zero + 1
	end
end

input_text:close()

print(n_zero)
