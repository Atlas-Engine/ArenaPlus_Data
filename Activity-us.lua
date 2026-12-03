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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1796263207,
	builtText = "2026-12-02 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["ßxß|raden"] = { 5, 2, -26, 38 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 24 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["ßxß|raden"] = { 5, 2, -26, 38 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 24 },
			["Guanyîn|raden"] = { 0, 4, -15, 63 },
			["Radendznuts|raden"] = { 0, 4, -14, 65 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 38 },
			["Firephantom|immerseus"] = { 0, 1, -1, 145 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 271 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 237 },
			["ßxß|raden"] = { 5, 2, -26, 38 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 24 },
			["Guanyîn|raden"] = { 0, 4, -15, 63 },
			["Radendznuts|raden"] = { 0, 4, -14, 65 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 38 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 202 },
			["Killstrike|immerseus"] = { 2, 0, 5, 203 },
			["Cconsequence|raden"] = { 1, 0, 7, 245 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 252 },
			["Firephantom|immerseus"] = { 0, 1, -1, 145 },
			["Møønzx|galakras"] = { 0, 1, -13, 310 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 271 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 237 },
			["ßxß|raden"] = { 5, 2, -26, 38 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 24 },
			["Guanyîn|raden"] = { 0, 4, -15, 63 },
			["Radendznuts|raden"] = { 0, 4, -14, 65 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 38 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 202 },
			["Killstrike|immerseus"] = { 2, 0, 5, 203 },
			["Cconsequence|raden"] = { 1, 0, 7, 245 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 252 },
			["Firephantom|immerseus"] = { 0, 1, -1, 145 },
			["Møønzx|galakras"] = { 0, 1, -13, 310 },
			["Thughero|raden"] = { 1, 0, 4, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ecafkcufhi|raden"] = { 13, 12, 33, 252 },
			["Guanyîn|raden"] = { 8, 15, -38, 63 },
			["Roach|raden"] = { 12, 7, 66, 1236 },
			["Radendznuts|raden"] = { 5, 11, -32, 65 },
			["Holidayhamii|pagle"] = { 5, 10, 16, 24 },
			["Äñtòñçhígûrh|raden"] = { 11, 3, 64, 1015 },
			["Virtuoso|raden"] = { 11, 3, 64, 1015 },
			["Atiko|galakras"] = { 4, 9, -32, 1096 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 999 },
			["Lukew|pagle"] = { 8, 5, 32, 1082 },
			["Zuragoo|pagle"] = { 4, 9, -50, 1097 },
			["Wongers|raden"] = { 6, 6, 7, 1082 },
			["Aleves|pagle"] = { 9, 2, 110, 1091 },
			["Anytips|pagle"] = { 5, 6, -1, 1142 },
			["Nilio|raden"] = { 5, 6, 20, 1099 },
			["Champmage|raden"] = { 10, 0, 45, 1399 },
			["Drogon|immerseus"] = { 3, 7, -25, 1320 },
			["Heriberto|pagle"] = { 2, 8, 18, 1341 },
			["Statticw|arugal-au"] = { 7, 3, -7, 944 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 1320 },
			["Mwgødx|raden"] = { 7, 2, 30, 1212 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 1185 },
			["Drzynphd|raden"] = { 8, 0, 31, 1309 },
			["ßxß|raden"] = { 6, 2, -23, 38 },
			["Teatable|raden"] = { 8, 0, 32, 1308 },
			["Møønzx|galakras"] = { 6, 1, 11, 310 },
			["Nikotina|galakras"] = { 6, 1, 40, 271 },
			["Pisch|arugal-au"] = { 3, 4, 2, 989 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 237 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 1185 },
			["Bigf|arugal-au"] = { 3, 3, 64, 998 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 1240 },
			["Rëyy|raden"] = { 2, 4, -19, 1203 },
			["Sashastorm|pagle"] = { 1, 4, 21, 1122 },
			["Daddypompum|raden"] = { 1, 3, 23, 1185 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 988 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 1033 },
			["Lockiecan|pagle"] = { 0, 4, 0, 1214 },
			["Putinga|pagle"] = { 2, 2, 10, 1341 },
			["Spongeboby|pagle"] = { 1, 3, -8, 1194 },
			["Tigrexwp|raden"] = { 1, 3, -29, 1365 },
			["Untaked|pagle"] = { 0, 4, -4, 1365 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 1005 },
			["Fabermors|pagle"] = { 1, 2, 8, 1365 },
			["Fctry|raden"] = { 1, 2, -3, 1219 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 1297 },
			["Mikaylaa|raden"] = { 1, 2, -9, 1258 },
			["Natalia|raden"] = { 0, 3, -8, 1117 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 38 },
			["Voiddotty|galakras"] = { 1, 2, 12, 1112 },
			["Whisper|raden"] = { 1, 2, 17, 1365 },
			["Xatyka|pagle"] = { 1, 2, -7, 1365 },
			["Artlight|nazgrim"] = { 0, 2, -8, 1365 },
			["Charleez|nazgrim"] = { 0, 2, -14, 1005 },
			["Chotter|pagle"] = { 0, 2, -6, 1312 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 202 },
			["Killstrike|immerseus"] = { 2, 0, 5, 203 },
			["Livingsteak|galakras"] = { 0, 2, -7, 1154 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 1005 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 1392 },
			["Nopants|raden"] = { 0, 2, 0, 1250 },
			["Prettigood|raden"] = { 1, 1, -11, 1352 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 1272 },
			["Tastetheshot|raden"] = { 1, 1, -9, 1351 },
			["Xatica|pagle"] = { 2, 0, 15, 1393 },
			["Cconsequence|raden"] = { 1, 0, 7, 245 },
			["Firephantom|immerseus"] = { 0, 1, -1, 145 },
			["Kaijoü|raden"] = { 1, 0, 4, 1353 },
			["Larvá|raden"] = { 0, 1, -14, 1365 },
			["Miposhká|raden"] = { 1, 0, 2, 1185 },
			["Roaches|raden"] = { 0, 1, 0, 1005 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 1062 },
			["Thughero|raden"] = { 1, 0, 4, 645 },
		},
	},
}

