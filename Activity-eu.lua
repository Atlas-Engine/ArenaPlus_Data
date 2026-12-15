-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797372024,
	builtText = "2026-12-15 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 6, 5, -8, 7 },
			["Enjoybro|shekzeer"] = { 6, 5, -8, 5 },
			["Rainbôwrider|shekzeer"] = { 2, 5, -12, 37 },
			["Sumtinrother|shekzeer"] = { 2, 5, -12, 36 },
			["Commitment|shekzeer"] = { 0, 2, -36, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Enjoybro|shekzeer"] = { 9, 10, -36, 5 },
			["Brazqrx|shekzeer"] = { 8, 10, -45, 7 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 37 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 36 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 111 },
			["Seera|shekzeer"] = { 3, 5, 26, 107 },
			["Madaurmada|shekzeer"] = { 5, 1, 9, 107 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 107 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 107 },
			["Taillung|shekzeer"] = { 3, 1, 0, 166 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 107 },
			["Commitment|shekzeer"] = { 0, 2, -36, 42 },
			["Satåna|shekzeer"] = { 2, 0, 6, 162 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 162 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 13, -86, 7 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 5 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 111 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 37 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 36 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 107 },
			["Seera|shekzeer"] = { 3, 5, 26, 107 },
			["Ivonsa|garalon"] = { 2, 5, -12, 222 },
			["Madaurmada|shekzeer"] = { 5, 1, 9, 107 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 107 },
			["Taillung|shekzeer"] = { 3, 1, 0, 166 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 297 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 107 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 298 },
			["Commitment|shekzeer"] = { 0, 2, -36, 42 },
			["Satåna|shekzeer"] = { 2, 0, 6, 162 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 162 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 107 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 9, 15, -80, 7 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 5 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 111 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 37 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 36 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 107 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 107 },
			["Seera|shekzeer"] = { 3, 5, 26, 107 },
			["Ivonsa|garalon"] = { 2, 5, -12, 222 },
			["Madaurmada|shekzeer"] = { 6, 1, 16, 107 },
			["Savexx|shekzeer"] = { 1, 5, -18, 563 },
			["Taillung|shekzeer"] = { 3, 1, 0, 166 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 297 },
			["Sofear|everlook"] = { 0, 3, -22, 567 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 107 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 298 },
			["Commitment|shekzeer"] = { 0, 2, -36, 42 },
			["Satåna|shekzeer"] = { 2, 0, 6, 162 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 162 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 107 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 12, 20, -105, 7 },
			["Madaurmada|shekzeer"] = { 17, 8, -4, 107 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 5 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1367 },
			["Jakamaestro|shekzeer"] = { 9, 7, -29, 107 },
			["Challedge|garalon"] = { 7, 8, 28, 1420 },
			["Elimia|garalon"] = { 7, 8, 28, 1417 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 111 },
			["Savexx|shekzeer"] = { 5, 9, 8, 563 },
			["Biggestegoeu|shekzeer"] = { 13, 0, 76, 1292 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 1347 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 1187 },
			["Yhwatch|shekzeer"] = { 11, 0, 59, 1282 },
			["Andysgone|shekzeer"] = { 4, 6, -1, 1367 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 37 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 36 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 1240 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 1245 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 107 },
			["Sofear|everlook"] = { 4, 5, 18, 567 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 107 },
			["Seera|shekzeer"] = { 3, 5, 26, 107 },
			["Ivonsa|garalon"] = { 2, 5, -12, 222 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 1263 },
			["Lîllyputaner|everlook"] = { 2, 4, -18, 1427 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 1286 },
			["Aereus|shekzeer"] = { 4, 0, 27, 1264 },
			["Satåna|shekzeer"] = { 3, 1, -10, 162 },
			["Taillung|shekzeer"] = { 3, 1, 0, 166 },
			["Vêrcêttîx|shekzeer"] = { 3, 1, -9, 162 },
			["Цианидвектор|flamegor"] = { 3, 1, 48, 298 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 297 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1372 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1367 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 107 },
			["Commitment|shekzeer"] = { 0, 2, -36, 42 },
			["Kream|shekzeer"] = { 0, 1, -4, 1254 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 1348 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 1350 },
		},
	},
}

