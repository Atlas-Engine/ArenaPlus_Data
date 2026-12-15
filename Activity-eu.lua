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
	built = 1797354027,
	builtText = "2026-12-15 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madapasaax|shekzeer"] = { 4, 1, 5, 167 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 263 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 167 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 297 },
			["Sofear|everlook"] = { 0, 3, -22, 268 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 167 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 263 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 167 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 297 },
			["Sofear|everlook"] = { 0, 3, -22, 268 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 167 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 992 },
			["Madaurmada|shekzeer"] = { 13, 8, -15, 167 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 1067 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1067 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 982 },
			["Challedge|garalon"] = { 7, 11, 4, 1120 },
			["Elimia|garalon"] = { 7, 11, 4, 1117 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 1171 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 1228 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 1052 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 1217 },
			["Savexx|shekzeer"] = { 5, 9, 8, 263 },
			["Betix|shekzeer"] = { 1, 12, -33, 1312 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 1047 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 887 },
			["Brazqrx|shekzeer"] = { 4, 7, -19, 297 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 940 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 945 },
			["Madapasaax|shekzeer"] = { 8, 1, 13, 167 },
			["Sofear|everlook"] = { 4, 5, 18, 268 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 1127 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 1154 },
			["Commitment|shekzeer"] = { 2, 4, -23, 1153 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 963 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 986 },
			["Ivonsa|garalon"] = { 3, 2, 9, 1345 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 1216 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 1185 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1185 },
			["Aereus|shekzeer"] = { 4, 0, 27, 964 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1377 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1072 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1067 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1427 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1257 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1247 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1256 },
			["Rp|shekzeer"] = { 0, 2, -7, 1184 },
			["Satåna|shekzeer"] = { 1, 1, -16, 927 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 944 },
			["Bláázé|everlook"] = { 0, 1, -3, 1214 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 1212 },
			["Kream|shekzeer"] = { 0, 1, -4, 954 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 1048 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 1050 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 1267 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 1012 },
		},
	},
}

