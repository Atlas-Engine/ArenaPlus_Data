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
	built = 1797357627,
	builtText = "2026-12-15 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 47 },
			["Brazqrx|shekzeer"] = { 0, 3, -41, 50 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 57 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 47 },
			["Brazqrx|shekzeer"] = { 0, 3, -41, 50 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 57 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 58 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 1, 5, -35, 50 },
			["Savexx|shekzeer"] = { 1, 5, -18, 323 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 227 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 47 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 57 },
			["Sofear|everlook"] = { 0, 3, -22, 328 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 58 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 227 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 1, 5, -35, 50 },
			["Savexx|shekzeer"] = { 1, 5, -18, 323 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 227 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 47 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 57 },
			["Sofear|everlook"] = { 0, 3, -22, 328 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 58 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 227 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 1052 },
			["Madaurmada|shekzeer"] = { 13, 8, -15, 227 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 1127 },
			["Kobra|shekzeer"] = { 8, 11, 20, 1127 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 1042 },
			["Challedge|garalon"] = { 7, 11, 4, 1180 },
			["Elimia|garalon"] = { 7, 11, 4, 1177 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 1288 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 1112 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 1277 },
			["Brazqrx|shekzeer"] = { 4, 10, -60, 50 },
			["Savexx|shekzeer"] = { 5, 9, 8, 323 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 1107 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 947 },
			["Rodnichek|shekzeer"] = { 1, 11, -21, 1231 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 1000 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 1005 },
			["Betix|shekzeer"] = { 0, 9, -43, 1372 },
			["Madapasaax|shekzeer"] = { 8, 1, 13, 227 },
			["Sofear|everlook"] = { 4, 5, 18, 328 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 1187 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 1214 },
			["Commitment|shekzeer"] = { 2, 4, -23, 1213 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 1023 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 1046 },
			["Ivonsa|garalon"] = { 3, 2, 9, 1405 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 1276 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 1245 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1245 },
			["Aereus|shekzeer"] = { 4, 0, 27, 1024 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1437 },
			["Цианидвектор|flamegor"] = { 3, 1, 48, 58 },
			["Abdiwallahi|shekzeer"] = { 0, 3, -42, 47 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 57 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 1132 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 1127 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1317 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1307 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1316 },
			["Rp|shekzeer"] = { 0, 2, -7, 1244 },
			["Satåna|shekzeer"] = { 1, 1, -16, 987 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 1004 },
			["Bláázé|everlook"] = { 0, 1, -3, 1274 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 1272 },
			["Kream|shekzeer"] = { 0, 1, -4, 1014 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 1108 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 1110 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 1327 },
		},
	},
}

