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
	built = 1796875232,
	builtText = "2026-12-09 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 3, -19, 108 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 10, 12, 12, 108 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 190 },
			["Frannkytv|shekzeer"] = { 3, 12, -18, 288 },
			["Betix|shekzeer"] = { 3, 11, 3, 302 },
			["ßonnießlue|shekzeer"] = { 12, 1, 43, 198 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 344 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 344 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 245 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 354 },
			["Hitofzaza|shekzeer"] = { 4, 2, 24, 356 },
			["Rainbowrïder|shekzeer"] = { 3, 2, 20, 355 },
			["Ineo|shekzeer"] = { 0, 1, -2, 288 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 288 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 190 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 198 },
			["Savexx|shekzeer"] = { 10, 12, 12, 108 },
			["Betix|shekzeer"] = { 3, 11, 3, 302 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 356 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 344 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 439 },
			["Flárin|shekzeer"] = { 10, 1, 51, 438 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 344 },
			["Srtx|shekzeer"] = { 7, 3, 27, 556 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 245 },
			["Zok|shekzeer"] = { 7, 1, 15, 556 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 354 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 423 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 496 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 355 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 496 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 513 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 432 },
			["Ivonsa|garalon"] = { 0, 5, -34, 617 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 432 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 468 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 468 },
			["Goagil|shekzeer"] = { 2, 1, 41, 685 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 648 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 562 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 560 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 681 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 582 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 587 },
			["Ineo|shekzeer"] = { 0, 2, -5, 288 },
			["Marlk|shekzeer"] = { 0, 2, -21, 697 },
			["Batix|shekzeer"] = { 0, 1, -6, 428 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 414 },
			["Cavitas|everlook"] = { 1, 0, 12, 436 },
			["Commitment|shekzeer"] = { 0, 1, -5, 360 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 368 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 414 },
			["Xuen|everlook"] = { 1, 0, 12, 436 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 288 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 190 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 198 },
			["Savexx|shekzeer"] = { 10, 12, 12, 108 },
			["Betix|shekzeer"] = { 4, 11, 7, 302 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 356 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 344 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 439 },
			["Flárin|shekzeer"] = { 10, 1, 51, 438 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 344 },
			["Srtx|shekzeer"] = { 7, 3, 27, 556 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 245 },
			["Zok|shekzeer"] = { 7, 1, 15, 556 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 354 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 423 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 496 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 355 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 496 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 513 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 432 },
			["Ivonsa|garalon"] = { 0, 5, -34, 617 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 432 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 468 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 468 },
			["Goagil|shekzeer"] = { 2, 1, 41, 685 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 648 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 562 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 560 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 681 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 582 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 587 },
			["Ineo|shekzeer"] = { 0, 2, -5, 288 },
			["Marlk|shekzeer"] = { 0, 2, -21, 697 },
			["Batix|shekzeer"] = { 0, 1, -6, 428 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 821 },
			["Cavernicola|garalon"] = { 0, 1, -2, 851 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 414 },
			["Cavitas|everlook"] = { 1, 0, 12, 436 },
			["Commitment|shekzeer"] = { 0, 1, -5, 360 },
			["Kream|shekzeer"] = { 1, 0, 3, 828 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 368 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 414 },
			["Xuen|everlook"] = { 1, 0, 12, 436 },
		},
	},
}

