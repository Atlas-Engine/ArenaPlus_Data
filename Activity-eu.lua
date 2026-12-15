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
	built = 1797368428,
	builtText = "2026-12-15 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Enjoybro|shekzeer"] = { 3, 5, -28, 47 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 51 },
			["Seera|shekzeer"] = { 3, 5, 26, 47 },
			["Madaurmada|shekzeer"] = { 5, 1, 9, 47 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 47 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 47 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 25, 47 },
			["Sumtinrother|shekzeer"] = { 2, 1, 25, 47 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 47 },
			["Brazqrx|shekzeer"] = { 1, 1, -8, 47 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 51 },
			["Enjoybro|shekzeer"] = { 3, 5, -28, 47 },
			["Seera|shekzeer"] = { 3, 5, 26, 47 },
			["Brazqrx|shekzeer"] = { 2, 5, -37, 47 },
			["Ivonsa|garalon"] = { 2, 5, -12, 162 },
			["Madaurmada|shekzeer"] = { 5, 1, 9, 47 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 47 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 47 },
			["Taillung|shekzeer"] = { 3, 1, 0, 106 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 25, 47 },
			["Sumtinrother|shekzeer"] = { 2, 1, 25, 47 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 47 },
			["Satåna|shekzeer"] = { 2, 0, 6, 102 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 102 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 47 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 51 },
			["Brazqrx|shekzeer"] = { 2, 8, -78, 47 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 47 },
			["Enjoybro|shekzeer"] = { 3, 5, -28, 47 },
			["Seera|shekzeer"] = { 3, 5, 26, 47 },
			["Ivonsa|garalon"] = { 2, 5, -12, 162 },
			["Madaurmada|shekzeer"] = { 5, 1, 9, 47 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 47 },
			["Taillung|shekzeer"] = { 3, 1, 0, 106 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 237 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 25, 47 },
			["Sumtinrother|shekzeer"] = { 2, 1, 25, 47 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 47 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 238 },
			["Satåna|shekzeer"] = { 2, 0, 6, 102 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 102 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 47 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 51 },
			["Brazqrx|shekzeer"] = { 3, 10, -72, 47 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 47 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 47 },
			["Enjoybro|shekzeer"] = { 3, 5, -28, 47 },
			["Seera|shekzeer"] = { 3, 5, 26, 47 },
			["Ivonsa|garalon"] = { 2, 5, -12, 162 },
			["Madaurmada|shekzeer"] = { 6, 1, 16, 47 },
			["Savexx|shekzeer"] = { 1, 5, -18, 503 },
			["Taillung|shekzeer"] = { 3, 1, 0, 106 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 237 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 25, 47 },
			["Sofear|everlook"] = { 0, 3, -22, 508 },
			["Sumtinrother|shekzeer"] = { 2, 1, 25, 47 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 47 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 238 },
			["Satåna|shekzeer"] = { 2, 0, 6, 102 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 102 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 47 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 17, 8, -4, 47 },
			["Brazqrx|shekzeer"] = { 6, 15, -97, 47 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 1307 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1307 },
			["Jakamaestro|shekzeer"] = { 9, 7, -29, 47 },
			["Challedge|garalon"] = { 7, 8, 28, 1360 },
			["Elimia|garalon"] = { 7, 8, 28, 1357 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 51 },
			["Savexx|shekzeer"] = { 5, 9, 8, 503 },
			["Biggestegoeu|shekzeer"] = { 13, 0, 76, 1232 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 1287 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 1127 },
			["Yhwatch|shekzeer"] = { 11, 1, 43, 1222 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 1180 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 1185 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 47 },
			["Sofear|everlook"] = { 4, 5, 18, 508 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 47 },
			["Enjoybro|shekzeer"] = { 3, 5, -28, 47 },
			["Seera|shekzeer"] = { 3, 5, 26, 47 },
			["Ivonsa|garalon"] = { 2, 5, -12, 162 },
			["Commitment|shekzeer"] = { 2, 4, -23, 1393 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 1203 },
			["Lîllyputaner|everlook"] = { 2, 4, -18, 1367 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 1226 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1425 },
			["Aereus|shekzeer"] = { 4, 0, 27, 1204 },
			["Satåna|shekzeer"] = { 3, 1, -10, 102 },
			["Taillung|shekzeer"] = { 3, 1, 0, 106 },
			["Vêrcêttîx|shekzeer"] = { 3, 1, -9, 102 },
			["Цианидвектор|flamegor"] = { 3, 1, 48, 238 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 237 },
			["Rainbôwrider|shekzeer"] = { 2, 1, 25, 47 },
			["Rodnichek|shekzeer"] = { 1, 2, 17, 1411 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1312 },
			["Sumtinrother|shekzeer"] = { 2, 1, 25, 47 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1307 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 47 },
			["Pippilotta|shekzeer"] = { 0, 2, -13, 1394 },
			["Rp|shekzeer"] = { 0, 2, -7, 1424 },
			["Kream|shekzeer"] = { 0, 1, -4, 1194 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 1288 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 1290 },
			["Thepríest|mirage-raceway"] = { 1, 0, 12, 1425 },
		},
	},
}

