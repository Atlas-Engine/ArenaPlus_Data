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
	built = 1796882430,
	builtText = "2026-12-10 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 3, 0, 14, 310 },
			["Savexx|shekzeer"] = { 0, 3, -19, 228 },
			["ßonnießlue|shekzeer"] = { 3, 0, 16, 318 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 20, -7, 408 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 310 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 318 },
			["Savexx|shekzeer"] = { 10, 12, 12, 228 },
			["Betix|shekzeer"] = { 3, 11, 3, 422 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 476 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 464 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 559 },
			["Flárin|shekzeer"] = { 10, 1, 51, 558 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 464 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 365 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 474 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 543 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 616 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 475 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 616 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 633 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 552 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 552 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 588 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 588 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 682 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 680 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 702 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 707 },
			["Ineo|shekzeer"] = { 0, 2, -5, 408 },
			["Srtx|shekzeer"] = { 1, 1, 0, 676 },
			["Zok|shekzeer"] = { 1, 1, -8, 676 },
			["Batix|shekzeer"] = { 0, 1, -6, 548 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 534 },
			["Cavitas|everlook"] = { 1, 0, 12, 556 },
			["Commitment|shekzeer"] = { 0, 1, -5, 480 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 488 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 534 },
			["Xuen|everlook"] = { 1, 0, 12, 556 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 408 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 310 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 318 },
			["Savexx|shekzeer"] = { 10, 12, 12, 228 },
			["Betix|shekzeer"] = { 4, 11, 7, 422 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 476 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 464 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 559 },
			["Flárin|shekzeer"] = { 10, 1, 51, 558 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 464 },
			["Srtx|shekzeer"] = { 7, 3, 27, 676 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 365 },
			["Zok|shekzeer"] = { 7, 1, 15, 676 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 474 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 543 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 616 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 475 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 616 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 633 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 552 },
			["Ivonsa|garalon"] = { 0, 5, -34, 737 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 552 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 588 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 588 },
			["Goagil|shekzeer"] = { 2, 1, 41, 805 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 768 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 682 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 680 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 801 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 702 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 707 },
			["Ineo|shekzeer"] = { 0, 2, -5, 408 },
			["Marlk|shekzeer"] = { 0, 2, -21, 817 },
			["Batix|shekzeer"] = { 0, 1, -6, 548 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 941 },
			["Cavernicola|garalon"] = { 0, 1, -2, 971 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 534 },
			["Cavitas|everlook"] = { 1, 0, 12, 556 },
			["Commitment|shekzeer"] = { 0, 1, -5, 480 },
			["Kream|shekzeer"] = { 1, 0, 3, 948 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 488 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 534 },
			["Xuen|everlook"] = { 1, 0, 12, 556 },
		},
	},
}

