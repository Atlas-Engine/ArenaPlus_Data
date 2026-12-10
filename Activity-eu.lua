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
	built = 1796904024,
	builtText = "2026-12-10 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 3, 0, 14, 669 },
			["Savexx|shekzeer"] = { 0, 3, -19, 587 },
			["ßonnießlue|shekzeer"] = { 3, 0, 16, 678 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 767 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 669 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 678 },
			["Savexx|shekzeer"] = { 10, 12, 12, 587 },
			["Betix|shekzeer"] = { 4, 11, 7, 782 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 836 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 824 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 919 },
			["Flárin|shekzeer"] = { 10, 1, 51, 918 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 824 },
			["Srtx|shekzeer"] = { 7, 3, 27, 1036 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 724 },
			["Zok|shekzeer"] = { 7, 1, 15, 1036 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 834 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 902 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 976 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 834 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 976 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 993 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 912 },
			["Ivonsa|garalon"] = { 0, 5, -34, 1097 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 912 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 947 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 947 },
			["Goagil|shekzeer"] = { 2, 1, 41, 1165 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 1127 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 1042 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 1040 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 1161 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 1061 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 1067 },
			["Ineo|shekzeer"] = { 0, 2, -5, 767 },
			["Marlk|shekzeer"] = { 0, 2, -21, 1177 },
			["Batix|shekzeer"] = { 0, 1, -6, 908 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 1301 },
			["Cavernicola|garalon"] = { 0, 1, -2, 1331 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 894 },
			["Cavitas|everlook"] = { 1, 0, 12, 916 },
			["Commitment|shekzeer"] = { 0, 1, -5, 840 },
			["Kream|shekzeer"] = { 1, 0, 3, 1307 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 847 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 894 },
			["Xuen|everlook"] = { 1, 0, 12, 916 },
		},
	},
}

