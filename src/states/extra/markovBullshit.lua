local markovBullshit = State("markovBullshit")

local dataPath = love.filesystem.getSaveDirectory() .. "/AKJV.txt"
local chainPath = love.filesystem.getSaveDirectory() .. "/cached_chain"

function markovBullshit:enter()
	self.limit = 150
    local chain
	local file = io.open(chainPath, "rb")
	if file == nil then
		chain = self:generate()
	else
		chain = markov.Chain:deserialize(file)
	end
	print(table.concat(chain:generate(), " "))

end

function markovBullshit:generate()
	local chain = markov.Chain:new(1)
	local file = assert(io.open(dataPath))
	local words = {}
	local fullwordslist = {}
	while true do
		local line = file:read("*l")
		if line == nil then
			break
		end
		for word in string.gmatch(line, "[^%s]+") do
            --print(word)
			table.insert(words, word)
			table.insert(fullwordslist, word)
			if #fullwordslist >= self.limit then break end
		end
		if line == "" then
			chain:add(words)
			words = {}
		end
	end
	chain:serialize(assert(io.open(chainPath, "wb")))
	return chain
end

function markovBullshit:update()
	if Input:pressed("menuClickLeft") then
		self:enter()
	end
end

function markovBullshit:draw()
end

return markovBullshit