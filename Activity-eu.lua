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
	built = 1796900422,
	builtText = "2026-12-10 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 10, 12, 12, 527 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 609 },
			["Frannkytv|shekzeer"] = { 3, 12, -18, 707 },
			["ßonnießlue|shekzeer"] = { 12, 1, 43, 618 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 664 },
			["Ineo|shekzeer"] = { 0, 1, -2, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 707 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 609 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 618 },
			["Savexx|shekzeer"] = { 10, 12, 12, 527 },
			["Betix|shekzeer"] = { 4, 11, 7, 722 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 776 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 764 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 859 },
			["Flárin|shekzeer"] = { 10, 1, 51, 858 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 764 },
			["Srtx|shekzeer"] = { 7, 3, 27, 976 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 664 },
			["Zok|shekzeer"] = { 7, 1, 15, 976 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 774 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 842 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 916 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 774 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 916 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 933 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 852 },
			["Ivonsa|garalon"] = { 0, 5, -34, 1037 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 852 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 887 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 887 },
			["Goagil|shekzeer"] = { 2, 1, 41, 1105 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 1067 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 982 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 980 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 1101 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 1001 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 1007 },
			["Ineo|shekzeer"] = { 0, 2, -5, 707 },
			["Marlk|shekzeer"] = { 0, 2, -21, 1117 },
			["Batix|shekzeer"] = { 0, 1, -6, 848 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 1241 },
			["Cavernicola|garalon"] = { 0, 1, -2, 1271 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 834 },
			["Cavitas|everlook"] = { 1, 0, 12, 856 },
			["Commitment|shekzeer"] = { 0, 1, -5, 780 },
			["Kream|shekzeer"] = { 1, 0, 3, 1247 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 787 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 834 },
			["Xuen|everlook"] = { 1, 0, 12, 856 },
		},
	},
}

