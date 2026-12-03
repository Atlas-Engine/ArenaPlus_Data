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
	built = 1796259596,
	builtText = "2026-12-02 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 2, 0, 2, 142 },
			["Killstrike|immerseus"] = { 2, 0, 5, 143 },
			["Shieldzx|lei-shen"] = { 1, 1, 2, 176 },
			["Firephantom|immerseus"] = { 0, 1, -1, 85 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 211 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 176 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 142 },
			["Killstrike|immerseus"] = { 2, 0, 5, 143 },
			["Cconsequence|raden"] = { 1, 0, 7, 185 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 192 },
			["Firephantom|immerseus"] = { 0, 1, -1, 85 },
			["Møønzx|galakras"] = { 0, 1, -13, 250 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 6, 1, 11, 250 },
			["Nikotina|galakras"] = { 6, 1, 40, 211 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 176 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 142 },
			["Killstrike|immerseus"] = { 2, 0, 5, 143 },
			["Cconsequence|raden"] = { 1, 0, 7, 185 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 192 },
			["Firephantom|immerseus"] = { 0, 1, -1, 85 },
			["Thughero|raden"] = { 1, 0, 4, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ecafkcufhi|raden"] = { 13, 12, 33, 192 },
			["Äñtòñçhígûrh|raden"] = { 13, 6, 27, 955 },
			["Guanyîn|raden"] = { 8, 11, -23, 1097 },
			["Roach|raden"] = { 12, 7, 66, 1176 },
			["Virtuoso|raden"] = { 13, 6, 27, 955 },
			["Atiko|galakras"] = { 4, 9, -32, 1036 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 939 },
			["Lukew|pagle"] = { 8, 5, 32, 1022 },
			["Zuragoo|pagle"] = { 4, 9, -50, 1037 },
			["Radendznuts|raden"] = { 5, 7, -18, 1153 },
			["Wongers|raden"] = { 6, 6, 7, 1022 },
			["Aleves|pagle"] = { 9, 2, 110, 1031 },
			["Anytips|pagle"] = { 5, 6, -1, 1082 },
			["Nilio|raden"] = { 5, 6, 20, 1039 },
			["Champmage|raden"] = { 10, 0, 45, 1338 },
			["Drogon|immerseus"] = { 3, 7, -25, 1260 },
			["Heriberto|pagle"] = { 2, 8, 18, 1281 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 945 },
			["Statticw|arugal-au"] = { 7, 3, -7, 884 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 1260 },
			["Mwgødx|raden"] = { 7, 2, 30, 1152 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 1125 },
			["Drzynphd|raden"] = { 8, 0, 31, 1249 },
			["Teatable|raden"] = { 8, 0, 32, 1247 },
			["Møønzx|galakras"] = { 6, 1, 11, 250 },
			["Nikotina|galakras"] = { 6, 1, 40, 211 },
			["Pisch|arugal-au"] = { 3, 4, 2, 928 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 176 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 1125 },
			["Bigf|arugal-au"] = { 3, 3, 64, 938 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 1180 },
			["Rëyy|raden"] = { 2, 4, -19, 1143 },
			["Sashastorm|pagle"] = { 1, 4, 21, 1062 },
			["Çøld|pagle"] = { 2, 2, 42, 1439 },
			["Daddypompum|raden"] = { 1, 3, 23, 1125 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 928 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 973 },
			["Lockiecan|pagle"] = { 0, 4, 0, 1154 },
			["Putinga|pagle"] = { 2, 2, 10, 1281 },
			["Spongeboby|pagle"] = { 1, 3, -8, 1133 },
			["Tigrexwp|raden"] = { 1, 3, -29, 1305 },
			["Untaked|pagle"] = { 0, 4, -4, 1305 },
			["Aarôn|raden"] = { 2, 1, 10, 1418 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 945 },
			["Fabermors|pagle"] = { 1, 2, 8, 1305 },
			["Fctry|raden"] = { 1, 2, -3, 1159 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 1237 },
			["Mikaylaa|raden"] = { 1, 2, -9, 1198 },
			["Natalia|raden"] = { 0, 3, -8, 1057 },
			["Voiddotty|galakras"] = { 1, 2, 12, 1052 },
			["Whisper|raden"] = { 1, 2, 17, 1305 },
			["Xatyka|pagle"] = { 1, 2, -7, 1305 },
			["Artlight|nazgrim"] = { 0, 2, -8, 1305 },
			["Charleez|nazgrim"] = { 0, 2, -14, 945 },
			["Chotter|pagle"] = { 0, 2, -6, 1252 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 142 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 1413 },
			["Killstrike|immerseus"] = { 2, 0, 5, 143 },
			["Livingsteak|galakras"] = { 0, 2, -7, 1094 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 945 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 1332 },
			["Nopants|raden"] = { 0, 2, 0, 1190 },
			["Prettigood|raden"] = { 1, 1, -11, 1292 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 1212 },
			["Tastetheshot|raden"] = { 1, 1, -9, 1291 },
			["Xatica|pagle"] = { 2, 0, 15, 1333 },
			["Cconsequence|raden"] = { 1, 0, 7, 185 },
			["Firephantom|immerseus"] = { 0, 1, -1, 85 },
			["Kaijoü|raden"] = { 1, 0, 4, 1293 },
			["Larvá|raden"] = { 0, 1, -14, 1305 },
			["Miposhká|raden"] = { 1, 0, 2, 1125 },
			["Roaches|raden"] = { 0, 1, 0, 945 },
			["ßxß|raden"] = { 1, 0, 3, 1125 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 1002 },
			["Thughero|raden"] = { 1, 0, 4, 585 },
		},
	},
}

