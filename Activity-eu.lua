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
	built = 1796896827,
	builtText = "2026-12-10 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 10, 12, 12, 467 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 549 },
			["Frannkytv|shekzeer"] = { 3, 12, -18, 647 },
			["Betix|shekzeer"] = { 3, 11, 3, 662 },
			["ßonnießlue|shekzeer"] = { 12, 1, 43, 558 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 704 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 704 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 605 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 714 },
			["Hitofzaza|shekzeer"] = { 4, 2, 24, 716 },
			["Rainbowrïder|shekzeer"] = { 3, 2, 20, 714 },
			["Ineo|shekzeer"] = { 0, 1, -2, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 647 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 549 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 558 },
			["Savexx|shekzeer"] = { 10, 12, 12, 467 },
			["Betix|shekzeer"] = { 4, 11, 7, 662 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 716 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 704 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 799 },
			["Flárin|shekzeer"] = { 10, 1, 51, 798 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 704 },
			["Srtx|shekzeer"] = { 7, 3, 27, 916 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 605 },
			["Zok|shekzeer"] = { 7, 1, 15, 916 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 714 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 783 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 856 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 714 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 856 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 873 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 792 },
			["Ivonsa|garalon"] = { 0, 5, -34, 977 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 792 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 827 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 827 },
			["Goagil|shekzeer"] = { 2, 1, 41, 1045 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 1007 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 922 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 920 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 1041 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 941 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 947 },
			["Ineo|shekzeer"] = { 0, 2, -5, 647 },
			["Marlk|shekzeer"] = { 0, 2, -21, 1057 },
			["Batix|shekzeer"] = { 0, 1, -6, 788 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 1181 },
			["Cavernicola|garalon"] = { 0, 1, -2, 1211 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 774 },
			["Cavitas|everlook"] = { 1, 0, 12, 796 },
			["Commitment|shekzeer"] = { 0, 1, -5, 720 },
			["Kream|shekzeer"] = { 1, 0, 3, 1187 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 728 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 774 },
			["Xuen|everlook"] = { 1, 0, 12, 796 },
		},
	},
}

