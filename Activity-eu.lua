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
	built = 1796868032,
	builtText = "2026-12-09 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 70 },
			["Savexx|shekzeer"] = { 10, 9, 31, 168 },
			["Frannkytv|shekzeer"] = { 3, 12, -18, 168 },
			["ßonnießlue|shekzeer"] = { 12, 1, 43, 78 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 125 },
			["Ineo|shekzeer"] = { 0, 1, -2, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 20, -7, 168 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 70 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 78 },
			["Savexx|shekzeer"] = { 10, 9, 31, 168 },
			["Betix|shekzeer"] = { 3, 11, 3, 182 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 236 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 224 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 319 },
			["Flárin|shekzeer"] = { 10, 1, 51, 318 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 224 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 125 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 234 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 303 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 235 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 312 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 312 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 348 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 348 },
			["Ineo|shekzeer"] = { 0, 2, -5, 168 },
			["Batix|shekzeer"] = { 0, 1, -6, 308 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 294 },
			["Cavitas|everlook"] = { 1, 0, 12, 316 },
			["Commitment|shekzeer"] = { 0, 1, -5, 240 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 248 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 294 },
			["Xuen|everlook"] = { 1, 0, 12, 316 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 168 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 70 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 78 },
			["Savexx|shekzeer"] = { 10, 9, 31, 168 },
			["Betix|shekzeer"] = { 3, 11, 3, 182 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 236 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 224 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 319 },
			["Flárin|shekzeer"] = { 10, 1, 51, 318 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 224 },
			["Srtx|shekzeer"] = { 7, 3, 27, 436 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 125 },
			["Zok|shekzeer"] = { 7, 1, 15, 436 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 234 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 303 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 376 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 235 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 376 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 393 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 312 },
			["Ivonsa|garalon"] = { 0, 5, -34, 497 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 312 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 348 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 348 },
			["Goagil|shekzeer"] = { 2, 1, 41, 565 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 528 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 442 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 440 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 561 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 462 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 467 },
			["Ineo|shekzeer"] = { 0, 2, -5, 168 },
			["Marlk|shekzeer"] = { 0, 2, -21, 577 },
			["Batix|shekzeer"] = { 0, 1, -6, 308 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 701 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 294 },
			["Cavitas|everlook"] = { 1, 0, 12, 316 },
			["Commitment|shekzeer"] = { 0, 1, -5, 240 },
			["Kream|shekzeer"] = { 1, 0, 3, 708 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 248 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 294 },
			["Xuen|everlook"] = { 1, 0, 12, 316 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 168 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 70 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 78 },
			["Savexx|shekzeer"] = { 10, 9, 31, 168 },
			["Betix|shekzeer"] = { 4, 11, 7, 182 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 236 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 224 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 319 },
			["Flárin|shekzeer"] = { 10, 1, 51, 318 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 224 },
			["Srtx|shekzeer"] = { 7, 3, 27, 436 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 125 },
			["Zok|shekzeer"] = { 7, 1, 15, 436 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 234 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 303 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 376 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 235 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 376 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 393 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 312 },
			["Ivonsa|garalon"] = { 0, 5, -34, 497 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 312 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 348 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 348 },
			["Goagil|shekzeer"] = { 2, 1, 41, 565 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 528 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 442 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 440 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 561 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 462 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 467 },
			["Ineo|shekzeer"] = { 0, 2, -5, 168 },
			["Marlk|shekzeer"] = { 0, 2, -21, 577 },
			["Batix|shekzeer"] = { 0, 1, -6, 308 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 701 },
			["Cavernicola|garalon"] = { 0, 1, -2, 731 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 294 },
			["Cavitas|everlook"] = { 1, 0, 12, 316 },
			["Commitment|shekzeer"] = { 0, 1, -5, 240 },
			["Kream|shekzeer"] = { 1, 0, 3, 708 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 248 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 294 },
			["Xuen|everlook"] = { 1, 0, 12, 316 },
		},
	},
}

