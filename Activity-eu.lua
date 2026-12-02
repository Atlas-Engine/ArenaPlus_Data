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
	built = 1796216422,
	builtText = "2026-12-02 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 3, 4, -24, 716 },
			["Grumpyolbaby|shekzeer"] = { 4, 1, 19, 647 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 647 },
			["Ithildrin|mirage-raceway"] = { 2, 3, -2, 647 },
			["Kream|shekzeer"] = { 1, 1, 7, 700 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 647 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 647 },
			["Savexx|shekzeer"] = { 13, 18, -25, 716 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 1048 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 1007 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 647 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 827 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 827 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 842 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 827 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 988 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 897 },
			["Taillung|shekzeer"] = { 11, 2, 30, 997 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 898 },
			["Flárín|shekzeer"] = { 7, 5, 47, 893 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 988 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1076 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1076 },
			["Xpa|everlook"] = { 1, 9, -85, 936 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 827 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1187 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 920 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 920 },
			["Batix|shekzeer"] = { 1, 6, -19, 876 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 927 },
			["Ivonsa|garalon"] = { 4, 3, 31, 928 },
			["Kream|shekzeer"] = { 4, 3, 53, 700 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 1103 },
			["Satåna|garalon"] = { 7, 0, 47, 886 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 886 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 1103 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 827 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1007 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1007 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1007 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1012 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 970 },
			["Yezze|garalon"] = { 1, 4, -32, 971 },
			["Btix|shekzeer"] = { 1, 3, 21, 1025 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 885 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1066 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 885 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 987 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1007 },
			["Betix|shekzeer"] = { 0, 2, -10, 827 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 1336 },
			["Idontflinch|garalon"] = { 2, 0, 19, 827 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 827 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 970 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 647 },
			["Cavitas|everlook"] = { 0, 1, -10, 930 },
			["Commitment|shekzeer"] = { 0, 1, -9, 886 },
			["Orestis|norushen"] = { 0, 1, -2, 1187 },
			["Xuen|everlook"] = { 0, 1, -9, 827 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1187 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1187 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 1170 },
			["Screwella|firemaw"] = { 0, 8, 0, 1187 },
			["Lazinka|norushen"] = { 6, 1, 23, 1187 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1187 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 1215 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1206 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1215 },
		},
	},
}

