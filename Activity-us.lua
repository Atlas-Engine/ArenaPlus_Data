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
	built = 1796256000,
	builtText = "2026-12-02 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Firephantom|immerseus"] = { 0, 1, -1, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 151 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 116 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 82 },
			["Killstrike|immerseus"] = { 2, 0, 5, 83 },
			["Cconsequence|raden"] = { 1, 0, 7, 125 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 132 },
			["Firephantom|immerseus"] = { 0, 1, -1, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 151 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 116 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 82 },
			["Killstrike|immerseus"] = { 2, 0, 5, 83 },
			["Cconsequence|raden"] = { 1, 0, 7, 125 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 132 },
			["Firephantom|immerseus"] = { 0, 1, -1, 25 },
			["Møønzx|galakras"] = { 0, 1, -13, 190 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 6, 1, 11, 190 },
			["Nikotina|galakras"] = { 6, 1, 40, 151 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 116 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 82 },
			["Killstrike|immerseus"] = { 2, 0, 5, 83 },
			["Cconsequence|raden"] = { 1, 0, 7, 125 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 132 },
			["Firephantom|immerseus"] = { 0, 1, -1, 25 },
			["Thughero|raden"] = { 1, 0, 4, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 18, 7, 36, 895 },
			["Ecafkcufhi|raden"] = { 13, 12, 33, 132 },
			["Virtuoso|raden"] = { 18, 7, 36, 895 },
			["Guanyîn|raden"] = { 8, 11, -23, 1037 },
			["Roach|raden"] = { 12, 7, 66, 1116 },
			["Atiko|galakras"] = { 4, 9, -32, 976 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 879 },
			["Lukew|pagle"] = { 8, 5, 32, 962 },
			["Zuragoo|pagle"] = { 4, 9, -50, 977 },
			["Radendznuts|raden"] = { 5, 7, -18, 1093 },
			["Wongers|raden"] = { 6, 6, 7, 962 },
			["Aleves|pagle"] = { 9, 2, 110, 971 },
			["Anytips|pagle"] = { 5, 6, -1, 1022 },
			["Nilio|raden"] = { 5, 6, 20, 979 },
			["Champmage|raden"] = { 10, 0, 45, 1278 },
			["Drogon|immerseus"] = { 3, 7, -25, 1200 },
			["Heriberto|pagle"] = { 2, 8, 18, 1221 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 885 },
			["Statticw|arugal-au"] = { 7, 3, -7, 824 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 1200 },
			["Mwgødx|raden"] = { 7, 2, 30, 1092 },
			["Savvy|immerseus"] = { 4, 5, 20, 1419 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 1065 },
			["Drzynphd|raden"] = { 8, 0, 31, 1189 },
			["Littlesneky|pagle"] = { 4, 4, 49, 1418 },
			["Teatable|raden"] = { 8, 0, 32, 1187 },
			["Møønzx|galakras"] = { 6, 1, 11, 190 },
			["Nikotina|galakras"] = { 6, 1, 40, 151 },
			["Pisch|arugal-au"] = { 3, 4, 2, 868 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 116 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 1065 },
			["Bigf|arugal-au"] = { 3, 3, 64, 878 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 1120 },
			["Rëyy|raden"] = { 2, 4, -19, 1083 },
			["Sashastorm|pagle"] = { 1, 4, 21, 1002 },
			["Tigrexwp|raden"] = { 1, 4, -38, 1245 },
			["Aarôn|raden"] = { 2, 2, 1, 1358 },
			["Çøld|pagle"] = { 2, 2, 42, 1379 },
			["Daddypompum|raden"] = { 1, 3, 23, 1065 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 868 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 913 },
			["Lockiecan|pagle"] = { 0, 4, 0, 1094 },
			["Lunchmeat|nazgrim"] = { 1, 3, -20, 1425 },
			["Putinga|pagle"] = { 2, 2, 10, 1221 },
			["Spongeboby|pagle"] = { 1, 3, -8, 1074 },
			["Untaked|pagle"] = { 0, 4, -4, 1245 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 885 },
			["Fabermors|pagle"] = { 1, 2, 8, 1245 },
			["Fctry|raden"] = { 1, 2, -3, 1099 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 1177 },
			["Mikaylaa|raden"] = { 1, 2, -9, 1138 },
			["Natalia|raden"] = { 0, 3, -8, 997 },
			["Voiddotty|galakras"] = { 1, 2, 12, 992 },
			["Whisper|raden"] = { 1, 2, 17, 1245 },
			["Xatyka|pagle"] = { 1, 2, -7, 1245 },
			["Artlight|nazgrim"] = { 0, 2, -8, 1245 },
			["Charleez|nazgrim"] = { 0, 2, -14, 885 },
			["Chotter|pagle"] = { 0, 2, -6, 1192 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 82 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 1353 },
			["Killstrike|immerseus"] = { 2, 0, 5, 83 },
			["Livingsteak|galakras"] = { 0, 2, -7, 1034 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 885 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 1272 },
			["Nopants|raden"] = { 0, 2, 0, 1130 },
			["Prettigood|raden"] = { 1, 1, -11, 1232 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 1152 },
			["Tastetheshot|raden"] = { 1, 1, -9, 1231 },
			["Xatica|pagle"] = { 2, 0, 15, 1273 },
			["Cconsequence|raden"] = { 1, 0, 7, 125 },
			["Firephantom|immerseus"] = { 0, 1, -1, 25 },
			["Kaijoü|raden"] = { 1, 0, 4, 1233 },
			["Larvá|raden"] = { 0, 1, -14, 1245 },
			["Miposhká|raden"] = { 1, 0, 2, 1065 },
			["Roaches|raden"] = { 0, 1, 0, 885 },
			["ßxß|raden"] = { 1, 0, 3, 1065 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 942 },
			["Thughero|raden"] = { 1, 0, 4, 525 },
		},
	},
}

