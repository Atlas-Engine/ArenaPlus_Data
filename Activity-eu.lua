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
	built = 1796821224,
	builtText = "2026-12-09 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roels|shekzeer"] = { 9, 6, 34, 702 },
			["ßonnießlue|shekzeer"] = { 6, 8, -76, 700 },
			["Yhwatch|shekzeer"] = { 6, 8, -63, 697 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 700 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 905 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 697 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 760 },
			["Betix|shekzeer"] = { 7, 12, -15, 835 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 838 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 915 },
			["Flárin|shekzeer"] = { 15, 3, 69, 916 },
			["Roels|shekzeer"] = { 11, 7, 29, 702 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 827 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 700 },
			["Ivonsa|garalon"] = { 7, 8, -33, 963 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 819 },
			["Srtx|shekzeer"] = { 3, 10, -43, 820 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 922 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 921 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 1000 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 751 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 932 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 1071 },
			["Batix|shekzeer"] = { 4, 5, 12, 801 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 961 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 1226 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 913 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 1059 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 1198 },
			["Yezze|shekzeer"] = { 5, 3, 22, 1059 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 700 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 842 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 1187 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 827 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 1223 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 827 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 1187 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 827 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 1295 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 1240 },
			["Kream|shekzeer"] = { 2, 0, 8, 1007 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 797 },
			["Cavitas|everlook"] = { 1, 0, 8, 829 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 931 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 853 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 801 },
			["Xuen|everlook"] = { 1, 0, 9, 829 },
		},
	},
}

