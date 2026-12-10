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
	built = 1796878835,
	builtText = "2026-12-10 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 3, -19, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 10, 12, 12, 168 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 250 },
			["Frannkytv|shekzeer"] = { 3, 12, -18, 348 },
			["ßonnießlue|shekzeer"] = { 12, 1, 43, 258 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 305 },
			["Ineo|shekzeer"] = { 0, 1, -2, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 348 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 250 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 258 },
			["Savexx|shekzeer"] = { 10, 12, 12, 168 },
			["Betix|shekzeer"] = { 3, 11, 3, 362 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 416 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 404 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 499 },
			["Flárin|shekzeer"] = { 10, 1, 51, 498 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 404 },
			["Srtx|shekzeer"] = { 7, 3, 27, 616 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 305 },
			["Zok|shekzeer"] = { 7, 1, 15, 616 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 414 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 483 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 556 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 415 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 556 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 573 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 492 },
			["Ivonsa|garalon"] = { 0, 5, -34, 677 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 492 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 528 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 528 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 708 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 622 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 620 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 642 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 647 },
			["Ineo|shekzeer"] = { 0, 2, -5, 348 },
			["Batix|shekzeer"] = { 0, 1, -6, 488 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 474 },
			["Cavitas|everlook"] = { 1, 0, 12, 496 },
			["Commitment|shekzeer"] = { 0, 1, -5, 421 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 428 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 474 },
			["Xuen|everlook"] = { 1, 0, 12, 496 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 348 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 250 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 258 },
			["Savexx|shekzeer"] = { 10, 12, 12, 168 },
			["Betix|shekzeer"] = { 4, 11, 7, 362 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 416 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 404 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 499 },
			["Flárin|shekzeer"] = { 10, 1, 51, 498 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 404 },
			["Srtx|shekzeer"] = { 7, 3, 27, 616 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 305 },
			["Zok|shekzeer"] = { 7, 1, 15, 616 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 414 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 483 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 556 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 415 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 556 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 573 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 492 },
			["Ivonsa|garalon"] = { 0, 5, -34, 677 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 492 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 528 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 528 },
			["Goagil|shekzeer"] = { 2, 1, 41, 745 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 708 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 622 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 620 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 741 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 642 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 647 },
			["Ineo|shekzeer"] = { 0, 2, -5, 348 },
			["Marlk|shekzeer"] = { 0, 2, -21, 757 },
			["Batix|shekzeer"] = { 0, 1, -6, 488 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 881 },
			["Cavernicola|garalon"] = { 0, 1, -2, 911 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 474 },
			["Cavitas|everlook"] = { 1, 0, 12, 496 },
			["Commitment|shekzeer"] = { 0, 1, -5, 421 },
			["Kream|shekzeer"] = { 1, 0, 3, 888 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 428 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 474 },
			["Xuen|everlook"] = { 1, 0, 12, 496 },
		},
	},
}

