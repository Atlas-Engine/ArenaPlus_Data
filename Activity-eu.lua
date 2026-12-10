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
	built = 1796889622,
	builtText = "2026-12-10 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 3, -19, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 20, -7, 527 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 429 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 438 },
			["Savexx|shekzeer"] = { 10, 12, 12, 347 },
			["Betix|shekzeer"] = { 3, 11, 3, 542 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 596 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 584 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 679 },
			["Flárin|shekzeer"] = { 10, 1, 51, 678 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 584 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 484 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 594 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 662 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 594 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 672 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 672 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 707 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 707 },
			["Ineo|shekzeer"] = { 0, 2, -5, 527 },
			["Batix|shekzeer"] = { 0, 1, -6, 668 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 654 },
			["Cavitas|everlook"] = { 1, 0, 12, 676 },
			["Commitment|shekzeer"] = { 0, 1, -5, 600 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 607 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 654 },
			["Xuen|everlook"] = { 1, 0, 12, 676 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 527 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 429 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 438 },
			["Savexx|shekzeer"] = { 10, 12, 12, 347 },
			["Betix|shekzeer"] = { 4, 11, 7, 542 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 596 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 584 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 679 },
			["Flárin|shekzeer"] = { 10, 1, 51, 678 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 584 },
			["Srtx|shekzeer"] = { 7, 3, 27, 796 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 484 },
			["Zok|shekzeer"] = { 7, 1, 15, 796 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 594 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 662 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 736 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 594 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 736 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 753 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 672 },
			["Ivonsa|garalon"] = { 0, 5, -34, 857 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 672 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 707 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 707 },
			["Goagil|shekzeer"] = { 2, 1, 41, 925 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 887 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 802 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 800 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 921 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 821 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 827 },
			["Ineo|shekzeer"] = { 0, 2, -5, 527 },
			["Marlk|shekzeer"] = { 0, 2, -21, 937 },
			["Batix|shekzeer"] = { 0, 1, -6, 668 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 1061 },
			["Cavernicola|garalon"] = { 0, 1, -2, 1091 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 654 },
			["Cavitas|everlook"] = { 1, 0, 12, 676 },
			["Commitment|shekzeer"] = { 0, 1, -5, 600 },
			["Kream|shekzeer"] = { 1, 0, 3, 1067 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 607 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 654 },
			["Xuen|everlook"] = { 1, 0, 12, 676 },
		},
	},
}

