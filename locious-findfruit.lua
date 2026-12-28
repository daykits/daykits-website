if table.pack((function()
	local tbl = {
		pcall = pcall,
		type = type,
		typeof = typeof,
		rawequal = rawequal,
		tostring = tostring,
		tonumber = tonumber,
		math_sqrt = math.sqrt,
		math_abs = math.abs,
		math_floor = math.floor,
		string_byte = string.byte,
		string_char = string.char,
		string_format = string.format,
		table_concat = table.concat,
		bit32_bxor = bit32 and bit32.bxor,
	}

	local wait_

	if task then
		wait_ = task.wait or wait
	else
		wait_ = wait
	end

	tbl.task_wait = wait_
	tbl.os_clock = os.clock

	local function fn(key)
		local n = 2166136261

		for i = 1, #key do
			n = bit32.bxor(n, string.byte(key, i)) * 16777619 % 4294967296
		end

		return n
	end

	local function fn2(arg, arg2)
		local flag = tbl.type(arg) == "number"
		if flag then
			return tbl.math_abs(arg - arg2) < 0.001
		end
		return flag
	end

	local function fn3(arg, arg2, arg3, arg4)
		local v = fn2(arg.X, arg2)

		if v then
			v = fn2(arg.Y, arg3)
			if v then
				return (fn2(arg.Z, arg4))
			end
		end

		return v
	end

	local function fn4()
		local v, v2 = tbl.pcall(function()
			if tbl.typeof(game) ~= "Instance" then
				return false
			end

			if tbl.typeof(workspace) ~= "Instance" then
				return false
			end
			local Players = game:GetService("Players")
			if Players ~= game:GetService("Players") then
				return false
			end

			if Players ~= game:GetService("RunService") then
				if game:IsA("DataModel") ~= true then
					return false
				end

				if game:IsA("BasePart") ~= false then
					return false
				end

				if game:FindFirstChild("__LuciousShield_missing__") ~= nil then
					return false
				end

				if fn2((Vector3.new(3, 4, 0)).Magnitude, 5) then
					if fn3((Vector3.new(1, 0, 0)):Cross(Vector3.new(0, 1, 0)), 0, 0, 1) then
						if fn2((Vector3.new(1, 2, 3)):Dot(Vector3.one), 6) then
							if tbl.rawequal(Vector3.new(1, 2, 3), Vector3.new(1, 2, 3)) then
								if fn2((Vector2.new(3, 4)).Magnitude, 5) then
									if fn3(CFrame.new(10, 20, 30):PointToObjectSpace(Vector3.new(11, 22, 33)), 1, 2, 3) then
										if tbl.typeof(CFrame.new() * CFrame.new(1, 2, 3)) ~= "CFrame" then
											return false
										end

										if tbl.typeof(Ray.new(Vector3.new(), Vector3.new(0, 0, 1))) ~= "Ray" then
											return false
										end

										if tbl.string_char(72, 73) ~= "HI" then
											return false
										end

										if tbl.string_byte("A") ~= 65 then
											return false
										end

										if fn2(tbl.math_sqrt(144), 12) then
											if tbl.string_format("%d-%s", 7, "x") ~= "7-x" then
												return false
											end
											local v = buffer.create(2)
											buffer.writeu8(v, 0, 65)
											buffer.writeu8(v, 1, 66)
											buffer.tostring(v)
											buffer.readu8(v, 1)
											if fn("LuciousShield") ~= fn("LuciousShield") then
												return false
											end
											return true
										end

										return false
									end

									return false
								end

								return false
							end

							return false
						end

						return false
					end

					return false
				end

				return false
			end

			return false
		end)

		if v then
			return v2 == true
		end
		return v
	end

	local function fn5()
		local v, v2 = tbl.pcall(function()
			if tbl.type(game.PlaceId) ~= "number" then
				return false
			end

			if not (game.PlaceId <= 0) then
				local ReplicatedStorage = game:GetService("ReplicatedStorage")
				local modules = ReplicatedStorage:FindFirstChild("Modules")
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")

				if modules then
					if remotes then
						if remotes:FindFirstChild("CommF_") then
							return true
						end
						return false
					end

					return false
				end

				return false
			end

			return false
		end)

		if v then
			return v2 == true
		end
		return v
	end

	local function fn6(key)
		tbl.pcall(function()
			local localPlayer = game:GetService("Players").LocalPlayer

			if localPlayer then
				localPlayer:Kick("Lucious: " .. tbl.tostring(key))
			end
		end)
	end

	if fn4() then
		if not game:IsLoaded() then
			game.Loaded:Wait()
		end

		local v = fn5()

		if not v then
			local v2 = tbl.os_clock()

			while true do
				if v then
					task.spawn(function()
						tbl.task_wait(5)

						if not fn4() then
							tbl.task_wait(1)

							if not fn4() then
								fn6("Runtime Tampered")
							end
						end
					end)

					return 154787161, true
				end

				if not (tbl.os_clock() - v2 < 90) then
					break
				end
				tbl.task_wait(0.5)
				v = fn5()
			end

			fn6("Game Tree Not Found")
			return 154787161, false
		end

		task.spawn(function()
			tbl.task_wait(5)

			if not fn4() then
				tbl.task_wait(1)

				if not fn4() then
					fn6("Runtime Tampered")
				end
			end
		end)

		return 154787161, true
	end

	fn6("Environment Integrity Check Failed")
	return 154787161, false
end)())[2] then
	local n = 309226209

	local function fn()
		local genv

		if getgenv then
			genv = getgenv() or _G
		else
			genv = _G
		end

		if type(genv.LH_Pool) ~= "table" or genv.LH_Pool.ver ~= 1 then
			local HttpService = game:GetService("HttpService")
			local Players = game:GetService("Players")

			local lhPool = {
				ver = 1,
				base = 1,
				key = 1,
				mute = 0,
				at = -1e9,
				used = {},
				code = 0,
				BASES = { "http://163.61.183.164:8080", "https://api.lucioushub.click" },
				KEYS = { "tuan2k11", "c37002866f2f98ebc388f0031215a349a9faebb561c26578" },
			}

			genv.LH_Pool = lhPool

			lhPool.BF = {
				[2753915549] = 1,
				[85211729168715] = 1,
				[4442272183] = 2,
				[4442272629] = 2,
				[79091703265657] = 2,
				[7449423635] = 3,
				[100117331123089] = 3,
			}

			local function fn2()
				local v = ipairs
				local tbl = {}
				local flag = request or false
				local flag2 = http_request or false
				local request_

				if syn then
					request_ = syn.request or false
				else
					request_ = false
				end

				local request_2

				if http then
					request_2 = http.request or false
				else
					request_2 = false
				end

				local request_3

				if fluxus then
					request_3 = fluxus.request or false
				else
					request_3 = false
				end

				tbl[1] = flag
				tbl[2] = flag2
				tbl[3] = request_
				tbl[4] = request_2
				tbl[5] = request_3

				for _, value in v(tbl) do
					if value then
						return value
					end
				end
			end

			lhPool.raw = function(...)
				error("devirt: could not lift closure: internal error")
			end

			lhPool.all = function()
				if lhPool.data and os.clock() - lhPool.at < 10 then
					return lhPool.data
				end
				local get, data2 = lhPool.raw("GET", "/all?k=_")

				if get ~= 200 then
					local data = lhPool.data
					if data then
						return data
					end
					return {}
				end

				if data2 then
					local now = os.clock()
					lhPool.data = data2
					lhPool.at = now
					return data2
				end

				local data = lhPool.data
				if data then
					return data
				end
				return {}
			end

			local function good(arg)
				local flag = type(arg) == "string"

				if flag then
					flag = #arg >= 30

					if flag then
						flag = #arg <= 40
						if flag then
							return arg:match("^[%x%-]+$") ~= nil
						end
					end
				end

				return flag
			end

			lhPool.good = good

			lhPool.list = function(arg)
				local tbl = arg or {}

				local ok, result = pcall(function()
					local tbl2 = {}
					local now = os.clock()
					local str = tostring(tbl.place or game.PlaceId)
					local str2 = tostring(tbl.bucket or "pool"):lower()

					for k, value in pairs(lhPool.all()) do
						if type(value) == "table" and tostring(k):lower() == str2 then
							for _, item in ipairs(value) do
								local str3

								if type(item) == "table" then
									str3 = tostring(item.job_id or item.job or "") or ""
								else
									str3 = ""
								end

								local match, v = tostring(item.players or ""):match("^(%d+)%s*/%s*(%d+)$")
								local n2 = tonumber(match) or tonumber(item.players) or 0
								local n3 = tonumber(v) or tonumber(item.max) or 12
								if not good(str3) then
									continue
								end

								if str3 == game.JobId then
									continue
								end

								if tostring(item.place or str) ~= str then
									continue
								end

								if not (n2 < n3) then
									continue
								end

								if not (n2 >= (tbl.lo or 0)) then
									continue
								end

								if not (n2 <= (tbl.hi or 99)) then
									continue
								end

								if tbl.seen and tbl.seen[str3] then
									continue
								end

								if not (now - (lhPool.used[str3] or -1e9) > 600) then
									continue
								end
								local fresh = tbl.fresh
								local flag = not fresh

								if fresh then
									if not ((tonumber(item.ends_in) or 0) >= tbl.fresh) then
										continue
									end
								elseif not flag then
									continue
								end

								tbl2[#tbl2 + 1] = { id = str3, playing = n2, maxPlayers = n3, cur = n2, max = n3 }
							end
						end
					end

					for i = #tbl2, 2, -1 do
						local n2 = math.random(1, i)
						tbl2[i], tbl2[n2] = tbl2[n2], tbl2[i]
					end

					local n2 = #tbl2
					local max = tbl.max or 8

					for i = n2, max + 1, -1 do
						tbl2[i] = nil
					end

					return tbl2
				end)

				if ok and result then
					return result
				end
				return {}
			end

			lhPool.ids = function(arg)
				local tbl = {}

				for i, item in ipairs(lhPool.list(arg)) do
					tbl[i] = item.id
					lhPool.used[item.id] = os.clock()
				end

				return tbl
			end

			task.spawn(function()
				task.wait(10 + math.random(0, 20))

				while genv.LH_Pool == lhPool do
					local players = #Players:GetPlayers()
					local maxPlayers

					if Players.MaxPlayers > 0 then
						maxPlayers = Players.MaxPlayers or 12
					else
						maxPlayers = 12
					end

					if not genv.LH_POOL_OFF and lhPool.BF[game.PlaceId] and good(tostring(game.JobId)) and players < maxPlayers then
						pcall(lhPool.raw, "POST", "/report", {
							key = "pool",
							job = tostring(game.JobId),
							place = tostring(game.PlaceId),
							players = players,
							max = maxPlayers,
						})
					end

					task.wait(90)
				end
			end)

			n = 309226208
			return
		end

		n = 309226208
	end

	fn()
	local n2 = 380674798

	local function fn2()
		local genv

		if getgenv then
			genv = getgenv() or _G
		else
			genv = _G
		end

		if type(genv.LH_S4) ~= "table" or genv.LH_S4.ver ~= 1 then
			local HttpService = game:GetService("HttpService")
			local Players = game:GetService("Players")
			local lhS4 = { ver = 1, PER = 14400, WIN = 900, AFTER = 90, KEY = "near4hours", exAt = -1e9, ex = {} }
			genv.LH_S4 = lhS4

			lhS4.itemSea = ({
				[4442272183] = true,
				[4442272629] = true,
				[79091703265657] = true,
				[7449423635] = true,
				[100117331123089] = true,
			})[game.PlaceId] == true

			local function fn3()
				local ok, result = pcall(function()
					return workspace:GetServerTimeNow()
				end)

				if ok and type(result) == "number" and result > 1e9 and result then
					return result
				end
				return (os.time())
			end

			lhS4.age = function()
				if not lhS4.born or os.clock() - lhS4.bornAt > 60 then
					local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
					worldOrigin = worldOrigin and worldOrigin:FindFirstChild("Locations")
					local v = ipairs
					local children

					if worldOrigin then
						children = worldOrigin:GetChildren() or {}
					else
						children = {}
					end

					local count = 0
					local v2

					for _, child in v(children) do
						local attribute = child:GetAttribute("TimeIn")

						if type(attribute) == "number" and attribute > 1e9 then
							count += 1

							if v2 then
								if attribute < v2 then
									v2 = attribute
								end
							else
								v2 = attribute
							end
						end
					end

					if v2 and count >= 3 and v2 <= fn3() + 5 then
						local v3 = lhS4
						local v4 = lhS4
						local born = math.min(v2, lhS4.born or v2)
						local now = os.clock()
						v3.born = born
						v4.bornAt = now
					end
				end

				if lhS4.born then
					local n3 = math.max(0, fn3() - lhS4.born)
					if n3 then
						return n3
					end
				end

				return nil
			end

			lhS4.left = function()
				local v = lhS4.age()

				if v then
					local n3 = lhS4.PER - v % lhS4.PER
					if n3 then
						return n3
					end
				end

				return nil
			end

			lhS4.hold = function()
				if lhS4.itemSea then
					local v = lhS4.age()

					if v then
						local n3 = v % lhS4.PER

						if not (lhS4.PER - n3 <= lhS4.WIN) then
							if not (lhS4.PER <= v) or not (n3 < lhS4.AFTER) then
								return nil
							end
							return lhS4.AFTER - n3
						end

						return lhS4.PER - n3 + lhS4.AFTER
					end
				end

				return nil
			end

			lhS4.clock = function(arg)
				local n3 = math.max(0, math.floor(arg or 0))

				if n3 >= 3600 then
					local str = ("%dh %02dm"):format(n3 // 3600, n3 % 3600 // 60)
					if str then
						return str
					end
				end

				return (("%dm %02ds"):format(n3 // 60, n3 % 60))
			end

			local function fn4()
				if not (os.clock() - lhS4.exAt < 20) then
					lhS4.exAt = os.clock()
					local v = ipairs
					local tbl = {}
					local flag = request or false
					local flag2 = http_request or false
					local request_

					if syn then
						request_ = syn.request or false
					else
						request_ = false
					end

					local request_2

					if http then
						request_2 = http.request or false
					else
						request_2 = false
					end

					local request_3

					if fluxus then
						request_3 = fluxus.request or false
					else
						request_3 = false
					end

					tbl[1] = flag
					tbl[2] = flag2
					tbl[3] = request_
					tbl[4] = request_2
					tbl[5] = request_3
					local v2

					for _, value in v(tbl) do
						if value then
							v2 = value
							break
						end
						v2 = nil
					end

					if v2 then
						local ok, result = pcall(v2, {
							Url = "https://raw.banana-hub.xyz/api/data/recent?name=Near4Hours&limit=100",
							Method = "GET",
						})

						local v3 = pcall
						local jsonDecode = HttpService.JSONDecode
						local body

						if ok and type(result) == "table" then
							body = result.Body or result.body or ""
						else
							body = ""
						end

						local v4, v5 = v3(jsonDecode, HttpService, body)
						local ex = {}
						local v6 = ipairs
						local data

						if v4 and type(v5) == "table" and type(v5.data) == "table" then
							data = v5.data or {}
						else
							data = {}
						end

						for _, value in v6(data) do
							local jobid = type(value) == "table" and value.jobid

							if type(jobid) == "string" and #jobid == 36 and jobid:match("^[%x%-]+$") and tonumber(value.placeid) == game.PlaceId then
								local num = tonumber(value.Players)

								if not num or num < 12 then
									local ok2, result2 = pcall(DateTime.fromIsoDate, tostring(value.createdAt))
									local n3

									if ok2 and result2 then
										n3 = fn3() - result2.UnixTimestamp or 0
									else
										n3 = 0
									end

									if n3 <= lhS4.WIN then
										ex[#ex + 1] = { id = jobid, old = n3 }
									end
								end
							end
						end

						table.sort(ex, function(a, b)
							return a.old < b.old
						end)

						lhS4.ex = ex
						return ex
					end

					return lhS4.ex
				end

				return lhS4.ex
			end

			lhS4.ids = function(seen, arg)
				if lhS4.itemSea then
					local tbl = {}
					local tbl2 = { [game.JobId] = true }

					local function fn5(id)
						local n3 = #tbl
						local v = arg

						if arg then
							if not (n3 < v) then
								return
							end

							if tbl2[id] or seen and seen[id] then
								return
							end
							tbl2[id] = true
							tbl[#tbl + 1] = id
						elseif n3 < 5 then
							if tbl2[id] or seen and seen[id] then
								return
							end
							tbl2[id] = true
							tbl[#tbl + 1] = id
						end
					end

					pcall(function()
						local v = ipairs
						local list = genv.LH_Pool.list
						local tbl3 = { bucket = lhS4.KEY, seen = seen, max = arg or 5 }

						for _, value in v(list(tbl3)) do
							fn5(value.id)
						end
					end)

					pcall(function()
						for _, item in ipairs(fn4()) do
							fn5(item.id)
						end
					end)

					return tbl
				end

				return {}
			end

			task.spawn(function()
				task.wait(12 + math.random(0, 8))

				while genv.LH_S4 == lhS4 do
					local itemSea = lhS4.itemSea and lhS4.left()
					local players = #Players:GetPlayers()
					local maxPlayers

					if Players.MaxPlayers > 0 then
						maxPlayers = Players.MaxPlayers or 12
					else
						maxPlayers = 12
					end

					if itemSea then
						if itemSea <= lhS4.WIN then
							if not (players < maxPlayers) then
								task.wait(20)
							elseif genv.LH_POOL_OFF then
								task.wait(20)
							elseif genv.LH_Pool then
								if genv.LH_Pool.good(tostring(game.JobId)) then
									pcall(genv.LH_Pool.raw, "POST", "/report", {
										key = lhS4.KEY,
										job = tostring(game.JobId),
										place = tostring(game.PlaceId),
										players = players,
										max = maxPlayers,
									})

									task.wait(60)
								else
									task.wait(20)
								end
							else
								task.wait(20)
							end
						else
							task.wait(20)
						end

						continue
					end

					task.wait(20)
				end
			end)

			n2 = 380674799
			return
		end

		n2 = 380674799
	end

	fn2()

	task.spawn(function()
		local Players = game:GetService("Players")
		local HttpService = game:GetService("HttpService")
		local ReplicatedStorage = game:GetService("ReplicatedStorage")
		local Lighting = game:GetService("Lighting")
		local genv

		if getgenv then
			genv = getgenv() or _G
		else
			genv = _G
		end

		if genv.LH_TEL_OFF then
			return
		end

		local function finder()
			return genv.LuciousHudUnload ~= nil
		end

		local finder2 = { mirage = true, kitsune = true, fullmoon = true, fruit = true }
		local str = tostring(genv.LH_TEL_URL or "http://163.61.183.164:8080"):gsub("/+$", "")
		local str2 = tostring(genv.LH_TEL_KEY or "tuan2k11")

		if not game:IsLoaded() then
			game.Loaded:Wait()
		end

		local localPlayer = Players.LocalPlayer

		while not localPlayer do
			task.wait(0.5)
			localPlayer = Players.LocalPlayer
		end

		local lhTel = genv.LH_TEL
		local v

		if type(lhTel) ~= "table" then
			local lhTel2 = { rep = {}, mute = 0, hb404 = 0 }
			genv.LH_TEL = lhTel2
			v = lhTel2
		else
			v = lhTel
		end

		v.scan = true

		if type(v.alive) ~= "table" then
			v.alive = {}
		end

		v.alive.Finder = finder

		if type(v.whSkip) ~= "table" then
			v.whSkip = {}
		end

		v.whSkip.Finder = finder2

		local function fn3()
			for _, value in pairs(v.alive) do
				local ok, result = pcall(value)
				if ok and result then
					return true
				end
			end

			return false
		end

		local function fn4()
			local v2 = ipairs
			local tbl = {}
			local flag = request or false
			local flag2 = http_request or false
			local request_

			if syn then
				request_ = syn.request or false
			else
				request_ = false
			end

			local request_2

			if http then
				request_2 = http.request or false
			else
				request_2 = false
			end

			local request_3

			if fluxus then
				request_3 = fluxus.request or false
			else
				request_3 = false
			end

			tbl[1] = flag
			tbl[2] = flag2
			tbl[3] = request_
			tbl[4] = request_2
			tbl[5] = request_3

			for _, value in v2(tbl) do
				if value then
					return value
				end
			end
		end

		local function fn5(key, arg)
			if not (os.clock() < v.mute) then
				local post = genv.LH_Pool.raw("POST", key, arg)
				if post ~= 429 then
					return post
				end
				v.mute = os.clock() + 120
				return post
			end

			return nil
		end

		if not v.hbOn then
			v.hbOn = true

			task.spawn(function()
				task.wait(5)

				while not genv.LH_TEL_OFF do
					local tbl = { uid = localPlayer.UserId, place = game.PlaceId }
					local g

					if ({
						[2753915549] = true,
						[4442272183] = true,
						[4442272629] = true,
						[79091703265657] = true,
						[7449423635] = true,
						[100117331123089] = true,
						[85211729168715] = true,
					})[game.PlaceId] then
						g = "bf"
					else
						g = "other"
					end

					tbl.g = g
					local online = fn5("/online", tbl)

					if online ~= 404 then
						if online then
							v.hb404 = 0
						end
					else
						v.hb404 = v.hb404 + 1
					end

					if v.hb404 >= 3 then
						break
					end

					if (online == 401 or online == 403) and not v.hbAuthWarn then
						v.hbAuthWarn = true
						warn(("[Lucious] /online bị từ chối (%d): key/token không hợp lệ, user này không được đếm"):format(online))
					end

					local wait_ = task.wait

					if online then
						wait_(60)
					else
						wait_(5)
					end
				end

				v.hbOn = false
			end)
		end

		if v.scanOn then
			return
		end
		v.scanOn = true

		local function fn6(arg)
			return (tostring(arg):lower():gsub("[^%w]", ""))
		end

		local function fn7(key)
			local job = tostring(game.JobId)
			if #job < 30 then
				return
			end

			if #job > 40 then
				return
			end

			if not job:match("^[%x%-]+$") then
				return
			end

			if os.clock() - (v.rep[key] or -100) < 45 then
				return
			end
			v.rep[key] = os.clock()
			local tbl = { key = key, job = job, place = tostring(game.PlaceId), players = #Players:GetPlayers() }
			local max

			if not (Players.MaxPlayers > 0) then
				max = 12
			else
				max = Players.MaxPlayers

				if not max then
					max = 12
					tbl.max = max
					fn5("/report", tbl)
					return
				end
			end

			tbl.max = max
			fn5("/report", tbl)
		end

		local function fn8(...)
			local tbl = {}
			local tbl2 = { workspace }

			for _, item in ipairs({ ... }) do
				tbl[fn6(item)] = true
			end

			local map = workspace:FindFirstChild("Map")
			local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
			worldOrigin = worldOrigin and worldOrigin:FindFirstChild("Locations")

			if map then
				tbl2[#tbl2 + 1] = map
			end

			if worldOrigin then
				tbl2[#tbl2 + 1] = worldOrigin
			end

			for _, item in ipairs(tbl2) do
				for _, child in ipairs(item:GetChildren()) do
					if tbl[fn6(child.Name)] then
						return child
					end
				end
			end
		end

		local function fn9()
			local ok, result = pcall(function()
				for _, child in ipairs(Lighting:GetChildren()) do
					if child:IsA("Sky") then
						local match = tostring(child.MoonTextureId):match("(%d+)$")

						if match ~= "9709149431" then
							if match ~= "117414907732689" then
								continue
							end
							return true
						end

						return true
					end
				end
			end)

			if ok then
				return result == true
			end
			return ok
		end

		local tbl = { Diablo = true, Deandre = true, Urban = true }

		local function fn10()
			local tbl2 = {}
			local enemies = workspace:FindFirstChild("Enemies")

			if enemies then
				tbl2[#tbl2 + 1] = enemies
			end

			tbl2[#tbl2 + 1] = ReplicatedStorage

			for _, item in ipairs(tbl2) do
				for _, child in ipairs(item:GetChildren()) do
					if child:IsA("Model") and tbl[child.Name] then
						local humanoid = child:FindFirstChildOfClass("Humanoid")
						local humanoidRootPart = child:FindFirstChild("HumanoidRootPart")
						if humanoid and humanoidRootPart and humanoid.Health > 0 then
							return child
						end
					end
				end
			end
		end

		local function fn11()
			local tbl2 = {}
			local v2 = ipairs
			local tbl3 = {}
			local enemies = workspace:FindFirstChild("Enemies") or ReplicatedStorage
			local v3 = workspace
			tbl3[1] = enemies
			tbl3[2] = v3
			tbl3[3] = ReplicatedStorage

			for _, value in v2(tbl3) do
				for _, child in ipairs(value:GetChildren()) do
					if child:IsA("Model") then
						local v4 = fn6(child.Name)

						if not tbl2[v4] then
							local humanoid = child:FindFirstChildOfClass("Humanoid")

							if humanoid and humanoid.Health > 0 and not Players:GetPlayerFromCharacter(child) then
								tbl2[v4] = child
							end
						end
					end
				end
			end

			return tbl2
		end

		local function fn12(list, callback)
			for k in pairs(list) do
				if callback(k) then
					return true
				end
			end

			return false
		end

		local function fn13(arg)
			local flag = arg == "cursedcaptain"

			if not flag then
				flag = arg:find("cursed", 1, true) ~= nil
				if flag then
					return arg:find("captain", 1, true) ~= nil
				end
			end

			return flag
		end

		local function fn14(arg)
			local flag = arg == "tyrantoftheskies"

			if not flag then
				flag = arg:find("tyrant", 1, true) ~= nil

				if flag then
					flag = arg:find("skies", 1, true) ~= nil
					if not flag then
						return arg:find("sky", 1, true) ~= nil
					end
				end
			end

			return flag
		end

		local tbl2 = {
			[2753915549] = 1,
			[4442272183] = 2,
			[4442272629] = 2,
			[79091703265657] = 2,
			[7449423635] = 3,
			[100117331123089] = 3,
			[85211729168715] = 3,
		}

		local function fn15()
			local num = tbl2[game.PlaceId]

			if not num then
				pcall(function()
					num = tonumber(tostring(workspace:GetAttribute("MAP") or ""):match("Sea(%d)"))
				end)

				return num
			end

			return num
		end

		local function fn16()
			local tbl3 = {}
			local enemies = workspace:FindFirstChild("Enemies")

			if enemies then
				tbl3[#tbl3 + 1] = enemies
			end

			tbl3[#tbl3 + 1] = ReplicatedStorage
			return tbl3
		end

		local function fn17()
			for _, item in ipairs(fn16()) do
				for _, child in ipairs(item:GetChildren()) do
					if child.Name ~= "Core" then
						continue
					end
					local humanoid = child:FindFirstChildOfClass("Humanoid")
					if humanoid and humanoid.Health > 0 then
						return child
					end
				end
			end
		end

		local vector = Vector3.new(-5543.53, 313.8, -2964.26)

		local function fn18()
			if fn15() ~= 3 then
				return false
			end
			local count = 0

			for _, item in ipairs(fn16()) do
				for _, child in ipairs(item:GetChildren()) do
					local humanoid = child:FindFirstChildOfClass("Humanoid")
					local humanoidRootPart = child:FindFirstChild("HumanoidRootPart")

					if humanoid and humanoidRootPart and humanoid.Health > 0 and (humanoidRootPart.Position - vector).Magnitude < 1000 and not child.Name:find("Lantern") and not child.Name:find("Boss") and child.Name ~= "Oni2" and child.Name ~= "rip_indra True Form" and not child.Name:find("Friend") and not child.Name:find("Wraith") then
						count += 1
					end
				end
			end

			return count >= 3
		end

		local function fn19()
			for _, child in ipairs(workspace:GetChildren()) do
				if (child:IsA("Tool") or child:IsA("Model")) and child.Name:find("Fruit") and child:FindFirstChild("Handle") and not child:FindFirstChildOfClass("Humanoid") then
					return true
				end
			end

			return false
		end

		local tbl3 = {}

		local function fn20()
			return fn9()
		end

		local function fn21()
			return fn8("Prehistoric Island")
		end

		local function fn22()
			return fn10()
		end

		local function fn23(arg)
			return arg[fn6("Soul Reaper")]
		end

		local function fn24(arg)
			return fn12(arg, fn14)
		end

		local function fn25(arg)
			return arg[fn6("Saber Expert")]
		end

		local function fn26(arg)
			return arg[fn6("Order")]
		end

		local function fn27(arg)
			local v2 = arg[fn6("rip_indra")]
			if v2 then
				return v2
			end
			return arg[fn6("rip_indra True Form")]
		end

		local tbl4 = { "ripindra", fn27 }

		local function fn28(arg)
			return arg[fn6("Dough King")]
		end

		local deepCopy = tbl3

		deepCopy[1] = {
			"mirage",
			function()
				return fn8("Mirage Island", "Mystic Island")
			end,
		}

		deepCopy[2] = { "fullmoon", fn20 }

		deepCopy[3] = {
			"kitsune",
			function()
				return fn8("Kitsune Island")
			end,
		}

		deepCopy[4] = { "prehistoric", fn21 }

		deepCopy[5] = {
			"frozen",
			function()
				return fn8("Frozen Dimension")
			end,
		}

		deepCopy[6] = { "elite", fn22 }

		deepCopy[7] = {
			"darkbeard",
			function(arg)
				return arg[fn6("Darkbeard")]
			end,
		}

		deepCopy[8] = { "soulreaper", fn23 }

		deepCopy[9] = {
			"cursed",
			function(arg)
				return fn12(arg, fn13)
			end,
		}

		deepCopy[10] = { "tyrant", fn24 }

		deepCopy[11] = {
			"greybeard",
			function(arg)
				return arg[fn6("Greybeard")]
			end,
		}

		deepCopy[12] = { "saber", fn25 }

		deepCopy[13] = {
			"tidekeeper",
			function(arg)
				return arg[fn6("Tide Keeper")]
			end,
		}

		deepCopy[14] = { "order", fn26 }
		deepCopy[15] = tbl4
		deepCopy[16] = { "doughking", fn28 }

		local tbl5 = {
			{
				"factory",
				function()
					local flag = fn15() == 2
					if flag then
						return (fn17())
					end
					return flag
				end,
			},
			{
				"fruit",
				function()
					return fn19()
				end,
			},
			{
				"pirateraid",
				function()
					return fn18()
				end,
			},
		}

		local tbl6 = {
			nearmoon = "http://163.61.183.164:8091/wh/nearmoon/m21SQVQxPysbUhKzu11wfrEl",
			haki = "http://163.61.183.164:8091/wh/haki/m21SQVQxPysbUhKzu11wfrEl",
			boss = "http://163.61.183.164:8091/wh/boss/m21SQVQxPysbUhKzu11wfrEl",
			mirage = "http://163.61.183.164:8091/wh/mirage/m21SQVQxPysbUhKzu11wfrEl",
			fullmoon = "http://163.61.183.164:8091/wh/fullmoon/m21SQVQxPysbUhKzu11wfrEl",
			sword = "http://163.61.183.164:8091/wh/sword/m21SQVQxPysbUhKzu11wfrEl",
			kitsune = "http://163.61.183.164:8091/wh/kitsune/m21SQVQxPysbUhKzu11wfrEl",
			fruit = "http://163.61.183.164:8091/wh/fruit/m21SQVQxPysbUhKzu11wfrEl",
		}

		local function fn29(id)
			local lhWebhooks = genv.LH_WEBHOOKS
			if type(lhWebhooks) == "table" and type(lhWebhooks[id]) == "string" then
				return lhWebhooks[id]
			end
			return tbl6[id]
		end

		local function fn30(id)
			for k, value in pairs(v.whSkip) do
				local v2 = v.alive[k]
				if type(value) ~= "table" then
					continue
				end

				if value[id] and v2 then
					local ok, result = pcall(v2)
					if ok and result then
						return true
					end
				end
			end

			return false
		end

		local function fn31(arg)
			local str3 = tostring(arg):gsub("%-", ""):lower()
			local str4

			if #str3 ~= 32 then
				str4 = tostring(arg)
			elseif str3:match("^%x+$") then
				local tbl7 = {}

				for i = 1, 32, 2 do
					tbl7[#tbl7 + 1] = string.char(tonumber(str3:sub(i, i + 1), 16))
				end

				str4 = table.concat(tbl7)
			else
				str4 = tostring(arg)
			end

			local n3 = #str4
			local n4 = 48

			if n3 + 2 > 48 then
				n4 = math.ceil((n3 + 2) / 3) * 3
			end

			local tbl7 = { 76, n3 }
			local n5 = 0

			for i = 1, n3 do
				local v2 = str4:byte(i)
				tbl7[2 + i] = bit32.bxor(v2, ("NIGHTHUB"):byte((i - 1) % 8 + 1))
				n5 = (n5 + v2) % 256
			end

			for i = n3 + 3, n4 do
				tbl7[i] = bit32.bxor((n5 + i * 31) % 256, ("NIGHTHUB"):byte((i - 1) % 8 + 1))
			end

			local tbl8 = {}
			local n6 = 0
			local n7 = 0

			for i = 1, n4 do
				local v2 = bit32.bor(bit32.lshift(n6, 8), tbl7[i])
				n7 += 8

				if n7 >= 6 then
					repeat
						n7 -= 6
						local v3 = bit32.band(bit32.rshift(v2, n7), 63)
						tbl8[#tbl8 + 1] = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"):sub(v3 + 1, v3 + 1)
					until not (n7 >= 6)
				end

				n6 = bit32.band(v2, bit32.lshift(1, n7) - 1)
			end

			if n7 > 0 then
				local v2 = bit32.band(bit32.lshift(n6, 6 - n7), 63)
				tbl8[#tbl8 + 1] = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"):sub(v2 + 1, v2 + 1)
			end

			return "LUCIOUSHUB|" .. table.concat(tbl8)
		end

		local function fn32(...)
			local tbl7 = { ... }

			local v2 = table.pack(pcall(function()
				return ReplicatedStorage.Remotes.CommF_:InvokeServer(table.unpack(tbl7))
			end))

			if v2[1] then
				return { table.unpack(v2, 2, v2.n) }
			end
		end

		deepCopy = function(value, arg, arg2)
			arg = arg or {}
			arg2 = arg2 or 0

			if type(value) ~= "string" or value == "" then
				if type(value) ~= "table" or not (arg2 < 4) then
					return arg
				end

				for _, value2 in pairs(value) do
					deepCopy(value2, arg, arg2 + 1)
				end

				return arg
			end

			arg[#arg + 1] = value
			return arg
		end

		local function fn33()
			local fantasySky = Lighting:FindFirstChild("FantasySky")

			if fantasySky then
				if tostring(fantasySky.MoonTextureId):match("(%d+)$") == "9709149052" then
					return 4
				end
			else
				fantasySky = Lighting:FindFirstChild("Sky")

				if fantasySky then
					if tostring(fantasySky.MoonTextureId):match("(%d+)$") == "9709149052" then
						return 4
					end
				else
					fantasySky = Lighting:FindFirstChildOfClass("Sky")
					if fantasySky and tostring(fantasySky.MoonTextureId):match("(%d+)$") == "9709149052" then
						return 4
					end
				end
			end

			for _, item in ipairs({ Lighting, workspace, ReplicatedStorage }) do
				for _, item2 in ipairs({
					"Moon",
					"MoonPhase",
					"Nychthemeron",
					"MoonCycle",
					"NightCycle",
					"DayCycle",
					"Phase",
					"LunarPhase",
				}) do
					local ok, result = pcall(item.GetAttribute, item, item2)

					if ok then
						local num = tonumber(result)

						if num and num >= 1 and num <= 8 then
							local n3 = math.floor(num)
							if n3 ~= 3 and n3 ~= 4 then
								return nil
							end
							return n3
						end
					end
				end
			end
		end

		local function fn34()
			local tbl7 = {}
			local tbl8 = {}

			for _, child in ipairs(workspace:GetChildren()) do
				if (child:IsA("Tool") or child:IsA("Model")) and child.Name:find("Fruit") and child:FindFirstChild("Handle") and not child:FindFirstChildOfClass("Humanoid") then
					local str3 = tostring(child:GetAttribute("FruitName") or child.Name)

					if not tbl8[str3] then
						tbl8[str3] = true
						tbl7[#tbl7 + 1] = str3
					end
				end
			end

			table.sort(tbl7)
			return table.concat(tbl7, ", ")
		end

		local tbl7 = { "Winter Sky", "Pure Red", "Snow White" }

		local tbl8 = {
			["Rip Indra"] = "ripindra",
			["Dough King"] = "doughking",
			Darkbeard = "darkbeard",
			["Cursed Captain"] = "cursed",
		}

		local function check()
			if fn8("Kitsune Island") then
				return "Kitsune", "", "kitsune"
			end
		end

		local tbl9 = {
			id = "kitsune",
			dk = "kit",
			tbl = "LH_KitsuneSentAt",
			cd = 3600,
			sea = 3,
			thumb = "https://files.catbox.moe/d5zwdj.gif?v=2",
			footer = "Kitsune Island Scanner",
			check = check,
		}

		local tbl10 = {
			{
				id = "mirage",
				dk = "mir",
				tbl = "LH_MirageSentAt",
				cd = 3600,
				sea = 3,
				thumb = "https://files.catbox.moe/ueb3ux.gif?v=2",
				footer = "Mirage Island Scanner",
				check = function()
					if fn8("Mirage Island", "Mystic Island") then
						return "Mirage", "", "mirage"
					end
				end,
			},
			tbl9,
			{
				id = "fullmoon",
				dk = "fm",
				tbl = "LH_FullMoonSentAt",
				cd = 3600,
				sea = 3,
				thumb = "https://i.ibb.co/5Jr0PK7/e8acbdd7045beb9fb4d74d7e9a273afb.gif",
				footer = "Full Moon Scanner",
				check = function()
					if fn9() then
						return "Full Moon", "", "fullmoon"
					end
				end,
			},
			{
				id = "nearmoon",
				dk = "nm",
				tbl = "LH_NearMoonSentAt",
				cd = 3600,
				sea = 3,
				thumb = "https://files.catbox.moe/08y95w.gif",
				footer = "Near Moon Scanner",
				check = function()
					local v2 = fn33()

					if v2 then
						local str3

						if v2 ~= 4 then
							str3 = "Near Moon 🌓 (2 nights left)"
						else
							str3 = "Near Moon 🌔 (1 night left)"
						end

						return str3, "_" .. v2, "nearmoon"
					end
				end,
			},
			{
				id = "boss",
				dk = "bos",
				tbl = "LH_BossSentAt",
				cd = 1800,
				thumb = "https://files.catbox.moe/styjtx.gif?v=2",
				footer = "Boss Scanner",
				multi = true,
				check = function(arg)
					local tbl10 = {}
					local v2 = fn15()

					if v2 ~= 3 then
						if v2 == 2 and fn12(arg, fn13) then
							tbl10[#tbl10 + 1] = "Cursed Captain"
						end
					else
						if arg[fn6("rip_indra")] then
							tbl10[#tbl10 + 1] = "Rip Indra"
						elseif arg[fn6("rip_indra True Form")] then
							tbl10[#tbl10 + 1] = "Rip Indra"
						end

						if arg[fn6("Dough King")] then
							tbl10[#tbl10 + 1] = "Dough King"
						end

						if arg[fn6("Darkbeard")] then
							tbl10[#tbl10 + 1] = "Darkbeard"
						end
					end

					local tbl11 = {}

					for _, item in ipairs(tbl10) do
						tbl11[#tbl11 + 1] = { item, "_" .. item, tbl8[item] }
					end

					return tbl11
				end,
			},
			{
				id = "sword",
				dk = "swd",
				tbl = "LH_SwordSentAt",
				cd = 3600,
				every = 60,
				thumb = "https://files.catbox.moe/j3i1og.gif",
				footer = "Sword Dealer Scanner",
				check = function()
					local copy = deepCopy(fn32("LegendarySwordDealer", "1"))
					if not (#copy > 0) then
						return
					end
					return table.concat(copy, ", "), "_global", "sword"
				end,
			},
			{
				id = "haki",
				dk = "hk",
				tbl = "LH_HakiSentAt",
				cd = 3600,
				every = 60,
				thumb = "https://files.catbox.moe/ueb3ux.gif?v=2",
				footer = "Legendary Haki Scanner",
				check = function()
					for _, item in ipairs(deepCopy(fn32("ColorsDealer", "1"))) do
						for _, item2 in ipairs(tbl7) do
							if item:find(item2, 1, true) then
								return item2, "_" .. item2, "haki"
							end
						end
					end
				end,
			},
			{
				id = "fruit",
				dk = "fr",
				tbl = "LH_TelFruitSentAt",
				cd = 1800,
				thumb = "https://files.catbox.moe/ueb3ux.gif?v=2",
				footer = "Fruit Scanner",
				check = function()
					local v2 = fn34()
					if v2 ~= "" then
						return v2, "_" .. v2, nil
					end
				end,
			},
		}

		local function fn35(arg, cd)
			local v2 = fn4()

			if v2 then
				local v3 = pcall
				local tbl11 = { Url = str .. "/claim?id=" .. HttpService:UrlEncode(arg) .. "&ttl=" .. tostring(cd), Method = "GET" }
				local headers = {}
				local v4

				if str2 ~= "" then
					v4 = str2 or nil
				else
					v4 = nil
				end

				headers["x-key"] = v4
				headers["x-token"] = genv.LH_Token
				tbl11.Headers = headers
				local v5, v6 = v3(v2, tbl11)
				local statusCode

				if v5 and type(v6) == "table" then
					statusCode = v6.StatusCode

					if statusCode then
						if statusCode == 200 then
							return true
						end
					else
						statusCode = v6.status_code

						if statusCode then
							if statusCode == 200 then
								return true
							end
						else
							statusCode = 0
						end
					end
				else
					statusCode = 0
				end

				if statusCode ~= 409 then
					return nil
				end
				return false
			end

			return nil
		end

		local tbl11 = {}
		local tbl12 = {}
		local lhThumbCache = _G.LH_ThumbCache

		if type(lhThumbCache) ~= "table" then
			lhThumbCache = {}
			_G.LH_ThumbCache = lhThumbCache
		end

		local function fn36(thumb)
			if type(thumb) ~= "string" then
				return nil
			end

			if thumb:find("^https?://") then
				local v2 = lhThumbCache[thumb]

				if not v2 then
					local ok, result = pcall(game.HttpGet, game, thumb)

					if ok and type(result) == "string" and #result > 0 and #result < 8000000 and not result:find("^%s*<") then
						lhThumbCache[thumb] = result
						v2 = result
					end
				end

				if v2 then
					return v2, (thumb:gsub("%?.*$", ""):match("%.(%a+)$") or "gif"):lower()
				end
				return nil
			end

			return nil
		end

		local function fn37(item, arg, arg2)
			local url = fn29(item.id)
			if genv.LH_WH_OFF then
				return
			end

			if type(url) ~= "string" then
				return
			end

			if url:find("^https?://") then
				local str3 = tostring(game.JobId)
				local str4 = str3 .. arg2
				local tbl13 = _G[item.tbl]

				if type(tbl13) ~= "table" then
					tbl13 = {}
					_G[item.tbl] = tbl13
				end

				local v2 = tbl13[str4]
				if type(v2) == "number" and os.time() - v2 < item.cd then
					return
				end

				if tbl11[str4 .. item.id] then
					return
				end
				tbl11[str4 .. item.id] = true

				task.spawn(function()
					local dk = item.dk
					local v3 = str3
					local str5

					if item.id ~= "sword" then
						str5 = arg2
					else
						str5 = ""
					end

					local flag = fn35(dk .. ":" .. v3 .. str5, item.cd) ~= false

					if not flag then
						tbl13[str4] = os.time()
					end

					local v4 = tbl13[str4]
					local v5 = fn4()

					if flag and v5 and (type(v4) ~= "number" or not (os.time() - v4 < item.cd) or v4 == v2) then
						tbl13[str4] = os.time()
						local v6 = fn31(str3)
						local v7, v8 = fn36(item.thumb)
						local v9 = HttpService
						local jsonEncode = HttpService.JSONEncode
						local tbl14 = { username = "Spyder Bot" }
						local embeds = {}

						local tbl15 = {
							author = { name = "Lucious Hub Webhook", icon_url = "https://i.ibb.co/VcDHS645/dalton-i-dalton.gif" },
							color = 2829617,
						}

						local thumbnail = {}
						local thumb

						if v7 then
							thumb = "attachment://thumb." .. v8 or item.thumb
						else
							thumb = item.thumb
						end

						thumbnail.url = thumb
						tbl15.thumbnail = thumbnail
						local fields = {}

						local tbl16 = {
							name = "Player Count",
							value = "```\n" .. #Players:GetPlayers() .. "/" .. Players.MaxPlayers .. "\n```",
							inline = true,
						}

						local tbl17 = { name = "World", value = "```\nWorld " .. tostring(fn15() or "?") .. "\n```", inline = true }
						local tbl18 = { name = "Time", value = os.date("%Y-%m-%d %H:%M:%S"), inline = false }
						fields[1] = tbl16
						fields[2] = tbl17
						fields[3] = { name = "Name", value = "```\n" .. arg .. "\n```", inline = true }
						fields[4] = { name = "Job Id PC Copy", value = "```\n" .. v6 .. "\n```", inline = false }
						fields[5] = { name = "Job Id Mobile Copy", value = "`" .. v6 .. "`", inline = false }
						fields[6] = tbl18
						tbl15.fields = fields
						tbl15.footer = { text = "Lucious Hub • " .. item.footer }
						embeds[1] = tbl15
						tbl14.embeds = embeds
						local v10 = jsonEncode(v9, tbl14)
						local statusCode, ok, result

						if v7 then
							local str6 = "LHB" .. tostring(math.random(100000, 999999))
							local str7 = "\r\nContent-Disposition: form-data; name=\"files[0]\"; filename=\"thumb.%s\"\r\nContent-Type: image/%s\r\n\r\n"
							local format = ("\r\nContent-Disposition: form-data; name=\"files[0]\"; filename=\"thumb.%s\"\r\nContent-Type: image/%s\r\n\r\n").format
							local str8

							if v8 ~= "jpg" then
								str8 = v8
							else
								str8 = "jpeg"
							end

							local ok2, result2 = pcall(v5, {
								Url = url,
								Method = "POST",
								Headers = { ["Content-Type"] = "multipart/form-data; boundary=" .. str6 },
								Body = "--" .. str6 .. "\r\nContent-Disposition: form-data; name=\"payload_json\"\r\nContent-Type: application/json\r\n\r\n" .. v10 .. "\r\n" .. "--" .. str6 .. format(str7, v8, str8) .. v7 .. "\r\n--" .. str6 .. "--\r\n",
							})

							if ok2 and type(result2) == "table" then
								statusCode = result2.StatusCode or result2.status_code or 0
							else
								statusCode = 0
							end

							if type(statusCode) ~= "number" or not (statusCode >= 200) or not (statusCode < 300) then
								local gsub = v10.gsub
								local str9 = item.thumb:gsub("%%", "%%%%")
								v10 = gsub(v10, "attachment://thumb%.%a+", str9)
								v7 = nil
							end

							if not v7 then
								ok, result = pcall(v5, {
									Url = url,
									Method = "POST",
									Headers = { ["Content-Type"] = "application/json" },
									Body = v10,
								})

								if ok and type(result) == "table" then
									statusCode = result.StatusCode or result.status_code or 0
								else
									statusCode = 0
								end
							end
						else
							ok, result = pcall(v5, {
								Url = url,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = v10,
							})

							if ok and type(result) == "table" then
								statusCode = result.StatusCode or result.status_code or 0
							else
								statusCode = 0
							end
						end

						if type(statusCode) ~= "number" or not (statusCode >= 200) or not (statusCode < 300) then
							tbl13[str4] = os.time() - item.cd + 300

							if not tbl12[item.id] then
								tbl12[item.id] = true
								warn(("[Lucious] webhook %s lỗi (HTTP %s): kiểm tra lại link"):format(item.id, tostring(statusCode)))
							end
						end
					end

					tbl11[str4 .. item.id] = nil
				end)
			end
		end

		local tbl13 = {}

		local function fn38(result2)
			local v2 = fn15()

			for _, item in ipairs(tbl10) do
				local sea = item.sea
				local flag = not sea

				if sea then
					flag = item.sea == v2
				end

				if not flag then
					continue
				end
				local every = item.every
				flag = not every

				if every then
					if not (os.clock() - (tbl13[item.id] or -1e9) >= item.every) then
						continue
					end
				elseif not flag then
					continue
				end

				if item.every then
					tbl13[item.id] = os.clock()
				end

				local ok, result, result3, result4 = pcall(item.check, result2)

				if ok and result then
					local tbl14

					if item.multi then
						tbl14 = result
					else
						tbl14 = { { result, result3, result4 } }
					end

					for _, item2 in ipairs(tbl14) do
						if item2[3] then
							fn7(item2[3])
						end

						if not fn30(item.id) then
							fn37(item, item2[1], item2[2])
						end
					end
				end
			end
		end

		local function fn39(list, result2)
			for _, item in ipairs(list) do
				local ok, result = pcall(item[2], result2)

				if ok and result then
					fn7(item[1])
				end
			end
		end

		task.spawn(function()
			task.wait(20)

			while not genv.LH_TEL_OFF do
				task.wait(15)

				if fn3() then
					local ok, result = pcall(fn11)

					if not ok then
						result = {}
					end

					if v.scan then
						fn39(tbl3, result)
					end

					fn39(tbl5, result)
					fn38(result)
				end
			end

			v.scanOn = false
		end)
	end)

	local genv

	if getgenv then
		genv = getgenv() or _G
	else
		genv = _G
	end

	local finderToken = {}
	genv.FinderToken = finderToken

	if not game:IsLoaded() then
		game.Loaded:Wait()
	end

	local Players = game:GetService("Players")

	while not Players.LocalPlayer do
		task.wait(0.2)
	end

	if genv.FinderToken ~= finderToken then
		return
	end
	local TweenService = game:GetService("TweenService")
	local RunService = game:GetService("RunService")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local TeleportService = game:GetService("TeleportService")
	local HttpService = game:GetService("HttpService")
	local localPlayer = Players.LocalPlayer

	if genv.LuciousHudUnload then
		pcall(genv.LuciousHudUnload)
	end

	local config = {
		AutoFind = true,
		ESP = true,
		Random = true,
		Store = true,
		Speed = 210,
		Hop = true,
		HopDelay = 5,
		FixLag = true,
		GravTP = true,
		PortalTP = true,
	}

	local tbl = { "AutoFind", "ESP", "Random", "Store", "Hop" }
	local tbl2 = {}

	pcall(function()
		if isfile and isfile("AutoFinderFruit_state.json") then
			local data = HttpService:JSONDecode(readfile("AutoFinderFruit_state.json"))

			if type(data) == "table" then
				tbl2 = data
			end
		end
	end)

	local flag = os.time() - (tonumber(tbl2.savedAt) or 0) < 300

	if flag then
		for _, item in ipairs(tbl) do
			if type(tbl2.cfg) == "table" and type(tbl2.cfg[item]) == "boolean" then
				config[item] = tbl2.cfg[item]
			end
		end
	end

	local v = pairs
	local finderConfig = genv.FinderConfig or {}

	for k, value in v(finderConfig) do
		config[k] = value
	end

	local tbl3 = {}
	local flag2 = true

	task.spawn(function()
		local Lighting = game:GetService("Lighting")

		local function fn3(arg, key, arg2)
			if arg then
				pcall(function()
					arg[key] = arg2
				end)

				return 294838773
			end

			return 294838773
		end

		local ok, result = pcall(function()
			return settings().Rendering
		end)

		if ok then
			fn3(result, "QualityLevel", Enum.QualityLevel.Level01)
			fn3(result, "MeshPartDetailLevel", Enum.MeshPartDetailLevel.Level04)
		end

		fn3(Lighting, "GlobalShadows", false)
		fn3(Lighting, "FogEnd", 9e9)
		fn3(Lighting, "EnvironmentDiffuseScale", 0)
		fn3(Lighting, "EnvironmentSpecularScale", 0)
		fn3(Lighting, "ShadowSoftness", 0)

		if sethiddenproperty then
			pcall(sethiddenproperty, Lighting, "Technology", Enum.Technology.Compatibility)
		end

		for _, child in ipairs(Lighting:GetChildren()) do
			if child:IsA("PostEffect") then
				fn3(child, "Enabled", false)
			elseif child:IsA("Atmosphere") then
				fn3(child, "Density", 0)
				fn3(child, "Haze", 0)
			end
		end

		local terrain = workspace:FindFirstChildOfClass("Terrain")

		if terrain then
			fn3(terrain, "WaterWaveSize", 0)
			fn3(terrain, "WaterWaveSpeed", 0)
			fn3(terrain, "WaterReflectance", 0)
			fn3(terrain, "WaterTransparency", 1)
			fn3(terrain:FindFirstChildOfClass("Clouds"), "Enabled", false)

			if sethiddenproperty then
				pcall(sethiddenproperty, terrain, "Decoration", false)
			end
		end

		local tbl4 = {
			Decal = true,
			Texture = true,
			SurfaceAppearance = true,
			ParticleEmitter = true,
			Trail = true,
			Beam = true,
			Fire = true,
			Smoke = true,
			Sparkles = true,
			PointLight = true,
			SpotLight = true,
			SurfaceLight = true,
			Highlight = true,
			BillboardGui = true,
			SurfaceGui = true,
		}

		local tbl5 = {
			Part = true,
			MeshPart = true,
			UnionOperation = true,
			WedgePart = true,
			CornerWedgePart = true,
			TrussPart = true,
			SpawnLocation = true,
		}

		local tbl6 = { MysticIsland = true, ["Mirage Island"] = true, KitsuneIsland = true, ["Kitsune Island"] = true }

		local function fn4()
			local character = localPlayer.Character

			if character then
				local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
				if humanoidRootPart and (humanoidRootPart:FindFirstChildOfClass("LinearVelocity") or humanoidRootPart:FindFirstChildOfClass("BodyVelocity")) then
					return 0.002
				end
			end

			return 0.006
		end

		local function fn5(arg, arg2)
			local descendants = arg:GetDescendants()
			descendants[#descendants + 1] = arg
			local now = os.clock()

			for i, descendant in ipairs(descendants) do
				if flag2 then
					local className = descendant.ClassName

					if tbl4[className] then
						descendant:Destroy()
					elseif tbl5[className] then
						local canCollide = descendant.CanCollide
						local flag3 = not canCollide
						local exitTo

						if canCollide then
							if flag3 then
								exitTo = 1

								if not (descendant.Parent == arg2 and tbl6[descendant.Name]) then
									descendant:Destroy()
									exitTo = 3
								else
									exitTo = 2
								end
							else
								exitTo = 2
							end
						elseif descendant.Name ~= "WaterBase-Plane" then
							exitTo = 1

							if not (descendant.Parent == arg2 and tbl6[descendant.Name]) then
								descendant:Destroy()
								exitTo = 3
							else
								exitTo = 2
							end
						else
							exitTo = 2
						end

						if exitTo == 2 then
							descendant.Transparency = 1
							descendant.CastShadow = false
							descendant.Material = Enum.Material.SmoothPlastic
							descendant.Reflectance = 0

							if className == "MeshPart" then
								pcall(function()
									descendant.TextureID = ""
								end)
							end
						end
					end

					if i % 25 ~= 0 then
						continue
					end
					local now2 = os.clock()
					if not (fn4() < now2 - now) then
						continue
					end
					task.wait()
					now = os.clock()
					continue
				end

				return
			end
		end

		local map = workspace:FindFirstChild("Map")
		local map2

		if map then
			map2 = map

			if flag2 then
				for _, child in ipairs(map2:GetChildren()) do
					pcall(fn5, child, map2)
				end

				tbl3[#tbl3 + 1] = map2.ChildAdded:Connect(function(child)
					task.spawn(function()
						task.wait(1)
						pcall(fn5, child, map2)
					end)
				end)
			end
		else
			map2 = workspace:WaitForChild("Map", 15)

			if map2 and flag2 then
				for _, child in ipairs(map2:GetChildren()) do
					pcall(fn5, child, map2)
				end

				tbl3[#tbl3 + 1] = map2.ChildAdded:Connect(function(child)
					task.spawn(function()
						task.wait(1)
						pcall(fn5, child, map2)
					end)
				end)
			end
		end

		local tbl7 = {
			Accessory = true,
			Hat = true,
			Shirt = true,
			Pants = true,
			ShirtGraphic = true,
			CharacterMesh = true,
			BodyColors = true,
			SurfaceAppearance = true,
			Decal = true,
			Texture = true,
			ParticleEmitter = true,
			Trail = true,
			Beam = true,
			Highlight = true,
		}

		local obj = setmetatable({}, { __mode = "k" })

		local function fn6(arg, arg2)
			pcall(function()
				for _, descendant in ipairs(arg:GetDescendants()) do
					pcall(function()
						if tbl7[descendant.ClassName] then
							descendant:Destroy()
							return
						end

						if descendant:IsA("BasePart") then
							descendant.Material = Enum.Material.SmoothPlastic
							descendant.CastShadow = false
							descendant.Reflectance = 0

							if descendant:IsA("MeshPart") then
								descendant.TextureID = ""
							end

							if not arg2 then
								descendant.Transparency = 1
							end
						end
					end)
				end

				local animate = arg:FindFirstChild("Animate")

				if animate then
					if arg2 then
						animate.Disabled = true
					else
						animate:Destroy()
					end
				end

				local humanoid = arg:FindFirstChildOfClass("Humanoid")

				if humanoid then
					local animator = humanoid:FindFirstChildOfClass("Animator")

					if animator then
						for _, item in ipairs(animator:GetPlayingAnimationTracks()) do
							item:Stop(0)
						end

						if not arg2 then
							animator:Destroy()
							return
						end

						if not obj[animator] then
							obj[animator] = true

							tbl3[#tbl3 + 1] = animator.AnimationPlayed:Connect(function(arg3)
								arg3:Stop(0)
							end)
						end
					end
				end
			end)
		end

		local function fn7(player)
			local function fn8(character)
				task.spawn(function()
					character:WaitForChild("Humanoid", 5)
					task.wait(1)

					if flag2 then
						fn6(character, player == localPlayer)
						task.wait(3)

						if flag2 then
							fn6(character, player == localPlayer)
						end
					end
				end)
			end

			if player.Character then
				fn8(player.Character)
			end

			tbl3[#tbl3 + 1] = player.CharacterAdded:Connect(fn8)
		end

		for _, player in ipairs(Players:GetPlayers()) do
			fn7(player)
		end

		tbl3[#tbl3 + 1] = Players.PlayerAdded:Connect(fn7)

		for _, item in ipairs({ "Enemies", "NPCs" }) do
			local v2 = workspace:FindFirstChild(item)

			if v2 then
				local count = 0

				for _, child in ipairs(v2:GetChildren()) do
					if flag2 then
						if child:IsA("Model") then
							fn6(child, false)
						end

						count += 1

						if count % 20 == 0 then
							task.wait()
						end

						continue
					end

					return
				end
			end
		end
	end)

	local fruitsCollected, now

	if flag then
		fruitsCollected = tonumber(tbl2.collected) or 0
		now = tonumber(tbl2.startAt) or os.time()
	else
		fruitsCollected = 0
		now = os.time()
	end

	local team = config.Team or tbl2.team or "Pirates"
	local seen = {}
	local v2 = pairs
	local tbl4

	if type(tbl2.seen) ~= "table" then
		tbl4 = {}
	else
		tbl4 = tbl2.seen or {}
	end

	for k, value in v2(tbl4) do
		if os.time() - (tonumber(value) or 0) < 1800 then
			seen[k] = value
		end
	end

	local recent = {}
	local v3 = pairs
	local tbl5

	if type(tbl2.recent) ~= "table" then
		tbl5 = {}
	else
		tbl5 = tbl2.recent or {}
	end

	for k, value in v3(tbl5) do
		if os.time() - (tonumber(value) or 0) < 600 then
			recent[k] = value
		end
	end

	local flag3 = flag and recent[game.JobId] ~= nil
	recent[game.JobId] = os.time()
	seen[game.JobId] = os.time()

	local function fn3()
		if writefile then
			local cfg = {}

			for _, item in ipairs(tbl) do
				cfg[item] = config[item]
			end

			pcall(function()
				writefile("AutoFinderFruit_state.json", HttpService:JSONEncode({
					savedAt = os.time(),
					cfg = cfg,
					collected = fruitsCollected,
					startAt = now,
					team = team,
					seen = seen,
					recent = recent,
				}))
			end)
		end
	end

	local tbl6 = { Text = Color3.fromRGB(245, 245, 245), SubText = Color3.fromRGB(164, 164, 167) }
	local color = Color3.fromRGB(255, 204, 0)
	local color2 = Color3.fromRGB(48, 209, 88)

	local function fn4(className, arg)
		local instance = Instance.new(className)
		local v4 = pairs
		local tbl7 = arg or {}

		for k, value in v4(tbl7) do
			if k ~= "Parent" then
				instance[k] = value
			end
		end

		if arg and arg.Parent then
			instance.Parent = arg.Parent
			return instance
		end
		return instance
	end

	local function fn5(parent, arg)
		return fn4("UICorner", { CornerRadius = UDim.new(0, arg or 8), Parent = parent })
	end

	local function fn6(arg)
		local n3 = math.max(0, math.floor(arg))
		local n4 = math.floor(n3 / 3600)
		local n5 = math.floor(n3 % 3600 / 60)
		if not (n4 > 0) then
			return ("%d:%02d"):format(n5, n3 % 60)
		end
		return ("%dh %02dm"):format(n4, n5)
	end

	local function fn7(arg)
		return (tostring(math.floor(tonumber(arg) or 0)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
	end

	local n3 = 330

	local tbl7 = {
		"Name Fruit",
		"Distance",
		"Time",
		"Fruit On Map",
		"Fruit / Hour",
		"Number of Fruits Collected",
	}

	local n4 = 58 + #tbl7 * 22 + 46 + 36
	local ok, result = pcall(game.GetService, game, "TextService")

	local ScreenGui = fn4("ScreenGui", {
		Name = "LuciousFinderHud",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 61,
		Enabled = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})

	local ok2 = pcall(function()
		local v4 = ScreenGui
		local hui

		if gethui then
			hui = gethui() or game:GetService("CoreGui")
		else
			hui = game:GetService("CoreGui")
			v4.Parent = hui
			return
		end

		v4.Parent = hui
	end)

	local flag4 = not ok2

	if ok2 then
		if not ScreenGui.Parent then
			ScreenGui.Parent = localPlayer:WaitForChild("PlayerGui")
		end
	elseif flag4 then
		ScreenGui.Parent = localPlayer:WaitForChild("PlayerGui")
	end

	local Frame = fn4("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 8),
		Size = UDim2.new(0, 150, 0, 40),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Parent = ScreenGui,
	})

	local v4 = fn5(Frame, 20)
	local UIScale = fn4("UIScale", { Parent = Frame })
	local UIStroke = fn4("UIStroke", { Color = Color3.fromRGB(40, 40, 44), Thickness = 1.2, Parent = Frame })

	local function fn8(parent, list)
		local tbl8 = {
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			TextSize = 11,
			TextColor3 = tbl6.Text,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = parent,
		}

		for k, value in pairs(list) do
			tbl8[k] = value
		end

		return 54589593, fn4("TextLabel", tbl8)
	end

	local Frame2 = fn4("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Parent = Frame })

	fn4("ImageLabel", {
		Position = UDim2.new(0, 7, 0, 6),
		Size = UDim2.new(0, 28, 0, 28),
		BackgroundTransparency = 1,
		Image = "rbxassetid://123076818017914",
		ScaleType = Enum.ScaleType.Fit,
		Parent = Frame2,
	})

	local v5 = table.pack(fn8(Frame2, {
		Position = UDim2.new(0, 42, 0, 5),
		Size = UDim2.new(1, -66, 0, 16),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Text = "Auto Finder Fruit LuciousHub",
	}))[2]

	local v6 = table.pack(fn8(Frame2, {
		Position = UDim2.new(0, 42, 0, 21),
		Size = UDim2.new(1, -66, 0, 13),
		TextSize = 9,
		TextColor3 = tbl6.SubText,
	}))[2]

	local Frame3 = fn4("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 0),
		Size = UDim2.new(0, 7, 0, 7),
		BackgroundColor3 = color,
		BorderSizePixel = 0,
		Parent = Frame2,
	})

	fn5(Frame3, 4)

	local Frame4 = fn4("Frame", {
		Size = UDim2.fromOffset(330, n4),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 11,
		Parent = Frame,
	})

	fn4("ImageLabel", {
		Position = UDim2.new(0, 16, 0, 13),
		Size = UDim2.new(0, 32, 0, 32),
		BackgroundTransparency = 1,
		Image = "rbxassetid://123076818017914",
		ScaleType = Enum.ScaleType.Fit,
		Parent = Frame4,
	})

	local v7 = table.pack(fn8(Frame4, {
		Position = UDim2.new(0, 56, 0, 12),
		Size = UDim2.new(1, -72, 0, 18),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		RichText = true,
	}))[2]

	local v8 = table.pack(fn8(Frame4, {
		Position = UDim2.new(0, 56, 0, 30),
		Size = UDim2.new(1, -72, 0, 14),
		TextSize = 10,
		TextColor3 = tbl6.SubText,
	}))[2]

	fn4("Frame", {
		Position = UDim2.new(0, 16, 0, 52),
		Size = UDim2.new(1, -32, 0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.88,
		BorderSizePixel = 0,
		Parent = Frame4,
	})

	local tbl8 = {}

	for i, item in ipairs(tbl7) do
		local n5 = 56 + (i - 1) * 22

		fn8(Frame4, {
			Position = UDim2.fromOffset(18, n5),
			Size = UDim2.new(0.5, -18, 0, 22),
			TextColor3 = tbl6.SubText,
			Text = item,
		})

		local guiObject = { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, n5) }
		local udim2 = UDim2.new
		local n6

		if i <= 2 then
			n6 = 1
		else
			n6 = 0.5
		end

		local n7

		if i <= 2 then
			n7 = -130
		else
			n7 = -18
		end

		guiObject.Size = udim2(n6, n7, 0, 22)
		guiObject.Font = Enum.Font.GothamBold
		guiObject.TextSize = 12
		guiObject.TextXAlignment = Enum.TextXAlignment.Right
		local flag5 = i == 1
		local color3 = Color3.fromRGB(255, 204, 0)

		if not flag5 then
			color3 = tbl6.Text
		end

		guiObject.TextColor3 = color3
		guiObject.Text = "-"
		tbl8[i] = table.pack(fn8(Frame4, guiObject))[2]
	end

	for i, item in ipairs({
		{ "AutoFind", "Nhặt" },
		{ "ESP", "ESP" },
		{ "Random", "Random" },
		{ "Store", "Cất" },
		{ "Hop", "Hop" },
	}) do
		local v9 = item[1]
		local v10 = item[2]

		local TextButton = fn4("TextButton", {
			Position = UDim2.fromOffset(16 + (i - 1) * 60, 58 + #tbl7 * 22 + 6),
			Size = UDim2.new(0, 58, 0, 28),
			BorderSizePixel = 0,
			Font = Enum.Font.GothamBold,
			TextSize = 10,
			AutoButtonColor = false,
			Parent = Frame4,
		})

		fn5(TextButton, 8)

		local function fn9()
			local v11 = TextButton
			local v12 = v10
			local str

			if config[v9] then
				str = "\nON"
			else
				str = "\nOFF"
			end

			v11.Text = v12 .. str
			local guiObject = TextButton
			local color3

			if config[v9] then
				color3 = Color3.fromRGB(48, 209, 88)

				if not color2 then
					color3 = Color3.fromRGB(44, 44, 48)
				end
			else
				color3 = Color3.fromRGB(44, 44, 48)
			end

			guiObject.BackgroundColor3 = color3
			local guiObject2 = TextButton
			local color4

			if config[v9] then
				color4 = Color3.new(0, 0, 0)
			else
				color4 = tbl6.Text
			end

			guiObject2.TextColor3 = color4
		end

		TextButton.Activated:Connect(function()
			config[v9] = not config[v9]
			fn9()
			fn3()
		end)

		fn9()
	end

	local TextButton = fn4("TextButton", {
		Position = UDim2.fromOffset(16, 58 + #tbl7 * 22 + 6 + 28 + 8),
		Size = UDim2.new(1, -32, 0, 28),
		BorderSizePixel = 0,
		BackgroundColor3 = Color3.fromRGB(88, 101, 242),
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		TextColor3 = Color3.new(1, 1, 1),
		Text = "Join Discord LuciousHub",
		AutoButtonColor = false,
		Parent = Frame4,
	})

	fn5(TextButton, 8)
	local flag5 = false

	TextButton.Activated:Connect(function()
		if flag5 then
			return
		end
		flag5 = true
		local ok3 = setclipboard and pcall(setclipboard, "https://discord.gg/E2C8wZfd56")

		task.spawn(function()
			local request_ = request

			if not request_ then
				request_ = http_request

				if not request_ then
					if syn then
						request_ = syn.request

						if not request_ then
							if http then
								request_ = http.request or fluxus and fluxus.request
							else
								request_ = fluxus and fluxus.request
							end
						end
					elseif http then
						request_ = http.request or fluxus and fluxus.request
					else
						request_ = fluxus and fluxus.request
					end
				end
			end

			if request_ then
				pcall(request_, {
					Url = "http://127.0.0.1:6463/rpc?v=1",
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json", Origin = "https://discord.com" },
					Body = HttpService:JSONEncode({
						cmd = "INVITE_BROWSER",
						nonce = HttpService:GenerateGUID(false),
						args = { code = ("https://discord.gg/E2C8wZfd56"):match("([%w%-_]+)$") },
					}),
				})
			end
		end)

		local v9 = TextButton
		local text

		if ok3 then
			text = "Đã copy link Discord!"
		else
			text = "https://discord.gg/E2C8wZfd56"
		end

		v9.Text = text

		task.delay(2.5, function()
			TextButton.Text = "Join Discord LuciousHub"
			flag5 = false
		end)
	end)

	local Frame5 = fn4("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 12,
		Parent = Frame,
	})

	local ImageLabel = fn4("ImageLabel", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 14, 0.5, 0),
		Size = UDim2.new(0, 46, 0, 46),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.88,
		BorderSizePixel = 0,
		ScaleType = Enum.ScaleType.Fit,
		ZIndex = 12,
		Parent = Frame5,
	})

	fn5(ImageLabel, 23)

	local Frame6 = fn4("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.new(0, 24, 0, 24),
		BackgroundTransparency = 1,
		ZIndex = 13,
		Parent = ImageLabel,
	})

	local v9 = table.pack(fn8(Frame5, {
		Position = UDim2.new(0, 72, 0, 16),
		Size = UDim2.new(1, -88, 0, 20),
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		ZIndex = 12,
	}))[2]

	local v10 = table.pack(fn8(Frame5, {
		Position = UDim2.new(0, 72, 0, 38),
		Size = UDim2.new(1, -88, 0, 20),
		TextSize = 12,
		TextColor3 = Color3.fromRGB(205, 205, 212),
		ZIndex = 12,
	}))[2]

	local function fn9(Frame62, arg)
		Frame62:ClearAllChildren()
		local color3 = Color3.new(1, 1, 1)
		local thickness = 1.75

		local function fn10(arg2, arg3, arg4, arg5)
			local n5 = arg4 - arg2
			local n6 = arg5 - arg3

			fn5(fn4("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset((arg2 + arg4) / 2, (arg3 + arg5) / 2),
				Size = UDim2.fromOffset(math.sqrt(n5 * n5 + n6 * n6) + thickness, 1.75),
				Rotation = math.deg(math.atan2(n6, n5)),
				BackgroundColor3 = color3,
				BorderSizePixel = 0,
				ZIndex = 13,
				Parent = Frame62,
			}), 99)

			return 460291244
		end

		local n5 = 283301503

		local function fn11(arg2, arg3, arg4, arg5, arg6)
			local Frame7 = fn4("Frame", {
				Position = UDim2.fromOffset(arg2 + thickness / 2, arg3 + thickness / 2),
				Size = UDim2.fromOffset(arg4 - thickness, arg5 - thickness),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ZIndex = 13,
				Parent = Frame62,
			})

			fn5(Frame7, math.max(arg6 - thickness / 2, 0))
			fn4("UIStroke", { Color = color3, Thickness = thickness, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = Frame7 })
			n5 = 283301502
		end

		local function fn12(arg2, arg3)
			fn5(fn4("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(arg2, arg3),
				Size = UDim2.new(0, 2, 0, 2),
				BackgroundColor3 = color3,
				BorderSizePixel = 0,
				ZIndex = 13,
				Parent = Frame62,
			}), 99)
		end

		local function fn13(arg2, arg3)
			for i = 1, #arg2 - 1 do
				fn10(arg2[i][1], arg2[i][2], arg2[i + 1][1], arg2[i + 1][2])
			end

			if arg3 then
				fn10(arg2[#arg2][1], arg2[#arg2][2], arg2[1][1], arg2[1][2])
			end
		end

		local n6 = 421948016

		local function fn14(arg2, arg3, arg4, arg5, arg6)
			local tbl9 = {}

			for i = 0, 8 do
				local v11 = math.rad(arg5 + (arg6 - arg5) * i / 8)
				tbl9[#tbl9 + 1] = { arg2 + arg4 * math.cos(v11), arg3 + arg4 * math.sin(v11) }
			end

			n6 = 421948017
			return tbl9
		end

		local n7 = 202600430

		local function fn15(...)
			local tbl9 = {}

			for _, item in ipairs({ select(2, ...) }) do
				for _, item2 in ipairs(item) do
					tbl9[#tbl9 + 1] = item2
				end
			end

			n7 = 202600431
			return tbl9
		end

		if arg ~= "apple" then
			if arg ~= "dices" then
				if arg ~= "package" then
					fn13(fn15(12664885, { { 3, 17 }, { 6, 8 } }, fn14(12, 8, 6, 180, 360), { { 18, 8 }, { 21, 17 } }), true)
					fn13({ { 10.3, 20.9 }, { 12, 22 }, { 13.7, 20.9 } })
					return
				end

				fn13({ { 12, 2 }, { 21, 7 }, { 21, 17 }, { 12, 22 }, { 3, 17 }, { 3, 7 } }, true)
				fn10(12, 22, 12, 12)
				fn13({ { 3.3, 7 }, { 12, 12 }, { 20.7, 7 } })
				fn10(7.5, 4.3, 16.5, 9.4)
				return
			end

			fn11(2, 10, 12, 12, 2)

			fn13({
				{ 17.92, 14 },
				{ 21.42, 10.5 },
				{ 21.9, 9 },
				{ 21.42, 7.5 },
				{ 16.42, 2.58 },
				{ 14.9, 2.1 },
				{ 13.42, 2.58 },
				{ 10, 6 },
			})

			fn12(6, 18)
			fn12(10, 14)
			fn12(15, 6)
			fn12(18, 9)
			return
		end

		fn13({
			{ 12, 7.5 },
			{ 9.5, 5.8 },
			{ 7, 5.2 },
			{ 4.5, 6.5 },
			{ 2.8, 9 },
			{ 3.3, 13 },
			{ 4.8, 17.5 },
			{ 6.5, 20.5 },
			{ 8, 21.5 },
			{ 10, 21 },
			{ 12, 20.6 },
			{ 14, 21 },
			{ 16, 21.5 },
			{ 17.5, 20.5 },
			{ 19.2, 17.5 },
			{ 20.7, 13 },
			{ 21.2, 9 },
			{ 19.5, 6.5 },
			{ 17, 5.2 },
			{ 14.5, 5.8 },
		}, true)

		fn13({ { 10, 2 }, { 11.5, 3.2 }, { 12, 5 }, { 12, 7.5 } })
	end

	local TextButton2 = fn4("TextButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		AutoButtonColor = false,
		ZIndex = 10,
		Parent = Frame,
	})

	local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	local tweenInfo2 = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	local flag6 = false
	local flag7 = false
	local n5 = 150
	local count = 0
	local v11
	local n6

	local function fn10()
		UIScale.Scale = 1.05
		TweenService:Create(UIScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
	end

	local function setOpen(arg)
		flag6 = arg
		count += 1
		local v12 = count

		if arg then
			Frame2.Visible = false
			Frame5.Visible = false
			n6 = nil
			TweenService:Create(Frame, tweenInfo, { Size = UDim2.fromOffset(330, n4) }):Play()
			TweenService:Create(v4, tweenInfo, { CornerRadius = UDim.new(0, 34) }):Play()
			TweenService:Create(UIStroke, tweenInfo, { Color = Color3.new(1, 1, 1), Transparency = 0.6 }):Play()

			task.delay(0.16, function()
				if count ~= v12 then
					return
				end
				Frame4.Visible = true
			end)
		else
			Frame4.Visible = false
			TweenService:Create(Frame, tweenInfo2, { Size = UDim2.fromOffset(n5, 40) }):Play()
			TweenService:Create(v4, tweenInfo2, { CornerRadius = UDim.new(0, 20) }):Play()
			TweenService:Create(UIStroke, tweenInfo2, { Color = Color3.fromRGB(40, 40, 44), Transparency = 0 }):Play()

			task.delay(0.2, function()
				if count ~= v12 then
					return
				end
				Frame2.Visible = true
			end)
		end

		fn10()
	end

	TextButton2.Activated:Connect(function()
		setOpen(not flag6)
	end)

	local function fn11(arg)
		local tbl9 = arg or {}
		local flag8 = tbl9.enabled == true

		if flag8 ~= flag7 then
			flag7 = flag8

			if flag8 then
				ScreenGui.Enabled = true
				Frame.Size = UDim2.new(0, 40, 0, 40)
				UIScale.Scale = 0.4
				TweenService:Create(UIScale, tweenInfo, { Scale = 1 }):Play()
				TweenService:Create(Frame, tweenInfo, { Size = UDim2.fromOffset(n5, 40) }):Play()
			else
				if flag6 then
					setOpen(false)
				end

				TweenService:Create(UIScale, tweenInfo2, { Scale = 0 }):Play()

				task.delay(0.4, function()
					if flag7 then
						return
					end
					ScreenGui.Enabled = false
				end)
			end
		end

		if flag7 then
			if n6 and n6 <= os.clock() then
				n6 = nil
				v11 = nil
				Frame5.Visible = false
				TweenService:Create(v4, tweenInfo2, { CornerRadius = UDim.new(0, 20) }):Play()
				TweenService:Create(UIStroke, tweenInfo2, { Color = Color3.fromRGB(40, 40, 44), Transparency = 0 }):Play()

				task.delay(0.2, function()
					if n6 or flag6 then
						return
					end
					Frame2.Visible = true
				end)
			end

			local flag9 = tbl9.hunting == true
			local text

			if flag9 then
				text = "Finding " .. tostring(tbl9.fruit or "?") or tostring(tbl9.state or "Searching")
			else
				text = tostring(tbl9.state or "Searching")
			end

			local guiObject = Frame3
			local color3

			if flag9 then
				color3 = Color3.fromRGB(48, 209, 88)

				if not color2 then
					color3 = Color3.fromRGB(255, 204, 0)
				end
			else
				color3 = Color3.fromRGB(255, 204, 0)
			end

			guiObject.BackgroundColor3 = color3

			if text ~= v11 then
				v11 = text
				v6.Text = text
				local n7 = 150

				pcall(function()
					n7 = math.max(result:GetTextSize(v5.Text, 12, v5.Font, Vector2.new(1000, 20)).X, result:GetTextSize(text, 9, v6.Font, Vector2.new(1000, 20)).X) + 70
				end)

				n5 = math.clamp(n7, 150, 320)

				if not (flag6 or n6) then
					TweenService:Create(Frame, tweenInfo, { Size = UDim2.fromOffset(n5, 40) }):Play()
					fn10()
				end
			end

			if flag6 then
				v7.Text = tostring(tbl9.name or localPlayer.DisplayName)
				v8.Text = text
				local n7 = tonumber(tbl9.elapsed) or 0
				local n8 = tonumber(tbl9.fruitsCollected) or 0
				tbl8[1].Text = tostring(tbl9.fruit or "None")
				local v12 = tbl8[2]
				local text2

				if tbl9.dist then
					text2 = tbl9.dist .. "m" or "-"
				else
					text2 = "-"
				end

				v12.Text = text2
				tbl8[3].Text = fn6(n7)
				tbl8[4].Text = tostring(tbl9.onMap or 0)
				local v13 = tbl8[5]
				local str = "%.1f"
				local format = ("%.1f").format
				local n9

				if not (n7 > 0) then
					n9 = 0
				else
					n9 = n8 * 3600 / n7

					if not n9 then
						n9 = 0
						v13.Text = format(str, n9)
						tbl8[6].Text = fn7(n8)
						return
					end
				end

				v13.Text = format(str, n9)
				tbl8[6].Text = fn7(n8)
			end
		end
	end

	local function fn12(key, arg, image)
		if flag6 then
			return
		end

		if flag7 then
			if type(image) ~= "table" or not image.img then
				if type(image) ~= "string" or not image:find("^rbxasset") then
					ImageLabel.Image = ""
					ImageLabel.ImageRectSize = Vector2.zero
					Frame6.Visible = true
					fn9(Frame6, tostring(image or "bell"))
				else
					Frame6.Visible = false
					ImageLabel.Image = image
					ImageLabel.ImageRectSize = Vector2.zero
				end
			else
				Frame6.Visible = false
				ImageLabel.Image = image.img

				if image.off then
					if image.size then
						local size = image.size
						ImageLabel.ImageRectOffset = image.off
						ImageLabel.ImageRectSize = size
					else
						ImageLabel.ImageRectSize = Vector2.zero
					end
				else
					ImageLabel.ImageRectSize = Vector2.zero
				end
			end

			local v12 = v9
			local v13 = v10
			local text = tostring(key or "")
			local text2 = tostring(arg or "")
			v12.Text = text
			v13.Text = text2
			n6 = os.clock() + 3
			Frame2.Visible = false
			TweenService:Create(Frame, tweenInfo, { Size = UDim2.new(0, 330, 0, 78) }):Play()
			TweenService:Create(v4, tweenInfo, { CornerRadius = UDim.new(0, 32) }):Play()
			TweenService:Create(UIStroke, tweenInfo, { Color = Color3.new(1, 1, 1), Transparency = 0.6 }):Play()

			task.delay(0.16, function()
				if n6 and not flag6 then
					Frame5.Visible = true
				end
			end)

			fn10()
		end
	end

	local tbl9 = {
		["rbxassetid://15100283484"] = "Light Fruit",
		["rbxassetid://15116730102"] = "Love Fruit",
		["rbxassetid://15100273645"] = "Dough Fruit",
		["rbxassetid://15116967784"] = "Spider Fruit",
		["rbxassetid://15112263502"] = "Shadow Fruit",
		["rbxassetid://15104782377"] = "Blade Fruit",
		["rbxassetid://15060012861"] = "Rocket Fruit",
		["rbxassetid://15106768588"] = "Leopard Fruit",
		["rbxassetid://15112469964"] = "Falcon Fruit",
		["rbxassetid://15708895165"] = "T-Rex Fruit",
		["rbxassetid://19001642259"] = "Dragon (East) Fruit",
		["rbxassetid://86024571204851"] = "Gas Fruit",
		["rbxassetid://15100246632"] = "Phoenix Fruit",
		["rbxassetid://14661873358"] = "Sound Fruit",
		["rbxassetid://15111584216"] = "Flame Fruit",
		["rbxassetid://15105281957"] = "Spring Fruit",
		["rbxassetid://15116740364"] = "Bomb Fruit",
		["rbxassetid://15104817760"] = "Rubber Fruit",
		["rbxassetid://15057683975"] = "Spin Fruit",
		["rbxassetid://15105350415"] = "Magma Fruit",
		["rbxassetid://15482881956"] = "Kitsune Fruit",
		["rbxassetid://15100485671"] = "Barrier Fruit",
		["rbxassetid://18955022385"] = "Dragon (West) Fruit",
		["rbxassetid://101378450824208"] = "Yeti Fruit",
		["rbxassetid://15116721173"] = "Pain Fruit",
		["https://assetdelivery.roblox.com/v1/asset/?id=10395893751"] = "Venom Fruit",
		["rbxassetid://11908375285"] = "Spirit Fruit",
		["rbxassetid://15100433167"] = "Ice Fruit",
		["rbxassetid://15100299740"] = "Gravity Fruit",
		["rbxassetid://15107005807"] = "Spike Fruit",
		["rbxassetid://15116696973"] = "Smoke Fruit",
		["rbxassetid://15112600534"] = "Diamond Fruit",
		["rbxassetid://15112333093"] = "Ghost Fruit",
		["rbxassetid://15057718441"] = "Quake Fruit",
		["rbxassetid://15111517529"] = "Sand Fruit",
		["rbxassetid://15100313696"] = "Buddha Fruit",
		["rbxassetid://15116747420"] = "Rumble Fruit",
		["rbxassetid://15100384816"] = "Blizzard Fruit",
		["rbxassetid://15111553409"] = "Dark Fruit",
		["rbxassetid://14661837634"] = "Mammoth Fruit",
		["rbxassetid://15100184583"] = "Control Fruit",
	}

	local flag8 = true
	local str
	local v12
	local str2 = "Searching"
	local tbl10 = {}
	local tbl11 = {}
	local n7 = 2
	local n8 = 600

	local function fn13(arg)
		local str3 = arg.Name:gsub("%s+$", "")
		if str3 ~= "Fruit" then
			return str3
		end

		for _, descendant in ipairs(arg:GetDescendants()) do
			if descendant:IsA("MeshPart") and tbl9[descendant.MeshId] then
				return tbl9[descendant.MeshId]
			end
		end

		return "Fruit"
	end

	local tbl12 = {}

	pcall(function()
		local tbl13 = {
			MovesetsFightingStyle = 5,
			MovesetsSword = 4,
			MovesetsGun = 4,
			PhysicalMovesets = 4,
			MovesetsFruit = 3,
			Materials = 3,
			Accessories = 3,
			All = 2,
		}

		local spriteMap = game:GetService("ReplicatedFirst"):FindFirstChild("SpriteMap")

		if spriteMap then
			spriteMap = require(spriteMap)
		else
			spriteMap = ReplicatedStorage:FindFirstChild("SpriteMap")
			spriteMap = spriteMap and require(spriteMap)
		end

		local v13 = pairs

		if type(spriteMap) ~= "table" or not spriteMap then
			spriteMap = {}
		end

		for k, value in v13(spriteMap) do
			if type(value) == "table" then
				for k2, guiObject in pairs(value) do
					if type(guiObject) == "table" and type(guiObject.Image) == "string" then
						local n9 = tonumber(tostring(k2):match("(%d+)$")) or 0
						local str3 = tostring(k2):gsub("%d+$", "")
						local x

						if typeof(guiObject.ImageRectSize) == "Vector2" then
							x = guiObject.ImageRectSize.X or 0
						else
							x = 0
						end

						local n10 = tbl13[k] or 1
						local v14 = tbl12[str3]
						local flag9 = not v14

						if v14 then
							flag9 = n10 > v14.p
						end

						if not flag9 then
							if n10 ~= v14.p then
								continue
							end

							if not (x > v14.sz) then
								if x ~= v14.sz then
									continue
								end

								if not (n9 < v14.n) then
									continue
								end
							end
						end

						tbl12[str3] = {
							p = n10,
							sz = x,
							n = n9,
							img = guiObject.Image,
							off = guiObject.ImageRectOffset,
							size = guiObject.ImageRectSize,
						}
					end
				end
			end
		end
	end)

	local function fn14(arg)
		if type(arg) ~= "string" then
			return nil
		end

		if arg ~= "" then
			local match = arg:match("^[^,]+") or arg
			local str3 = match:gsub("^%s+", ""):gsub("%s+$", ""):gsub("%s*[Ff]ruit$", "")

			if str3 ~= "" then
				local match2 = str3:match("^([^%-]+)") or str3

				for _, item in ipairs({ match, str3, match2 .. "-" .. match2, match2 }) do
					if tbl12[item] then
						return tbl12[item]
					end
				end

				local ok3, img = pcall(function()
					local v13 = ipairs
					local tbl13 = {}
					local backpack = localPlayer:FindFirstChild("Backpack") or false
					local character = localPlayer.Character or false
					tbl13[1] = backpack
					tbl13[2] = character

					for _, value in v13(tbl13) do
						if value then
							for _, item in ipairs({ match, str3 .. " Fruit", str3 }) do
								local v14 = value:FindFirstChild(item)
								if v14 and v14:IsA("Tool") and v14.TextureId ~= "" then
									return v14.TextureId
								end
							end
						end
					end
				end)

				if ok3 and img then
					return { img = img }
				end
				return nil
			end

			return nil
		end

		return nil
	end

	local function fn15(arg)
		if arg then
			local handle = arg:FindFirstChild("Handle")
			if handle and handle:IsA("BasePart") then
				return handle
			end
		end

		return nil
	end

	local function fn16()
		local tbl13 = {}

		for _, child in ipairs(workspace:GetChildren()) do
			if (child:IsA("Tool") or child:IsA("Model")) and child.Name:find("Fruit", 1, true) and fn15(child) and not child:FindFirstChildOfClass("Humanoid") then
				tbl13[#tbl13 + 1] = child
			end
		end

		return tbl13
	end

	local function fn17()
		local character = localPlayer.Character

		if character then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoidRootPart and humanoid and humanoid.Health > 0 then
				return character, humanoidRootPart, humanoid
			end
		end
	end

	local function fn18(list, arg)
		local v13, v14 = fn17()

		if v14 then
			local v15
			local v16

			for _, item in ipairs(list) do
				local v17 = fn15(item)

				if v17 then
					local flag9 = not arg

					if arg then
						if not ((tbl10[item] or 0) < os.clock()) then
							continue
						end
					elseif not flag9 then
						continue
					end

					local magnitude = (v17.Position - v14.Position).Magnitude

					if v15 then
						if magnitude < v15 then
							v15 = magnitude
							v16 = item
						end
					else
						v15 = magnitude
						v16 = item
					end
				end
			end

			return v16, v15
		end

		return nil
	end

	local function fn19()
		local tbl13 = {}

		for _, item in ipairs({ localPlayer:FindFirstChild("Backpack"), localPlayer.Character }) do
			for _, child in ipairs(item:GetChildren()) do
				if child:IsA("Tool") and child.Name:find("Fruit", 1, true) then
					tbl13[#tbl13 + 1] = child
				end
			end
		end

		return tbl13
	end

	local function fn20(name)
		local v13 = tbl11[name]

		if v13 and n8 < os.clock() - v13.at then
			tbl11[name] = nil
			v13 = nil
		end

		local flag9 = not v13
		if v13 then
			return v13.n < n7
		end
		return flag9
	end

	local function fn21(name)
		local count2 = 0

		for _, item in ipairs(fn19()) do
			if item.Name == name then
				count2 += 1
			end
		end

		return count2
	end

	local function fn22()
		if config.Store then
			for _, item in ipairs(fn19()) do
				if fn20(item.Name) then
					return true
				end
			end

			return false
		end

		return false
	end

	local function fn23(...)
		local v13 = table.pack(...)

		return pcall(function()
			return ReplicatedStorage.Remotes.CommF_:InvokeServer(table.unpack(v13, 1, v13.n))
		end)
	end

	local tbl13 = {}
	local flag9 = false

	local function fn24()
		for k, canCollide in pairs(tbl13) do
			if k.Parent then
				k.CanCollide = canCollide
			end
		end

		table.clear(tbl13)
	end

	local connection = RunService.Stepped:Connect(function()
		if flag9 then
			local character = localPlayer.Character

			if character then
				for _, descendant in ipairs(character:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if tbl13[descendant] == nil then
							tbl13[descendant] = descendant.CanCollide
						end

						if descendant.CanCollide then
							descendant.CanCollide = false
						end
					end
				end
			end
		end
	end)

	local tbl14 = {
		Enum.HumanoidStateType.Climbing,
		Enum.HumanoidStateType.Seated,
		Enum.HumanoidStateType.Landed,
		Enum.HumanoidStateType.Running,
		Enum.HumanoidStateType.RunningNoPhysics,
	}

	local function fn25(callback, arg, callback2)
		local v13, parent, humanoid = fn17()
		local v14 = callback()

		if parent and humanoid then
			if v14 then
				local tbl15 = { humanoid.AutoRotate, humanoid.WalkSpeed, humanoid.JumpPower }
				local tbl16 = {}
				local Attachment
				local AlignPosition
				local AlignOrientation
				local v15

				local function fn26()
					if AlignPosition then
						pcall(AlignPosition.Destroy, AlignPosition)
					end

					if AlignOrientation then
						pcall(AlignOrientation.Destroy, AlignOrientation)
					end

					if Attachment then
						pcall(Attachment.Destroy, Attachment)
					end

					Attachment = nil
					AlignPosition = nil
					AlignOrientation = nil
				end

				local function fn27()
					fn26()

					for _, child in ipairs(parent:GetChildren()) do
						if child:IsA("BodyMover") then
							pcall(child.Destroy, child)
						elseif child:IsA("LinearVelocity") then
							pcall(child.Destroy, child)
						elseif child:IsA("AlignPosition") then
							pcall(child.Destroy, child)
						elseif child:IsA("VectorForce") then
							pcall(child.Destroy, child)
						end
					end

					Attachment = fn4("Attachment", { Name = "FinderTravelAtt", Parent = parent })

					AlignPosition = fn4("AlignPosition", {
						Name = "FinderTravelAP",
						Mode = Enum.PositionAlignmentMode.OneAttachment,
						Attachment0 = Attachment,
						ApplyAtCenterOfMass = true,
						MaxForce = 10000000,
						MaxVelocity = math.max(tonumber(config.Speed) or 210, 1),
						Responsiveness = 200,
						Position = parent.Position,
						Parent = parent,
					})

					AlignOrientation = fn4("AlignOrientation", {
						Name = "FinderTravelAO",
						Mode = Enum.OrientationAlignmentMode.OneAttachment,
						Attachment0 = Attachment,
						MaxTorque = 10000000,
						Responsiveness = 60,
						CFrame = parent.CFrame - parent.CFrame.Position,
						Parent = parent,
					})

					v15 = nil
				end

				local flag10 = false

				local ok3, result2 = pcall(function()
					flag9 = true

					if humanoid.Sit then
						humanoid.Sit = false
					end

					humanoid.AutoRotate = false
					humanoid.WalkSpeed = 0
					humanoid.JumpPower = 0

					for _, item in ipairs(tbl14) do
						if humanoid:GetStateEnabled(item) then
							tbl16[#tbl16 + 1] = item
							humanoid:SetStateEnabled(item, false)
						end
					end

					fn27()
					local now2 = os.clock()

					while true do
						if flag8 then
							if callback2() then
								if parent.Parent then
									if not (humanoid.Health > 0) then
										return
									end
									local v16 = callback()

									if v16 then
										local now3 = os.clock()
										local n9 = math.min(now3 - now2, 0.1)
										local position = parent.Position

										if not ((v16 - position).Magnitude <= arg) then
											if AlignPosition then
												if AlignPosition.Parent ~= parent then
													fn27()
												elseif AlignOrientation then
													if AlignOrientation.Parent ~= parent then
														fn27()
													elseif Attachment then
														if Attachment.Parent ~= parent then
															fn27()
														end
													else
														fn27()
													end
												else
													fn27()
												end
											else
												fn27()
											end

											if v15 then
												if not ((v16 - v15).Magnitude > 150) then
													v15 = v15:Lerp(v16, math.min(1, n9 * 10))
												else
													v15 = v16
												end
											else
												v15 = v16
											end

											AlignPosition.MaxVelocity = math.max(tonumber(config.Speed) or 210, 1)
											AlignPosition.Position = v15
											local vector = Vector3.new(v15.X - position.X, 0, v15.Z - position.Z)

											if vector.Magnitude > 0.5 then
												AlignOrientation.CFrame = CFrame.lookAt(Vector3.zero, vector.Unit)
											end

											local state = humanoid:GetState()

											if state ~= Enum.HumanoidStateType.Freefall and state ~= Enum.HumanoidStateType.Swimming then
												humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
											end

											parent.AssemblyAngularVelocity = Vector3.zero
											RunService.Heartbeat:Wait()
											now2 = now3
											continue
										end

										flag10 = true
										return
									end

									return
								end

								return
							end

							return
						end

						break
					end
				end)

				flag9 = false
				pcall(fn26)
				fn24()

				pcall(function()
					for _, item in ipairs(tbl16) do
						humanoid:SetStateEnabled(item, true)
					end

					local walkSpeed = tbl15[2]
					local jumpPower = tbl15[3]
					humanoid.AutoRotate = tbl15[1]
					humanoid.WalkSpeed = walkSpeed
					humanoid.JumpPower = jumpPower
					parent.AssemblyLinearVelocity = Vector3.zero
					parent.AssemblyAngularVelocity = Vector3.zero
				end)

				if ok3 then
					return flag10
				end
				warn("[Finder tween] " .. tostring(result2))
				return flag10
			end

			return false
		end

		return false
	end

	local vector = Vector3.new(61163.85, 11.68, 1819.78)
	local vector2 = Vector3.new(3864.85, 6.68, -1926.21)

	local function fn26(arg, arg2)
		if game.PlaceId ~= 2753915549 and workspace:GetAttribute("MAP") ~= "Sea1" then
			return
		end
		local v13
		v13, v13 = fn17()
		if not v13 then
			return
		end
		local flag10 = (arg - vector).Magnitude < 2000
		if (v13.Position - vector).Magnitude < 2000 == flag10 then
			return
		end

		if (arg - v13.Position).Magnitude <= 3000 then
			return
		end

		if flag10 and (v13.Position - vector2).Magnitude > 40 then
			fn25(function()
				return Vector3.new(3864.85, 6.68, -1926.21)
			end, 8, arg2)
		end

		for i = 1, 10 do
			if arg2() then
				local vector3

				if flag10 then
					vector3 = Vector3.new(61163.85, 11.68, 1819.78)
				else
					vector3 = Vector3.new(3864.85, 6.68, -1926.21)
				end

				fn23("requestEntrance", vector3)
				task.wait(0.5)
				local v14
				v14, v14 = fn17()

				if v14 then
					if (v14.Position - vector).Magnitude < 2000 ~= flag10 then
						continue
					end
					return
				end

				break
			end

			return
		end
	end

	local n9 = 477606828

	local function fn27()
		local tbl15 = {
			Sea1 = {
				Colosseum = Vector3.new(-2143.4133, 152.07433, -3025.5461),
				Desert = Vector3.new(1330.683, 103.55368, 4489.306),
				Fountain = Vector3.new(5420.3364, 431.04068, 4396.387),
				Jungle = Vector3.new(-1340.2195, 136.02054, -101.374214),
				["Marine Fortress"] = Vector3.new(-5180.2383, 281.34344, 4383.0317),
				["Middle Town"] = Vector3.new(-703.1675, 9.5518875, 1575.1864),
				["Pirate Village"] = Vector3.new(-807.6621, 27.802052, 4119.3013),
				Prison = Vector3.new(5270.5693, 163.50847, 844.7282),
				Sky = Vector3.new(-4808.769, 721.32635, -2668.8179),
				Snow = Vector3.new(1394.464, 39.044888, -1321.639),
				["Starter Island"] = Vector3.new(1038.2997, 112.136505, 1287.8345),
				["Starter Marine"] = Vector3.new(-3096.5193, 231.44356, 2087.5193),
				Underwater = Vector3.new(61147.977, 20.57084, 1366.0984),
				["Upper Sky"] = Vector3.new(-7950.0366, 5815.6846, -1968.3374),
				Volcano = Vector3.new(-5513.9785, 64.494316, 8577.4),
			},
			Sea2 = {
				Cafe = Vector3.new(-382, 74, 356),
				Colosseum = Vector3.new(-1836, 46, 1642),
				["Dark Arena"] = Vector3.new(3948, 13, -3479),
				["Docks 1"] = Vector3.new(-923, 8, 1810),
				["Docks 2"] = Vector3.new(-13, 39, 2708),
				["Docks 3"] = Vector3.new(-1944, 9, -2594),
				["Docks 4"] = Vector3.new(-5798, 1, -5021),
				Doghouse = Vector3.new(-1984, 125, -82),
				Graveyard = Vector3.new(-5710, 126, -775),
				["Haunted Ship"] = Vector3.new(937, 125, 32879),
				Lab = Vector3.new(-5542, 335, -5924),
				Lava = Vector3.new(-5280, 7, -5618),
				Mansion = Vector3.new(-494, 339, 593),
				Raid = Vector3.new(-6503, 251, -4495),
				Remote = Vector3.new(4766, 8, 2911),
				Skull = Vector3.new(-2956.2434, 123.39932, -9981.069),
				Snow = Vector3.new(1210, 429, -4663),
				["Winter Castle"] = Vector3.new(5544.718, 60.139385, -6359.089),
			},
			Sea3 = {
				["Cake Land"] = Vector3.new(-2098.9705, 76.39494, -12128.359),
				["Chocolate Land"] = Vector3.new(379.13962, 130.206, -12720.84),
				["Great Tree"] = Vector3.new(4345.0938, 575.0524, -6159.0044),
				["Haunted Castle"] = Vector3.new(-9515.001, 149.18877, 5534.0503),
				["Hydra Arena"] = Vector3.new(5020.946, 174.08646, -2011.185),
				["Ice Cream Land"] = Vector3.new(-917.5485, 63.364143, -10858.696),
				["Peanut Land"] = Vector3.new(-2037.8002, 13.651118, -9948.202),
				Port = Vector3.new(-342.43436, 23.831549, 5547.3457),
				["Sea Castle"] = Vector3.new(-5502.1787, 323.6709, -2863.4617),
				["Tiki Outpost"] = Vector3.new(-16456.463, 530.25195, 436.2318),
				["Turtle Center"] = Vector3.new(-12007.9795, 339.1555, -9178.58),
				["Turtle Entrance"] = Vector3.new(-10163.965, 340.29028, -8320.768),
				["Turtle Mansion"] = Vector3.new(-12538.422, 339.3936, -7817.071),
				["Turtle Mountain"] = Vector3.new(-12856.613, 852.7536, -10715.23),
			},
		}

		local VirtualInputManager = game:GetService("VirtualInputManager")

		local tbl16 = {
			[2753915549] = 1,
			[85211729168715] = 1,
			[4442272629] = 2,
			[4442272183] = 2,
			[79091703265657] = 2,
			[7449423635] = 3,
			[100117331123089] = 3,
		}

		local n10 = 0
		local n11 = -99
		local v13

		local function fn28(key, arg)
			local num = tonumber(config[key])
			if num then
				return num
			end
			return arg
		end

		local function fn29(arg)
			if arg ~= v13 then
				v13 = arg
				print("[Finder] FAST TP | " .. arg)
			end
		end

		local function fn30(key)
			pcall(VirtualInputManager.SendKeyEvent, VirtualInputManager, true, Enum.KeyCode[key], false, game)
		end

		local function fn31(key)
			pcall(VirtualInputManager.SendKeyEvent, VirtualInputManager, false, Enum.KeyCode[key], false, game)
		end

		local function fn32(key)
			fn30(key)
			task.wait(0.05)
			fn31(key)
		end

		local function fn33()
			local v14
			v14, v14 = fn17()
			return v14
		end

		local function fn34()
			local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")

			if playerGui then
				local main = playerGui:FindFirstChild("Main")
				if main then
					return main
				end
				return (playerGui:FindFirstChild("Main (minimal)"))
			end

			return playerGui
		end

		local function fn35()
			local v14 = ipairs
			local tbl17 = {}
			local character = localPlayer.Character or false
			local backpack = localPlayer:FindFirstChild("Backpack") or false
			tbl17[1] = character
			tbl17[2] = backpack

			for _, value in v14(tbl17) do
				local v15 = ipairs
				local children

				if value then
					children = value:GetChildren() or {}
				else
					children = {}
				end

				for _, child in v15(children) do
					if child:IsA("Tool") and child.ToolTip == "Blox Fruit" then
						if child.Name:find("Fruit", 1, true) then
							continue
						end
						return child
					end
				end
			end
		end

		local function fn36()
			local data = localPlayer:FindFirstChild("Data")
			local str3

			if data then
				local devilFruit = data:FindFirstChild("DevilFruit")

				if devilFruit then
					str3 = tostring(devilFruit.Value) or ""
				else
					str3 = ""
				end
			else
				str3 = ""
			end

			if str3:find("Gravity", 1, true) then
				return "gravity", fn35()
			end

			if str3:find("Portal", 1, true) then
				return "portal", fn35()
			end

			if str3:find("Door", 1, true) then
				return "portal", fn35()
			end
		end

		local function fn37(arg, key)
			local scale

			pcall(function()
				scale = fn34().Skills[arg.Name][key].Cooldown.Size.X.Scale
			end)

			local flag10 = scale == nil

			if not flag10 then
				flag10 = scale <= 0.001
				if not flag10 then
					return scale >= 0.999
				end
			end

			return flag10
		end

		local function fn38(arg)
			local v14, v15, v16 = fn17()

			if arg then
				if v14 then
					if arg.Parent ~= v14 then
						pcall(v16.EquipTool, v16, arg)
						local now2 = os.clock()

						repeat
							task.wait()
						until arg.Parent == v14 or os.clock() - now2 > 0.5

						task.wait(0.1)
					end

					return arg.Parent == v14
				end

				return false
			end

			return false
		end

		local tbl17

		local function fn39(arg)
			if tbl17 then
				for _, item in ipairs(tbl17) do
					pcall(item.Destroy, item)
				end

				tbl17 = nil
			end

			if arg then
				local parent = fn33()

				if parent then
					local Attachment = fn4("Attachment", { Name = "FinderHoldAtt", Parent = parent })

					tbl17 = {
						fn4("LinearVelocity", {
							Name = "FinderHoldLV",
							Attachment0 = Attachment,
							MaxForce = math.huge,
							VectorVelocity = Vector3.zero,
							RelativeTo = Enum.ActuatorRelativeTo.World,
							Parent = parent,
						}),
						Attachment,
					}
				end
			end
		end

		local function fn40(arg)
			for i = 1, arg do
				local v14 = fn33()

				if v14 then
					v14.AssemblyLinearVelocity = Vector3.zero
					v14.AssemblyAngularVelocity = Vector3.zero
					RunService.Heartbeat:Wait()
					continue
				end

				return
			end
		end

		local function fn41(arg)
			return Vector3.new(arg.X, 0, arg.Z)
		end

		local function fn42()
			local v14 = ipairs
			local descendants

			if localPlayer.Character then
				descendants = localPlayer.Character:GetDescendants() or {}
			else
				descendants = {}
			end

			for _, descendant in v14(descendants) do
				if (descendant:IsA("AlignPosition") or descendant:IsA("AlignOrientation")) and descendant.Name:find("Gravity") and descendant.Enabled then
					return true
				end
			end

			return false
		end

		local function fn43(arg, callback, callback2)
			if fn38(arg) then
				local v14 = fn33()
				local v15 = callback()

				if v14 then
					if v15 then
						if callback2() then
							local n12 = v15 + Vector3.new(0, 4, 0)
							local rotation = v14.CFrame.Rotation
							fn30("F")

							for i = 1, 2 do
								RunService.Heartbeat:Wait()
							end

							local v16 = fn33()

							if v16 then
								v16.CFrame = CFrame.new(n12) * rotation
								v16.AssemblyLinearVelocity = Vector3.zero
								local now2 = os.clock()
								local count2 = 0

								while true do
									if callback2() and os.clock() - now2 < fn28("GravHold", 1.5) then
										RunService.Heartbeat:Wait()
										local v17 = fn33()

										if v17 then
											if (fn41(v17.Position) - fn41(n12)).Magnitude > 8 and count2 < 20 then
												count2 += 1
												v17.CFrame = CFrame.new(n12) * rotation
												v17.AssemblyLinearVelocity = Vector3.zero
												now2 = os.clock()
											end

											continue
										end

										return false
									end

									break
								end

								fn31("F")
								local now3 = os.clock()

								while os.clock() - now3 < 0.5 do
									RunService.Heartbeat:Wait()
								end

								if fn42() then
									if arg.Parent == localPlayer.Character then
										fn32("F")
										local now4 = os.clock()

										while fn42() and os.clock() - now4 < 0.8 do
											RunService.Heartbeat:Wait()
										end
									end

									if fn42() then
										for _, descendant in ipairs(localPlayer.Character:GetDescendants()) do
											if (descendant:IsA("AlignPosition") or descendant:IsA("AlignOrientation")) and descendant.Name:find("Gravity") then
												pcall(function()
													descendant.Enabled = false
												end)
											end
										end
									end
								end

								local v17 = fn33()

								if v17 then
									v17.AssemblyLinearVelocity = Vector3.zero
									local v18 = fn41(v17.Position)
									local v19 = fn41(n12)
									local n13 = v18 - v19
									if count2 == count2 then
										return n13.Magnitude < 60
									end
									local exitTo

									repeat
										if v19.Name:find("Gravity") then
											pcall(function()
												v19.Enabled = false
											end)
										end

										exitTo = nil

										while true do
											local v20 = table.pack(G_0())
											if not v20[1] then
												break
											end
											v19 = v20[3]
											if v19:IsA("AlignPosition") or v19:IsA("AlignOrientation") then
												exitTo = 1
												break
											end
										end
									until exitTo ~= 1

									error("devirt: the end of a loop that never started (at 205:151)")
								end

								return false
							end

							return false
						end

						return false
					end

					return false
				end

				return false
			end

			return false
		end

		local function fn44(position, arg)
			local v14, v15, v16 = pairs(tbl15["Sea" .. tostring(tonumber(tostring(workspace:GetAttribute("MAP") or ""):match("Sea(%d)")) or tbl16[game.PlaceId])] or {})
			local v17
			local v18
			local v19

			for k, value in v14, v15, v16 do
				local magnitude = (arg - value).Magnitude

				if v17 then
					if magnitude < v17 then
						v17 = magnitude
						v18 = k
						v19 = value
					end
				else
					v17 = magnitude
					v18 = k
					v19 = value
				end
			end

			if v18 and (position - arg).Magnitude - v17 >= fn28("PortalGain", 500) then
				return v18, v19
			end
		end

		local function fn45(button)
			if getconnections then
				for _, item in ipairs({ button.MouseButton1Click, button.Activated }) do
					local ok3, result2 = pcall(getconnections, item)
					local v14 = ipairs

					if not (ok3 and result2) then
						result2 = {}
					end

					local v15, v16, v17 = v14(result2)
					local flag10 = false

					for _, value in v15, v16, v17 do
						if pcall(function()
							value.Function()
						end) then
							flag10 = true
						end
					end

					if flag10 then
						return
					end
				end
			end

			if firesignal and pcall(firesignal, button.MouseButton1Click) then
				return
			end
			local n12 = button.AbsolutePosition + button.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset()
			pcall(VirtualInputManager.SendMouseButtonEvent, VirtualInputManager, n12.X, n12.Y, 0, true, game, 0)
			task.wait(0.05)
			pcall(VirtualInputManager.SendMouseButtonEvent, VirtualInputManager, n12.X, n12.Y, 0, false, game, 0)
		end

		local function fn46(gateway)
			if gateway.Visible then
				fn32("C")
				local n12 = os.clock() + 0.6

				while gateway.Visible and os.clock() < n12 do
					task.wait(0.05)
				end
			end
		end

		local function fn47(arg, arg2, arg3)
			if fn34() then
				local gateway = fn34():FindFirstChild("Gateway")

				if gateway then
					if fn38(arg) then
						fn40(2)

						if not gateway.Visible then
							fn32("C")
							local n12 = os.clock() + 3

							while not gateway.Visible and os.clock() < n12 do
								task.wait(0.05)
							end
						end

						if gateway.Visible then
							local v14

							if gateway:FindFirstChild("MainContent") then
								local scrollingFrame = gateway.MainContent:FindFirstChild("ScrollingFrame")

								if scrollingFrame then
									v14 = scrollingFrame:FindFirstChild(arg2)

									if not v14 then
										v14 = gateway:FindFirstChild(arg2, true)
										if not v14 then
											fn46(gateway)
											return "fail"
										end
									end
								else
									v14 = gateway:FindFirstChild(arg2, true)
									if not v14 then
										fn46(gateway)
										return "fail"
									end
								end
							else
								v14 = gateway:FindFirstChild(arg2, true)
								if not v14 then
									fn46(gateway)
									return "fail"
								end
							end

							if v14:IsA("GuiButton") then
								n11 = os.clock()
								fn45(v14)
								local n12 = os.clock() + 6

								while true do
									if not (os.clock() < n12) then
										fn46(gateway)
										return "back"
									end
									RunService.Heartbeat:Wait()
									local v15 = fn33()

									if v15 then
										if not ((v15.Position - arg3).Magnitude < 250) then
											continue
										end
										return "ok"
									end

									break
								end

								return "fail"
							end

							fn46(gateway)
							return "fail"
						end

						return "fail"
					end

					return "fail"
				end
			end

			return "fail"
		end

		local function fn48(arg, position2, callback)
			local v14 = fn33()

			if v14 then
				local position = v14.Position
				local vector3 = fn41((callback() or position) - position)

				if vector3.Magnitude < 1 then
					vector3 = Vector3.new(1, 0, 0)
				end

				local n12 = position + vector3.Unit * (math.max(fn28("PortalAway", 12), 10.5) + 2)
				flag9 = true
				local now2 = os.clock()
				local exitTo

				while true do
					if not (os.clock() - now2 < 2) then
						exitTo = 1
					else
						local result2 = RunService.Heartbeat:Wait()
						local v15 = fn33()

						if v15 then
							if not ((fn41(v15.Position) - fn41(position2)).Magnitude < 150) then
								local n13 = n12 - v15.Position

								if not (n13.Magnitude < 0.5) then
									v15.CFrame = CFrame.new(v15.Position + n13.Unit * math.min(n13.Magnitude, 90 * math.min(result2, 0.1))) * v15.CFrame.Rotation
									v15.AssemblyLinearVelocity = Vector3.zero
									continue
								end

								exitTo = 1
								break
							end

							exitTo = 2
							break
						end
					end

					break
				end

				if exitTo == 1 then
					local now3 = os.clock()

					while true do
						if not (os.clock() - now3 < 0.8) then
							return "ok"
						end
						RunService.Heartbeat:Wait()
						local v15 = fn33()

						if v15 then
							v15.AssemblyLinearVelocity = Vector3.zero

							if not ((fn41(v15.Position) - fn41(position2)).Magnitude < 150) then
								if not ((v15.Position - arg).Magnitude > 350) then
									continue
								end
								return "back"
							end

							return "back"
						end

						break
					end

					return "back"
				end

				if exitTo == 2 then
					return "back"
				end
				return "back"
			end

			return "back"
		end

		local function fn49(arg, arg2, callback)
			for i = 1, math.max(fn28("PortalTries", 3), 1) do
				local v14 = fn33()
				local v15 = arg2()

				if v14 then
					if v15 then
						if callback() then
							local v16, v17 = fn44(v14.Position, v15)

							if v16 then
								if i > 1 then
									local n12 = os.clock() + 1.5

									while true do
										local v18 = fn37(arg, "C")
										local flag10 = not v18

										if v18 then
											if flag10 then
												task.wait(0.1)
												continue
											end
										elseif os.clock() < n12 then
											task.wait(0.1)
											continue
										end

										break
									end

									if not fn37(arg, "C") then
										return "back"
									end
								end

								fn40(4)
								local position = v14.Position
								fn39(true)
								local v18 = fn47(arg, v16, v17)

								if v18 == "ok" then
									v18 = fn48(v17, position, arg2)
									flag9 = false
									fn24()
								end

								fn39(false)

								if v18 ~= "ok" then
									fn29(("portal %s -> %s (lan %d)"):format(v18, v16, i))
									if v18 ~= "fail" then
										continue
									end
									return "fail"
								end

								fn29(("portal ok -> %s"):format(v16))
								return "ok"
							end

							return "none"
						end

						return "none"
					end

					return "none"
				end

				return "none"
			end

			return "back"
		end

		local function fn50(arg)
			if arg then
				if not (os.clock() < n10) then
					local v14 = fn33()

					if v14 then
						n10 = os.clock() + 0.25
						local magnitude = (arg - v14.Position).Magnitude

						if not (magnitude <= fn28("FastTPDist", 250)) then
							if not (magnitude > 40000) then
								local v15, v16 = fn36()

								if v16 then
									if v15 ~= "gravity" then
										if v15 == "portal" then
											if config.PortalTP == false then
												return
											end

											if fn28("PortalMinDist", 1500) <= magnitude and os.clock() - n11 > 1 and fn37(v16, "C") and fn44(v14.Position, arg) then
												return v15, v16
											end
										end
									elseif config.GravTP ~= false then
										if fn37(v16, "F") then
											return v15, v16
										end

										if v15 == "portal" then
											if config.PortalTP == false then
												return
											end

											if fn28("PortalMinDist", 1500) <= magnitude and os.clock() - n11 > 1 and fn37(v16, "C") and fn44(v14.Position, arg) then
												return v15, v16
											end
										end
									end

									return
								end

								n10 = os.clock() + 5
								return nil
							end

							return nil
						end

						return nil
					end

					return nil
				end

				return nil
			end

			return nil
		end

		local tbl18
		n9 = 477606829

		return {
			ready = function(arg)
				local v14, v15 = fn50(arg)
				if v14 then
					tbl18 = { v14, v15 }
					return true
				end
				return false
			end,
			run = function(arg, arg2)
				local v14, v15

				if tbl18 then
					v14 = tbl18[1]
					v15 = tbl18[2]
					tbl18 = nil
				else
					v14, v15 = fn50(arg())
				end

				if v14 and v15.Parent then
					fn29(v14 .. " -> trai")
					local v16 = pcall
					local v17

					if v14 ~= "gravity" then
						v17 = fn49
					else
						v17 = fn43
					end

					local v18, str3 = v16(v17, v15, arg, arg2)
					fn31("F")
					fn39(false)
					flag9 = false
					fn24()

					if not v18 then
						warn("[Finder] fast tp: " .. tostring(str3))
						str3 = "fail"
					end

					if v14 ~= "gravity" then
						local now2 = os.clock()
						local PortalRetry

						if str3 ~= "ok" then
							if str3 ~= "none" then
								PortalRetry = fn28("PortalRetry", 20)
							else
								PortalRetry = 5
							end
						else
							PortalRetry = 0.3
						end

						n10 = now2 + PortalRetry
					else
						local now2 = os.clock()
						local n12

						if str3 ~= true then
							n12 = 4
						else
							n12 = 0.5
						end

						n10 = now2 + n12
					end

					local v19, v20, v21 = fn17()

					if v20 then
						v20.AssemblyLinearVelocity = Vector3.zero
					end

					if v21 then
						pcall(v21.UnequipTools, v21)
					end
				end
			end,
		}
	end

	local v13 = fn27()

	local function fn28(arg)
		local function fn29()
			local v14 = fn15(arg)
			if v14 then
				return v14.Position
			end
			return v14
		end

		local function fn30()
			local autoFind = flag8

			if flag8 then
				autoFind = config.AutoFind

				if autoFind then
					autoFind = arg.Parent == workspace
					if autoFind then
						return fn15(arg) ~= nil
					end
				end
			end

			return autoFind
		end

		if fn30() then
			fn26(fn29(), fn30)

			while true do
				if fn30() then
					v13.run(fn29, fn30)

					if fn30() then
						local flag10 = false

						if fn25(fn29, 4, function()
							if fn30() then
								if v13.ready(fn29()) then
									flag10 = true
									return false
								end
								return true
							end

							return false
						end) then
							return true
						end

						if not flag10 then
							return false
						end
						continue
					end

					return false
				end

				break
			end

			return false
		end

		return false
	end

	local function fn29(arg)
		local tbl15 = {}
		local v14 = fn13(arg)

		for _, item in ipairs(fn19()) do
			tbl15[item] = true
		end

		if fn28(arg) then
			local v15, v16 = fn17()
			local v17 = fn15(arg)

			if v16 then
				if v17 then
					v16.CFrame = v17.CFrame
				end

				if v17 and firetouchinterest then
					pcall(firetouchinterest, v16, v17, 0)
					pcall(firetouchinterest, v16, v17, 1)
				end
			end

			for i = 1, 15 do
				task.wait(0.1)

				for _, item in ipairs(fn19()) do
					if tbl15[item] then
						continue
					end
					fruitsCollected += 1
					fn3()
					fn12("Fruit Collected", v14, fn14(v14) or "apple")
					return
				end
			end

			tbl10[arg] = os.clock() + 30
		end
	end

	task.spawn(function()
		while flag8 do
			local autoFind = config.AutoFind
			local v14

			if autoFind then
				autoFind = fn18(fn16(), true)
				v14 = autoFind or nil
			else
				v14 = nil
			end

			v12 = v14

			if autoFind then
				local ok3, result2 = pcall(fn29, autoFind)

				if not ok3 then
					warn("[Finder] " .. tostring(result2))
					flag9 = false
					fn24()
					tbl10[autoFind] = os.clock() + 10
				end

				v12 = nil
			end

			task.wait(0.3)
		end
	end)

	task.spawn(function()
		while flag8 do
			if config.Store then
				pcall(function()
					local exitTo

					for _, item in ipairs(fn19()) do
						if flag8 and config.Store then
							local name = item.Name

							if item.Parent and fn20(name) then
								local str3 = name:gsub(" Fruit$", "")
								local v14 = fn21(name)
								fn23("StoreFruit", item:GetAttribute("OriginalName") or str3 .. "-" .. str3, item)
								local now2 = os.clock()

								while true do
									if not (os.clock() - now2 < 1.5) then
										exitTo = 1
										break
									end
									task.wait(0.15)
									if not (fn21(name) < v14) then
										continue
									end
									task.wait(0.4)

									if fn21(name) < v14 then
										tbl11[name] = nil
										fn12("Fruit Stored", name, fn14(name) or "package")
										exitTo = 2
										break
									end

									exitTo = 1
									break
								end

								if exitTo == 2 then
									continue
								end
								local tbl15 = tbl11[name] or { n = 0 }
								local n10 = tbl15.n
								local now3 = os.clock()
								tbl15.n = n10 + 1
								tbl15.at = now3
								tbl11[name] = tbl15
								if not (n7 <= tbl15.n) then
									continue
								end
								print(("[Finder] can't store %s (already in storage / storage full) -> skip, keep hopping"):format(name))
								fn12("Can't Store", name .. " already in storage", fn14(name) or "package")
								continue
							end

							continue
						end

						return
					end
				end)
			end

			task.wait(1)
		end
	end)

	local BannerClient
	local Spinner
	local now2 = os.clock()
	local flag10 = false
	local n10 = 0

	task.spawn(function()
		pcall(function()
			BannerClient = require(ReplicatedStorage.Controllers.BannerClient)
		end)

		pcall(function()
			Spinner = require(ReplicatedStorage.Controllers.UI.Spinner)
		end)
	end)

	local function fn30()
		local spinnerWindow = localPlayer.PlayerGui:FindFirstChild("SpinnerWindow")

		if spinnerWindow and spinnerWindow.Enabled then
			local ok3, result2 = pcall(function()
				return spinnerWindow.AboveSpinner.Navigation.CloseButton.Visible
			end)

			if ok3 and result2 and Spinner then
				pcall(Spinner.Close, Spinner)
			end

			n10 = os.clock() + 3
			return 1
		end

		if ReplicatedStorage:FindFirstChild("Modules") then
			local net = ReplicatedStorage.Modules:FindFirstChild("Net")

			if net then
				local rfGachaNetworkRF = net:FindFirstChild("RF/GachaNetworkRF")

				if rfGachaNetworkRF then
					local ok3, result2 = pcall(function()
						return BannerClient.TryGetBannerItemIfActiveAsync()
					end)

					local boxName

					if ok3 and type(result2) == "table" then
						boxName = result2.BoxName or "ZiolesGacha"
					else
						boxName = "ZiolesGacha"
					end

					local ok4, result3 = pcall(rfGachaNetworkRF.InvokeServer, rfGachaNetworkRF, { SpokeNPC = "Blox Fruit Gacha", Context = "Check", BoxName = boxName })

					if ok4 then
						if type(result3) ~= "table" then
							return 5
						end

						if result3.RequirementsMet then
							n10 = os.clock() + 8
							local tbl15 = {}

							for _, item in ipairs(fn19()) do
								tbl15[item] = true
							end

							pcall(rfGachaNetworkRF.InvokeServer, rfGachaNetworkRF, { Context = "Purchase", BoxName = boxName })

							task.spawn(function()
								local now3 = os.clock()
								local name

								while not name and os.clock() - now3 < 8 do
									task.wait(0.25)

									for _, item in ipairs(fn19()) do
										if not tbl15[item] then
											name = item.Name
										end
									end
								end

								local str3, str4

								if name then
									str3 = name
									str4 = fn14(name) or "dices"
								else
									str3 = "Rolled at Blox Fruit Gacha"
									str4 = "dices"
									fn12("Random Fruit", str3, str4)
									return
								end

								fn12("Random Fruit", str3, str4)
							end)

							return 1
						end

						flag10 = true
						return 30
					end

					return 5
				end
			end
		end

		return 5
	end

	task.spawn(function()
		local n11 = 0

		while flag8 do
			if config.Random and n11 <= os.clock() then
				local ok3, result2 = pcall(fn30)
				local now3 = os.clock()

				if ok3 then
					result2 = result2 or 5
				else
					result2 = 5
					n11 = now3 + result2
					task.wait(0.5)
					continue
				end

				n11 = now3 + result2
			end

			task.wait(0.5)
		end
	end)

	local flag11 = false
	local flag12 = false
	local v14

	local connection2 = TeleportService.TeleportInitFailed:Connect(function(arg, arg2, arg3)
		if arg ~= localPlayer then
			return
		end
		local str3 = tostring(arg3 or arg2)
		flag11 = true
		v14 = str3
	end)

	local str3
	local str4

	local function fn31()
		local v15 = request
		local request_

		if v15 then
			request_ = v15
		else
			local v16 = http_request

			if v16 then
				request_ = v16
			else
				local httpRequest = HttpRequest

				if httpRequest then
					request_ = httpRequest
				elseif syn then
					local request_2 = syn.request

					if request_2 then
						request_ = request_2
					elseif http then
						request_ = http.request or fluxus and fluxus.request
					else
						request_ = fluxus and fluxus.request
					end
				elseif http then
					request_ = http.request or fluxus and fluxus.request
				else
					request_ = fluxus and fluxus.request
				end
			end
		end

		local list = {}

		pcall(function()
			local str5 = "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100"
			local format = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&excludeFullGames=true&limit=100").format
			local placeId = game.PlaceId
			local n11 = math.random(2)
			local url = format(str5, placeId, n11 == 1 and "Asc" or "Desc")
			local body
			local result2, exitTo

			if request_ then
				local ok3
				ok3, result2 = pcall(request_, { Url = url, Method = "GET" })
				body = nil

				if ok3 then
					local flag13 = type(result2) == "table"

					if n11 == n11 then
						body = nil

						if flag13 then
							body = result2.Body or result2.body
						end

						exitTo = 1
					else
						exitTo = 2
						body = result2
						exitTo = 4
					end
				else
					exitTo = 1
				end
			else
				exitTo = 1
			end

			if exitTo == 1 then
				if body then
					exitTo = 3
				else
					local ok3

					ok3, result2 = pcall(function()
						return game:HttpGet(url)
					end)

					if ok3 then
						exitTo = 2
						body = result2
					end

					exitTo = 4
				end
			end

			local ok3, result3 = pcall(HttpService.JSONDecode, HttpService, body or "")
			local v16 = ipairs
			local data

			if ok3 and type(result3) == "table" then
				if type(result3.data) == "table" then
					data = result3.data or {}
				else
					data = {}
				end
			else
				data = {}
			end

			for _, value in v16(data) do
				if type(value.id) ~= "string" or value.id == game.JobId then
					continue
				end

				if type(value.playing) ~= "number" then
					list[#list + 1] = value.id
					continue
				end

				if type(value.maxPlayers) ~= "number" then
					list[#list + 1] = value.id
					continue
				end

				if value.maxPlayers <= value.playing then
					continue
				end
				list[#list + 1] = value.id
			end
		end)

		if #list == 0 then
			local serverBrowser = ReplicatedStorage:FindFirstChild("__ServerBrowser")
			local n11

			if serverBrowser then
				n11 = 3
			else
				n11 = 0
			end

			for i = 1, n11 do
				local ok3, result2 = pcall(serverBrowser.InvokeServer, serverBrowser, i)

				if ok3 and type(result2) == "table" then
					for k in pairs(result2) do
						if type(k) == "string" and k ~= game.JobId then
							list[#list + 1] = k
						end
					end
				end
			end
		end

		for i = #list, 2, -1 do
			local n11 = math.random(1, i)
			list[i], list[n11] = list[n11], list[i]
		end

		local v16 = genv.LH_Pool.ids({ bucket = "fruit", seen = seen, fresh = 150, max = 2 })

		if #list == 0 then
			for _, item in ipairs(genv.LH_Pool.ids({ seen = seen })) do
				v16[#v16 + 1] = item
			end
		end

		for i = #v16, 1, -1 do
			table.insert(list, 1, v16[i])
		end

		str4 = ("%d sv, API %d"):format(#list, #v16)
		return list
	end

	local function fn32()
		local v15 = fn31()
		local tbl15 = {}

		for i = 1, math.min(#v15, 6) do
			tbl15[i] = v15[i]
		end

		return tbl15
	end

	local function fn33()
		if genv.FinderQueued then
			return
		end

		if genv.FinderAutoLoad ~= false then
			local queueOnTeleport = queue_on_teleport

			if not queueOnTeleport then
				if syn then
					queueOnTeleport = syn.queue_on_teleport or fluxus and fluxus.queue_on_teleport
				else
					queueOnTeleport = fluxus and fluxus.queue_on_teleport
				end
			end

			if queueOnTeleport then
				local finderLoader = genv.FinderLoader

				if not finderLoader and genv.FinderUrl then
					finderLoader = ("getgenv().FinderUrl=%q loadstring(game:HttpGet(%q))()"):format(genv.FinderUrl, genv.FinderUrl)
				end

				if not finderLoader then
					if isfile and isfile("AutoFinderFruit.lua") then
						finderLoader = "loadstring(readfile(\"AutoFinderFruit.lua\"))()"
					else
						finderLoader = ("getgenv().FinderUrl=%q getgenv().FinderConfig={Team=%q} loadstring(game:HttpGet(%q))()"):format("https://raw.githubusercontent.com/kairvip903/Lucious-fruit-hop/main/AutoFinderFruit", tostring(team or "Pirates"), "https://raw.githubusercontent.com/kairvip903/Lucious-fruit-hop/main/AutoFinderFruit")
					end
				end

				genv.FinderQueued = pcall(queueOnTeleport, "repeat task.wait() until game:IsLoaded() " .. finderLoader)
			end
		end
	end

	local connection3 = localPlayer.OnTeleport:Connect(function(arg)
		if arg == Enum.TeleportState.Started then
			pcall(fn33)
		end

		if arg ~= Enum.TeleportState.Failed then
			if arg ~= Enum.TeleportState.Started then
				if arg ~= Enum.TeleportState.WaitingForServer then
					if arg ~= Enum.TeleportState.InProgress then
						return
					end
					flag12 = true
					return
				end

				flag12 = true
				return
			end

			flag12 = true
			return
		end

		flag11 = true
	end)

	task.spawn(fn33)

	local function fn34()
		if flag8 then
			if config.Hop then
				if v12 then
					return false
				end

				if fn17() then
					if config.Random then
						local spinnerWindow = localPlayer.PlayerGui:FindFirstChild("SpinnerWindow")
						if spinnerWindow and spinnerWindow.Enabled then
							return false
						end

						if os.clock() < n10 then
							return false
						end

						if not flag10 and os.clock() - now2 < 30 and not flag3 then
							return false
						end
					end

					return fn18(fn16(), true) == nil
				end

				return false
			end

			return false
		end

		return false
	end

	local function fn35(arg, key)
		flag11 = false
		flag12 = false
		v14 = nil
		local ok3, result2 = pcall(arg)

		if ok3 then
			local now3 = os.clock()

			while true do
				if not (os.clock() - now3 < 4) then
					str3 = key .. ": no response"
					return false
				end

				if flag11 then
					str3 = key .. ": " .. tostring(v14 or "failed"):sub(1, 30)
					return false
				end

				if flag12 then
					break
				end
				task.wait(0.1)
			end

			local now4 = os.clock()

			while true do
				if not (os.clock() - now4 < 15) then
					str3 = key .. ": teleport hung"
					return false
				end

				if flag11 then
					break
				end
				task.wait(0.1)
			end

			str3 = key .. ": " .. tostring(v14 or "failed"):sub(1, 30)
			return false
		end

		str3 = key .. ": " .. tostring(result2):sub(1, 30)
		return false
	end

	local function fn36()
		str3 = nil
		fn33()
		local v15 = fn32()

		if #v15 ~= 0 then
			for _, item in ipairs(v15) do
				seen[item] = os.time()
			end

			recent[game.JobId] = os.time()
			fn3()

			for _, item in ipairs(v15) do
				if fn34() then
					if fn22() and not config.HopWithFruit then
						return true
					end
					local serverBrowser = ReplicatedStorage:FindFirstChild("__ServerBrowser")

					if serverBrowser then
						local function fn37()
							serverBrowser:InvokeServer("teleport", item)
						end

						if fn35(fn37, "SB") then
							return true
						end
					end

					if fn35(function()
						TeleportService:TeleportToPlaceInstance(game.PlaceId, item, localPlayer)
					end, "TP") then
						return true
					end
					continue
				end

				return true
			end

			if fn34() then
				if fn35(function()
					TeleportService:Teleport(game.PlaceId, localPlayer)
				end, "RND") then
					return true
				end
				return false
			end

			return false
		end

		str3 = "no server found " .. tostring(str4)

		return fn35(function()
			TeleportService:Teleport(game.PlaceId, localPlayer)
		end, "RND")
	end

	task.spawn(function()
		local now3
		local n11 = 0
		local count2 = 0

		while flag8 do
			if fn34() then
				if fn22() and not config.HopWithFruit then
					str = "Storing fruit..."
					now3 = nil
				else
					now3 = now3 or os.clock()
					local exitTo

					if flag3 then
						exitTo = 1
					else
						local n12 = math.max((tonumber(config.HopDelay) or 5) - (os.clock() - now3), n11 - os.clock())

						if not (n12 > 0) then
							exitTo = 1
						else
							local str5 = ("Hop in %ds"):format(math.ceil(n12))
							local str6

							if str3 then
								str6 = " (" .. str3 .. ")" or ""
							else
								str6 = ""
							end

							str = str5 .. str6
							exitTo = 2
						end
					end

					if exitTo == 1 then
						local str5 = flag3

						if flag3 then
							str5 = "Old server, hopping..."
						else
							str5 = str5 or "Hopping..."
						end

						str = str5
						local ok3, result2 = pcall(fn36)
						flag3 = false

						if not ok3 then
							str3 = tostring(result2):sub(1, 40)
						end

						local n12 = math.max(tonumber(config.HopDelay) or 5, 1)
						count2 += 1
						n11 = os.clock() + n12
						now3 = nil
					end
				end
			else
				str = nil
				now3 = nil
			end

			task.wait(0.2)
		end
	end)

	local function fn37()
		local playerGui = localPlayer:WaitForChild("PlayerGui", 15)
		local GuiService = game:GetService("GuiService")
		local VirtualInputManager = game:GetService("VirtualInputManager")

		local function fn38(arg)
			if not arg then
				return false, 271785523
			end

			local ok3, result2 = pcall(function()
				if arg:IsA("ScreenGui") then
					return arg.Enabled
				end
				local parent = arg

				if parent then
					while true do
						if parent:IsA("GuiObject") then
							if parent.Visible then
								parent = parent.Parent
								if parent then
									continue
								end
								return not parent
							end

							return false
						end

						break
					end

					parent = parent:IsA("ScreenGui") and not parent.Enabled
				end

				return not parent
			end)

			if ok3 then
				return result2 == true, 271785523
			end
			return ok3, 271785523
		end

		local function fn39()
			if playerGui then
				local v15

				for _, descendant in ipairs(playerGui:GetDescendants()) do
					if descendant.Name ~= "ChooseTeam" then
						continue
					end

					if fn38(descendant) then
						return 377575285, descendant
					end
					v15 = v15 or descendant
				end

				return 377575285, v15
			end

			return 377575285, nil
		end

		local function fn40(arg)
			local now3 = os.clock()

			while not localPlayer.Team and os.clock() - now3 < arg do
				task.wait(0.05)
			end

			return localPlayer.Team ~= nil
		end

		local function fn41()
			local v15 = table.pack(fn39())[2]

			if fn38(v15) then
				pcall(function()
					local textButton = v15.Container[team].Frame.TextButton
					textButton.Selectable = true
					GuiService.SelectedObject = textButton
					VirtualInputManager:SendKeyEvent(true, "Return", false, textButton)
					VirtualInputManager:SendKeyEvent(false, "Return", false, textButton)

					if firesignal then
						pcall(firesignal, textButton.Activated)
						pcall(firesignal, textButton.MouseButton1Click)
					end

					if getconnections then
						for _, item in ipairs({ textButton.Activated, textButton.MouseButton1Click }) do
							for _, item2 in ipairs(getconnections(item)) do
								pcall(function()
									item2.Function()
								end)
							end
						end
					end
				end)

				task.delay(0.3, function()
					pcall(function()
						GuiService.SelectedObject = nil
					end)
				end)
			end
		end

		ReplicatedStorage:WaitForChild("Remotes", 15)

		for i = 1, 20 do
			if not localPlayer.Team then
				fn23("SetTeam", team)

				if not fn40(0.5) then
					fn23("SetTeam2", team)

					if not fn40(0.5) then
						if not fn38(table.pack(fn39())[2]) then
							continue
						end
						fn41()
						if not fn40(0.8) then
							continue
						end
					end
				end
			end

			break
		end

		if localPlayer.Team then
			task.wait(0.5)
			local v15 = table.pack(fn39())[2]

			if fn38(v15) then
				pcall(function()
					v15.Visible = false
				end)
			end
		end

		pcall(function()
			GuiService.SelectedObject = nil
		end)
	end

	task.spawn(function()
		while flag8 do
			if localPlayer.Team then
				team = localPlayer.Team.Name
			elseif config.Team ~= false then
				pcall(fn37)
			end

			local wait_ = task.wait
			local n11

			if localPlayer.Team then
				n11 = 2
			else
				n11 = 0.5
			end

			wait_(n11)
		end
	end)

	task.spawn(function()
		while flag8 do
			fn3()
			task.wait(5)
		end
	end)

	local Folder = fn4("Folder", { Name = "LuciousFruitEsp", Parent = ScreenGui.Parent })
	local tbl15 = {}

	local function fn38(k)
		local v15 = tbl15[k]

		if v15 then
			v15.gui:Destroy()
			v15.hl:Destroy()
			tbl15[k] = nil
		end
	end

	local function fn39(list)
		local tbl16 = {}
		local v15, v16 = fn17()

		if config.ESP then
			for _, item in ipairs(list) do
				local adornee = fn15(item)
				tbl16[item] = true
				local tbl17 = tbl15[item]

				if not tbl17 then
					local BillboardGui = fn4("BillboardGui", {
						Adornee = adornee,
						AlwaysOnTop = true,
						Size = UDim2.new(0, 200, 0, 34),
						StudsOffset = Vector3.new(0, 3, 0),
						Parent = Folder,
					})

					tbl17 = {
						gui = BillboardGui,
						text = fn4("TextLabel", {
							Size = UDim2.new(1, 0, 1, 0),
							BackgroundTransparency = 1,
							Font = Enum.Font.GothamBold,
							TextSize = 12,
							TextColor3 = color,
							TextStrokeTransparency = 0.3,
							Parent = BillboardGui,
						}),
						hl = fn4("Highlight", {
							Adornee = item,
							FillTransparency = 1,
							OutlineColor = color,
							DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
							Parent = Folder,
						}),
					}

					tbl15[item] = tbl17
				end

				tbl17.gui.Adornee = adornee
				local n11 = v16 and math.floor((adornee.Position - v16.Position).Magnitude)
				local text = tbl17.text
				local v17 = fn13(item)
				local str5

				if n11 then
					str5 = "\n" .. n11 .. "m" or ""
				else
					str5 = ""
					text.Text = v17 .. str5
					continue
				end

				text.Text = v17 .. str5
			end
		end

		for k in pairs(tbl15) do
			if not tbl16[k] then
				fn38(k)
			end
		end
	end

	task.spawn(function()
		while flag8 and ScreenGui.Parent do
			local ok3, result2 = pcall(function()
				local v15 = fn16()
				fn39(v15)
				local v16

				if v12 and v12.Parent == workspace then
					v16 = v12 or fn18(v15)
				else
					v16 = fn18(v15)
				end

				local v17 = fn15(v16)
				local v18
				v18, v18 = fn17()

				if str then
					str2 = str
				elseif #v15 ~= 0 then
					if config.AutoFind then
						str2 = "Searching"
					else
						str2 = "Auto pickup off"
					end
				else
					str2 = "No fruit on map"
				end

				local tbl16 = { enabled = true, state = str2, hunting = v12 ~= nil }
				local v19

				if v16 then
					v19 = fn13(v16) or nil
				else
					v19 = nil
				end

				tbl16.fruit = v19
				local dist

				if v17 and v18 then
					dist = math.floor((v17.Position - v18.Position).Magnitude) or nil
				else
					dist = nil
					tbl16.dist = dist
					tbl16.onMap = #v15
					tbl16.elapsed = os.time() - now
					tbl16.fruitsCollected = fruitsCollected
					fn11(tbl16)
					return
				end

				tbl16.dist = dist
				tbl16.onMap = #v15
				tbl16.elapsed = os.time() - now
				tbl16.fruitsCollected = fruitsCollected
				fn11(tbl16)
			end)

			if not ok3 then
				warn("[Finder HUD] " .. tostring(result2))
			end

			task.wait(0.5)
		end
	end)

	local tbl16 = { Url = "http://163.61.183.164:8080", Key = "tuan2k11" }

	local tbl17 = {
		mir = "http://163.61.183.164:8091/wh/mirage/m21SQVQxPysbUhKzu11wfrEl",
		kit = "http://163.61.183.164:8091/wh/kitsune/m21SQVQxPysbUhKzu11wfrEl",
		fm = "http://163.61.183.164:8091/wh/fullmoon/m21SQVQxPysbUhKzu11wfrEl",
		fr = "http://163.61.183.164:8091/wh/fruit/m21SQVQxPysbUhKzu11wfrEl",
	}

	local tbl18 = { mir = "mirage", kit = "kitsune", fm = "fullmoon", fr = "fruit" }
	local tbl19 = { mir = "Mirage Island", kit = "Kitsune Island", fm = "Full Moon", fr = "Ground Fruit" }
	local tbl20 = { mir = 4172277, kit = 16742912, fm = 15132410, fr = 16763904 }
	local request_

	if syn then
		request_ = syn.request or http_request or request
	else
		request_ = http_request or request
	end

	local function fn40(url, arg, arg2)
		if arg2 then
			pcall(genv.LH_Pool.raw, "POST", url:gsub("^https?://[^/]+", ""), arg)
			return
		end

		if request_ then
			pcall(request_, {
				Url = url,
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode(arg),
			})
		end
	end

	local str5 = "NIGHTHUB"

	local function fn41(jobId)
		local str6 = tostring(jobId):gsub("%-", ""):lower()
		local str7

		if #str6 ~= 32 then
			str7 = tostring(jobId)
		elseif str6:match("^%x+$") then
			local tbl21 = {}

			for i = 1, 32, 2 do
				tbl21[#tbl21 + 1] = string.char(tonumber(str6:sub(i, i + 1), 16))
			end

			str7 = table.concat(tbl21)
		else
			str7 = tostring(jobId)
		end

		local n11 = #str7
		local n12 = 48

		if n11 + 2 > 48 then
			n12 = math.ceil((n11 + 2) / 3) * 3
		end

		local tbl21 = { 76, n11 }
		local n13 = 0

		for i = 1, n11 do
			local v15 = str7:byte(i)
			tbl21[2 + i] = bit32.bxor(v15, ("NIGHTHUB"):byte((i - 1) % #str5 + 1))
			n13 = (n13 + v15) % 256
		end

		for i = n11 + 3, n12 do
			tbl21[i] = bit32.bxor((n13 + i * 31) % 256, ("NIGHTHUB"):byte((i - 1) % #str5 + 1))
		end

		local tbl22 = {}
		local n14 = 0
		local n15 = 0

		for i = 1, n12 do
			local v15 = bit32.bor(bit32.lshift(n14, 8), tbl21[i])
			n15 += 8

			if n15 >= 6 then
				repeat
					n15 -= 6
					local v16 = bit32.band(bit32.rshift(v15, n15), 63)
					tbl22[#tbl22 + 1] = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"):sub(v16 + 1, v16 + 1)
				until not (n15 >= 6)
			end

			n14 = bit32.band(v15, bit32.lshift(1, n15) - 1)
		end

		if n15 > 0 then
			local v15 = bit32.band(bit32.lshift(n14, 6 - n15), 63)
			tbl22[#tbl22 + 1] = ("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"):sub(v15 + 1, v15 + 1)
		end

		return "LUCIOUSHUB|" .. table.concat(tbl22)
	end

	local function deepCopy(value, value2)
		if request_ then
			local str6 = tostring(game.JobId)
			local str7

			if value2 then
				str7 = "_" .. tostring(value2) or ""
			else
				str7 = ""
			end

			local str8 = str6 .. str7
			local v15 = pcall
			local tbl21 = {}
			local url = tbl16.Url
			local v16 = HttpService:UrlEncode(value .. ":" .. str8)
			local n11

			if value == "fr" then
				n11 = 600
			else
				n11 = 3600
			end

			tbl21.Url = url .. "/claim?id=" .. v16 .. "&ttl=" .. n11
			tbl21.Method = "GET"
			tbl21.Headers = { ["x-key"] = tbl16.Key }
			local v17, v18 = v15(request_, tbl21)
			local statusCode

			if v17 and type(v18) == "table" then
				statusCode = v18.StatusCode

				if statusCode then
					if statusCode == 200 then
						return true
					end
				else
					statusCode = v18.status_code

					if statusCode then
						if statusCode == 200 then
							return true
						end
					else
						statusCode = 0
					end
				end
			else
				statusCode = 0
			end

			if statusCode == 409 then
				return false
			end
		end

		local str6 = "LH_WH_" .. value
		local jobId = game.JobId

		pcall(function()
			localPlayer:SetAttribute(str6, jobId)
		end)

		task.wait(3)

		for _, player in ipairs(Players:GetPlayers()) do
			local ok3, result2 = pcall(function()
				return player:GetAttribute(str6)
			end)

			if ok3 and result2 == jobId and player.UserId < localPlayer.UserId then
				return false
			end
		end

		return true
	end

	local function fn42(arg, value)
		local players = #Players:GetPlayers()
		local max

		if not (Players.MaxPlayers > 0) then
			max = 12
		else
			max = Players.MaxPlayers or 12
		end

		local spawn = task.spawn
		local v15 = fn40
		local str6 = tbl16.Url .. "/report"
		local tbl21 = { key = tbl18[arg] or arg, job = tostring(game.JobId) }
		tbl21.place = tostring(game.PlaceId)
		tbl21.players = players
		tbl21.max = max
		spawn(fn40, str6, tbl21, true)

		task.spawn(function()
			local v16 = ({ mir = "LH_MirageSentAt", kit = "LH_KitsuneSentAt", fm = "LH_FullMoonSentAt" })[arg]
			local tbl22

			if v16 then
				if type(_G[v16]) ~= "table" then
					tbl22 = {}
				else
					tbl22 = _G[v16] or {}
				end

				_G[v16] = tbl22
				if tbl22[game.JobId] and os.time() - tbl22[game.JobId] < 3600 then
					return
				end
			else
				tbl22 = v16
			end

			if deepCopy(arg, value) then
				if tbl22 then
					tbl22[game.JobId] = os.time()
				end

				local v17 = fn41(game.JobId)

				local list = {
					{ name = "Players", value = players .. "/" .. max, inline = true },
					{ name = "Place", value = tostring(game.PlaceId), inline = true },
					{ name = "Job Id PC Copy", value = "```\n" .. v17 .. "\n```", inline = false },
					{ name = "Job Id Mobile Copy", value = "`" .. v17 .. "`", inline = false },
				}

				if value then
					table.insert(list, 1, { name = "Fruit", value = value, inline = true })
				end

				fn40(tbl17[arg], {
					embeds = {
						{
							title = tbl19[arg],
							color = tbl20[arg],
							fields = list,
							timestamp = DateTime.now():ToIsoDate(),
						},
					},
				})
			end
		end)
	end

	local function fn43(arg)
		if arg ~= "mir" and arg ~= "kit" then
			local v15 = ipairs
			local Lighting = game:GetService("Lighting")

			for _, child in v15(Lighting:GetChildren()) do
				if child:IsA("Sky") then
					local match = tostring(child.MoonTextureId):match("(%d+)$")

					if match ~= "9709149431" then
						if match ~= "117414907732689" then
							continue
						end
						return true
					end

					return true
				end
			end

			return false
		end

		local map = workspace:FindFirstChild("Map")
		local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
		local flag13

		if worldOrigin then
			worldOrigin = worldOrigin:FindFirstChild("Locations")

			if arg ~= "mir" then
				map = map and (map:FindFirstChild("KitsuneIsland") or map:FindFirstChild("Kitsune Island"))
				flag13 = map ~= nil
				if flag13 then
					return flag13
				end
				worldOrigin = worldOrigin and worldOrigin:FindFirstChild("Kitsune Island")
				return worldOrigin ~= nil
			end
		elseif arg ~= "mir" then
			map = map and (map:FindFirstChild("KitsuneIsland") or map:FindFirstChild("Kitsune Island"))
			flag13 = map ~= nil
			if flag13 then
				return flag13
			end
			return worldOrigin ~= nil
		end

		local flag14 = (map and (map:FindFirstChild("MysticIsland") or map:FindFirstChild("Mirage Island"))) ~= nil
		if flag14 then
			return flag14
		end
		return (worldOrigin and (worldOrigin:FindFirstChild("Mirage Island") or worldOrigin:FindFirstChild("Mystic Island"))) ~= nil
	end

	task.spawn(function()
		local tbl21 = {}

		while flag8 do
			for k in pairs(tbl21) do
				if typeof(k) == "Instance" and not k.Parent then
					tbl21[k] = nil
				end
			end

			for k in pairs(tbl10) do
				if not k.Parent then
					tbl10[k] = nil
				end
			end

			for _, item in ipairs({ "mir", "kit", "fm" }) do
				local ok3, result2 = pcall(fn43, item)

				if ok3 then
					if result2 then
						if not tbl21[item] then
							tbl21[item] = true
							fn42(item)
						end
					else
						tbl21[item] = nil
					end
				end
			end

			pcall(function()
				local tbl22 = {}

				for _, item in ipairs(fn16()) do
					if not tbl21[item] then
						tbl21[item] = true
						local v15 = fn13(item)
						tbl22[#tbl22 + 1] = v15
						fn42("fr", v15)
					end
				end

				if not (#tbl22 > 0) then
					return
				end
				local str6 = table.concat(tbl22, ", ")
				fn12("Fruit Spawned", str6, fn14(str6) or "apple")
			end)

			task.wait(3)
		end
	end)

	task.spawn(function()
		while flag8 do
			task.wait(90)
		end
	end)

	genv.LuciousHud = {
		setOpen = setOpen,
		config = config,
		destroy = function()
			flag8 = false
			flag9 = false
			genv.LuciousHudUnload = nil
			flag2 = false
			connection:Disconnect()
			connection2:Disconnect()
			connection3:Disconnect()

			for _, item in ipairs(tbl3) do
				pcall(function()
					item:Disconnect()
				end)
			end

			table.clear(tbl3)
			fn24()

			pcall(function()
				Folder:Destroy()
			end)

			pcall(function()
				ScreenGui:Destroy()
			end)
		end,
	}

	genv.LuciousHudUnload = function()
		local luciousHud = genv.LuciousHud

		if luciousHud then
			luciousHud.destroy()
		end

		genv.LuciousHud = nil
		genv.LuciousHudUnload = nil
	end
end
