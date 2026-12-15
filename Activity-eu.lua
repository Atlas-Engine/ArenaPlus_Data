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
	built = 1797375632,
	builtText = "2026-12-15 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Sofear|everlook"] = { 5, 8, -20, 39 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 57 },
			["Zok|shekzeer"] = { 1, 0, 8, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Enjoybro|shekzeer"] = { 9, 10, -36, 65 },
			["Brazqrx|shekzeer"] = { 7, 6, -16, 68 },
			["Sofear|everlook"] = { 5, 8, -20, 39 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 97 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 97 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 171 },
			["Seera|shekzeer"] = { 3, 5, 26, 168 },
			["Madaurmada|shekzeer"] = { 5, 1, 9, 168 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 168 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 168 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 168 },
			["Commitment|shekzeer"] = { 0, 2, -36, 102 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 168 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 57 },
			["Zok|shekzeer"] = { 1, 0, 8, 58 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 13, -86, 68 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 65 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 171 },
			["Sofear|everlook"] = { 5, 8, -20, 39 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 97 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 97 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 168 },
			["Seera|shekzeer"] = { 3, 5, 26, 168 },
			["Ivonsa|garalon"] = { 2, 5, -12, 282 },
			["Madaurmada|shekzeer"] = { 5, 1, 9, 168 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 168 },
			["Taillung|shekzeer"] = { 3, 1, 0, 226 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 357 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 168 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 358 },
			["Commitment|shekzeer"] = { 0, 2, -36, 102 },
			["Satåna|shekzeer"] = { 2, 0, 6, 222 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 222 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 168 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 57 },
			["Zok|shekzeer"] = { 1, 0, 8, 58 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 9, 15, -80, 68 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 65 },
			["Sofear|everlook"] = { 5, 11, -42, 39 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 171 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 97 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 97 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 168 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 168 },
			["Seera|shekzeer"] = { 3, 5, 26, 168 },
			["Ivonsa|garalon"] = { 2, 5, -12, 282 },
			["Madaurmada|shekzeer"] = { 6, 1, 16, 168 },
			["Savexx|shekzeer"] = { 1, 5, -18, 623 },
			["Taillung|shekzeer"] = { 3, 1, 0, 226 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 357 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 168 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 358 },
			["Commitment|shekzeer"] = { 0, 2, -36, 102 },
			["Satåna|shekzeer"] = { 2, 0, 6, 222 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 222 },
			["Jakamaestro|shekzeer"] = { 0, 1, -5, 168 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 57 },
			["Zok|shekzeer"] = { 1, 0, 8, 58 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 17, 8, -4, 168 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 68 },
			["Sofear|everlook"] = { 9, 13, -2, 39 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 65 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1428 },
			["Jakamaestro|shekzeer"] = { 9, 7, -29, 168 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 171 },
			["Savexx|shekzeer"] = { 5, 9, 8, 623 },
			["Biggestegoeu|shekzeer"] = { 13, 0, 76, 1352 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 1407 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 1248 },
			["Andysgone|shekzeer"] = { 4, 6, -1, 1428 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 97 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 97 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 1300 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 1305 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 168 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 168 },
			["Seera|shekzeer"] = { 3, 5, 26, 168 },
			["Ivonsa|garalon"] = { 2, 5, -12, 282 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 1323 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 1346 },
			["Aereus|shekzeer"] = { 4, 0, 27, 1324 },
			["Satåna|shekzeer"] = { 3, 1, -10, 222 },
			["Taillung|shekzeer"] = { 3, 1, 0, 226 },
			["Vêrcêttîx|shekzeer"] = { 3, 1, -9, 222 },
			["Yhwatch|shekzeer"] = { 4, 0, 16, 1342 },
			["Цианидвектор|flamegor"] = { 3, 1, 48, 358 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 357 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1432 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1428 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 168 },
			["Commitment|shekzeer"] = { 0, 2, -36, 102 },
			["Kream|shekzeer"] = { 0, 1, -4, 1314 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 57 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 1408 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 1410 },
			["Zok|shekzeer"] = { 1, 0, 8, 58 },
		},
	},
}

