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
	built = 1797350425,
	builtText = "2026-12-15 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madapasaax|shekzeer"] = { 4, 1, 5, 107 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 203 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 107 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 237 },
			["Sofear|everlook"] = { 0, 3, -22, 207 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 107 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 203 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 107 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 237 },
			["Sofear|everlook"] = { 0, 3, -22, 207 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 107 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 932 },
			["Madaurmada|shekzeer"] = { 13, 8, -15, 107 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 1007 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1007 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 922 },
			["Challedge|garalon"] = { 7, 11, 4, 1060 },
			["Elimia|garalon"] = { 7, 11, 4, 1057 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 1111 },
			["Brazqrx|shekzeer"] = { 7, 8, -19, 237 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 1168 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 992 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 1157 },
			["Savexx|shekzeer"] = { 5, 9, 8, 203 },
			["Betix|shekzeer"] = { 1, 12, -33, 1252 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 987 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 827 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 880 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 885 },
			["Madapasaax|shekzeer"] = { 8, 1, 13, 107 },
			["Sofear|everlook"] = { 4, 5, 18, 207 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 1067 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 1094 },
			["Commitment|shekzeer"] = { 2, 4, -23, 1093 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 903 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 926 },
			["Ivonsa|garalon"] = { 3, 2, 9, 1285 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 1156 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 1125 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1125 },
			["Aereus|shekzeer"] = { 4, 0, 27, 904 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1317 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1012 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1007 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1367 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1197 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1187 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1424 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1196 },
			["Rp|shekzeer"] = { 0, 2, -7, 1124 },
			["Satåna|shekzeer"] = { 1, 1, -16, 867 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 884 },
			["Bláázé|everlook"] = { 0, 1, -3, 1154 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 1152 },
			["Kream|shekzeer"] = { 0, 1, -4, 894 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 988 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 990 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 1207 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 952 },
		},
	},
}

