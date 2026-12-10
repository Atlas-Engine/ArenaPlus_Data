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
	built = 1796893225,
	builtText = "2026-12-10 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 10, 12, 12, 407 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 489 },
			["ßonnießlue|shekzeer"] = { 15, 5, 17, 498 },
			["Frannkytv|shekzeer"] = { 3, 12, -18, 587 },
			["Betix|shekzeer"] = { 3, 11, 3, 602 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 656 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 644 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 644 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 544 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 654 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 654 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 714 },
			["Commitment|shekzeer"] = { 0, 1, -5, 660 },
			["Ineo|shekzeer"] = { 0, 1, -2, 587 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 667 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 714 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 587 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 489 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 498 },
			["Savexx|shekzeer"] = { 10, 12, 12, 407 },
			["Betix|shekzeer"] = { 4, 11, 7, 602 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 656 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 644 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 739 },
			["Flárin|shekzeer"] = { 10, 1, 51, 738 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 644 },
			["Srtx|shekzeer"] = { 7, 3, 27, 856 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 544 },
			["Zok|shekzeer"] = { 7, 1, 15, 856 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 654 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 723 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 796 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 654 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 796 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 813 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 732 },
			["Ivonsa|garalon"] = { 0, 5, -34, 917 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 732 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 767 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 767 },
			["Goagil|shekzeer"] = { 2, 1, 41, 985 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 947 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 862 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 860 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 981 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 881 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 887 },
			["Ineo|shekzeer"] = { 0, 2, -5, 587 },
			["Marlk|shekzeer"] = { 0, 2, -21, 997 },
			["Batix|shekzeer"] = { 0, 1, -6, 728 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 1121 },
			["Cavernicola|garalon"] = { 0, 1, -2, 1151 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 714 },
			["Cavitas|everlook"] = { 1, 0, 12, 736 },
			["Commitment|shekzeer"] = { 0, 1, -5, 660 },
			["Kream|shekzeer"] = { 1, 0, 3, 1127 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 667 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 714 },
			["Xuen|everlook"] = { 1, 0, 12, 736 },
		},
	},
}

