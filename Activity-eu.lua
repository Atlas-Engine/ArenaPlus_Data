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
	built = 1797361226,
	builtText = "2026-12-15 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 2, 5, -12, 42 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 2, 5, -12, 42 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 41 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 107 },
			["Brazqrx|shekzeer"] = { 0, 3, -41, 110 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 117 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 118 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 2, 5, -12, 42 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 41 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 287 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 107 },
			["Brazqrx|shekzeer"] = { 0, 3, -41, 110 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 117 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 118 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 2, 5, -12, 42 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 41 },
			["Brazqrx|shekzeer"] = { 1, 5, -35, 110 },
			["Savexx|shekzeer"] = { 1, 5, -18, 383 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 287 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 107 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 117 },
			["Sofear|everlook"] = { 0, 3, -22, 387 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 118 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 287 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 1112 },
			["Madaurmada|shekzeer"] = { 13, 8, -15, 287 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 1187 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1187 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 1102 },
			["Challedge|garalon"] = { 7, 11, 4, 1240 },
			["Elimia|garalon"] = { 7, 11, 4, 1237 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 1348 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 1172 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 1337 },
			["Brazqrx|shekzeer"] = { 4, 10, -60, 110 },
			["Savexx|shekzeer"] = { 5, 9, 8, 383 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 1167 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 1007 },
			["Rodnichek|shekzeer"] = { 1, 11, -21, 1291 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 1060 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 1065 },
			["Betix|shekzeer"] = { 0, 9, -43, 1432 },
			["Madapasaax|shekzeer"] = { 8, 1, 13, 287 },
			["Sofear|everlook"] = { 4, 5, 18, 387 },
			["Ivonsa|garalon"] = { 2, 5, -12, 42 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 1247 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 1274 },
			["Seaudpurin|shekzeer"] = { 2, 5, -7, 41 },
			["Commitment|shekzeer"] = { 2, 4, -23, 1273 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 1083 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 1106 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 1336 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 1305 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1305 },
			["Aereus|shekzeer"] = { 4, 0, 27, 1084 },
			["Цианидвектор|flamegor"] = { 3, 1, 48, 118 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 107 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 117 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1192 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1187 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1377 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1367 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1376 },
			["Rp|shekzeer"] = { 0, 2, -7, 1304 },
			["Satåna|shekzeer"] = { 1, 1, -16, 1047 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 1064 },
			["Bláázé|everlook"] = { 0, 1, -3, 1334 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 1332 },
			["Kream|shekzeer"] = { 0, 1, -4, 1074 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 1168 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 1170 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 1387 },
		},
	},
}

