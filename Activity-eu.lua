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
	built = 1797260425,
	builtText = "2026-12-14 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 2, 0, 8, 47 },
			["Mistone|shekzeer"] = { 0, 2, 0, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 2, 0, 8, 47 },
			["Mistone|shekzeer"] = { 0, 2, 0, 47 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 162 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 155 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 2, 0, 8, 47 },
			["Mistone|shekzeer"] = { 0, 2, 0, 47 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 162 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 155 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 2, 0, 8, 47 },
			["Mistone|shekzeer"] = { 0, 2, 0, 47 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 162 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 155 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 29, 11, 88, 47 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 1037 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 1089 },
			["Marlk|shekzeer"] = { 7, 13, -24, 1182 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 850 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1198 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1198 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 1236 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 901 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 1062 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 1064 },
			["Mythrugun|garalon"] = { 3, 8, -31, 1027 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 1022 },
			["Yhwatch|shekzeer"] = { 9, 2, 20, 155 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 1105 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 1105 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 909 },
			["Mxx|shekzeer"] = { 3, 6, 14, 902 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 767 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 1250 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 1108 },
			["Karnex|shekzeer"] = { 7, 1, 37, 1127 },
			["Apologies|shekzeer"] = { 2, 4, -63, 767 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1311 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 1048 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1127 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 947 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 1061 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 910 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1126 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 1281 },
			["Zok|shekzeer"] = { 1, 3, -22, 1108 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 947 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 1015 },
			["Syncix|everlook"] = { 3, 0, 33, 1018 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 1052 },
			["Holypal|shekzeer"] = { 0, 2, -26, 927 },
			["Mistone|shekzeer"] = { 0, 2, 0, 47 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 162 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 1052 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 1080 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 1080 },
			["Masdaza|everlook"] = { 0, 1, 0, 1127 },
			["Mists|shekzeer"] = { 1, 0, 6, 947 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1420 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1307 },
			["Satåna|garalon"] = { 1, 0, 6, 875 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 947 },
			["Snooty|shekzeer"] = { 0, 1, 0, 1096 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 881 },
		},
	},
}

