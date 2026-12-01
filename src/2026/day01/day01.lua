local M = {}
local u = require("src.util")
--- @description
--- @param input string: each containers id number.
--- @return nil
function M.part1(input)
	local counts = {}
	for _, line in ipairs(u.read_lines(input)) do
		local id = tonumber(line)
		if id == nil then
			error("should have parsed number")
		end
		counts[id] = (counts[id] or 0) + 1
	end
	local freq = {}
	for id, count in pairs(counts) do
		freq[#freq + 1] = {
			id = id,
			count = count,
		}
	end
	table.sort(freq, function(a, b)
		return a.count > b.count
	end)

	local result = 1
	for i = 1, 3 do
		result = result * freq[i].id
	end
	return result
end
--- @description
--- @param input string: each containers id number.
--- @return nil
function M.part2(input)
	local counts = {}
	for _, line in ipairs(u.read_lines(input)) do
		local id = tonumber(line)
		if id == nil then
			error("should have parsed number")
		end
		counts[id] = (counts[id] or 0) + 1
	end
	local freq = {}
	for id, count in pairs(counts) do
		freq[#freq + 1] = {
			id = id,
			count = count,
		}
	end
	table.sort(freq, function(a, b)
		return a.count < b.count
	end)
	local result = 1
	for i = 1, 3 do
		result = result * freq[i].id
	end
	return result
end

return M
