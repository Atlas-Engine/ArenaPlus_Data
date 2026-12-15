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
	built = 1797364825,
	builtText = "2026-12-15 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 1, 4, -29, 7 },
			["Taillung|shekzeer"] = { 3, 1, 0, 46 },
			["Satåna|shekzeer"] = { 2, 0, 6, 42 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 1, 7, -70, 7 },
			["Ivonsa|garalon"] = { 2, 5, -12, 102 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 101 },
			["Taillung|shekzeer"] = { 3, 1, 0, 46 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 167 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 177 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 178 },
			["Satåna|shekzeer"] = { 2, 0, 6, 42 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 42 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 1, 7, -70, 7 },
			["Ivonsa|garalon"] = { 2, 5, -12, 102 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 101 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 347 },
			["Taillung|shekzeer"] = { 3, 1, 0, 46 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 167 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 177 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 178 },
			["Satåna|shekzeer"] = { 2, 0, 6, 42 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 42 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 2, 9, -64, 7 },
			["Ivonsa|garalon"] = { 2, 5, -12, 102 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 101 },
			["Savexx|shekzeer"] = { 1, 5, -18, 443 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 347 },
			["Taillung|shekzeer"] = { 3, 1, 0, 46 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 167 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 177 },
			["Sofear|everlook"] = { 0, 3, -22, 447 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 178 },
			["Satåna|shekzeer"] = { 2, 0, 6, 42 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 42 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 347 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 1172 },
			["Madaurmada|shekzeer"] = { 13, 8, -15, 347 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 1247 },
			["Brazqrx|shekzeer"] = { 5, 14, -89, 7 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1247 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 1162 },
			["Challedge|garalon"] = { 7, 11, 4, 1300 },
			["Elimia|garalon"] = { 7, 11, 4, 1297 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 1408 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 1232 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 1397 },
			["Savexx|shekzeer"] = { 5, 9, 8, 443 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 1227 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 1067 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 1120 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 1125 },
			["Madapasaax|shekzeer"] = { 8, 1, 13, 347 },
			["Sofear|everlook"] = { 4, 5, 18, 447 },
			["Ivonsa|garalon"] = { 2, 5, -12, 102 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 1334 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 101 },
			["Commitment|shekzeer"] = { 2, 4, -23, 1333 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 1143 },
			["Lîllyputaner|everlook"] = { 2, 4, -18, 1307 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 1166 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 1396 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 1365 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1365 },
			["Aereus|shekzeer"] = { 4, 0, 27, 1144 },
			["Satåna|shekzeer"] = { 3, 1, -10, 42 },
			["Taillung|shekzeer"] = { 3, 1, 0, 46 },
			["Vêrcêttîx|shekzeer"] = { 3, 1, -9, 42 },
			["Цианидвектор|flamegor"] = { 3, 1, 48, 178 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 167 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 177 },
			["Rodnichek|shekzeer"] = { 1, 2, 17, 1351 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1252 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1247 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1437 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1427 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1436 },
			["Rp|shekzeer"] = { 0, 2, -7, 1364 },
			["Bláázé|everlook"] = { 0, 1, -3, 1394 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 1392 },
			["Kream|shekzeer"] = { 0, 1, -4, 1134 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 1228 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 1230 },
		},
	},
}

