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
	built = 1796252391,
	builtText = "2026-12-02 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 2, 0, 2, 22 },
			["Killstrike|immerseus"] = { 2, 0, 5, 23 },
			["Shieldzx|lei-shen"] = { 1, 1, 2, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 91 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 56 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 22 },
			["Killstrike|immerseus"] = { 2, 0, 5, 23 },
			["Cconsequence|raden"] = { 1, 0, 7, 65 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 72 },
			["Møønzx|galakras"] = { 0, 1, -13, 130 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 91 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 56 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 22 },
			["Killstrike|immerseus"] = { 2, 0, 5, 23 },
			["Cconsequence|raden"] = { 1, 0, 7, 65 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 72 },
			["Møønzx|galakras"] = { 0, 1, -13, 130 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 6, 1, 11, 130 },
			["Nikotina|galakras"] = { 6, 1, 40, 91 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 56 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 22 },
			["Killstrike|immerseus"] = { 2, 0, 5, 23 },
			["Cconsequence|raden"] = { 1, 0, 7, 65 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 72 },
			["Thughero|raden"] = { 1, 0, 4, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 18, 7, 36, 835 },
			["Ecafkcufhi|raden"] = { 13, 12, 33, 72 },
			["Virtuoso|raden"] = { 18, 7, 36, 835 },
			["Guanyîn|raden"] = { 8, 11, -23, 977 },
			["Roach|raden"] = { 12, 7, 66, 1056 },
			["Atiko|galakras"] = { 4, 9, -32, 916 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 819 },
			["Lukew|pagle"] = { 8, 5, 32, 902 },
			["Zuragoo|pagle"] = { 4, 9, -50, 917 },
			["Radendznuts|raden"] = { 5, 7, -18, 1033 },
			["Wongers|raden"] = { 6, 6, 7, 902 },
			["Aleves|pagle"] = { 9, 2, 110, 911 },
			["Anytips|pagle"] = { 5, 6, -1, 961 },
			["Nilio|raden"] = { 5, 6, 20, 919 },
			["Champmage|raden"] = { 10, 0, 45, 1218 },
			["Drogon|immerseus"] = { 3, 7, -25, 1140 },
			["Heriberto|pagle"] = { 2, 8, 18, 1161 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 825 },
			["Statticw|arugal-au"] = { 7, 3, -7, 764 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 1140 },
			["Mwgødx|raden"] = { 7, 2, 30, 1032 },
			["Savvy|immerseus"] = { 4, 5, 20, 1358 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 1005 },
			["Drzynphd|raden"] = { 8, 0, 31, 1128 },
			["Littlesneky|pagle"] = { 4, 4, 49, 1358 },
			["Teatable|raden"] = { 8, 0, 32, 1127 },
			["Møønzx|galakras"] = { 6, 1, 11, 130 },
			["Nikotina|galakras"] = { 6, 1, 40, 91 },
			["Pisch|arugal-au"] = { 3, 4, 2, 808 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 56 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 1005 },
			["Bigf|arugal-au"] = { 3, 3, 64, 818 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 1060 },
			["Rëyy|raden"] = { 2, 4, -19, 1023 },
			["Sashastorm|pagle"] = { 1, 4, 21, 942 },
			["Tigrexwp|raden"] = { 1, 4, -38, 1185 },
			["Aarôn|raden"] = { 2, 2, 1, 1298 },
			["Çøld|pagle"] = { 2, 2, 42, 1319 },
			["Daddypompum|raden"] = { 1, 3, 23, 1005 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 808 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 853 },
			["Lockiecan|pagle"] = { 0, 4, 0, 1034 },
			["Lunchmeat|nazgrim"] = { 1, 3, -20, 1365 },
			["Putinga|pagle"] = { 2, 2, 10, 1161 },
			["Spongeboby|pagle"] = { 1, 3, -8, 1013 },
			["Untaked|pagle"] = { 0, 4, -4, 1185 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 825 },
			["Fabermors|pagle"] = { 1, 2, 8, 1185 },
			["Fctry|raden"] = { 1, 2, -3, 1039 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 1117 },
			["Mikaylaa|raden"] = { 1, 2, -9, 1078 },
			["Natalia|raden"] = { 0, 3, -8, 937 },
			["Voiddotty|galakras"] = { 1, 2, 12, 931 },
			["Whisper|raden"] = { 1, 2, 17, 1185 },
			["Xatyka|pagle"] = { 1, 2, -7, 1185 },
			["Artlight|nazgrim"] = { 0, 2, -8, 1185 },
			["Charleez|nazgrim"] = { 0, 2, -14, 825 },
			["Chotter|pagle"] = { 0, 2, -6, 1132 },
			["Cursedblood|pagle"] = { 1, 1, 16, 1423 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 22 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 1293 },
			["Killstrike|immerseus"] = { 2, 0, 5, 23 },
			["Livingsteak|galakras"] = { 0, 2, -7, 974 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 825 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 1212 },
			["Nopants|raden"] = { 0, 2, 0, 1070 },
			["Prettigood|raden"] = { 1, 1, -11, 1172 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 1092 },
			["Tastetheshot|raden"] = { 1, 1, -9, 1171 },
			["Xatica|pagle"] = { 2, 0, 15, 1213 },
			["Cconsequence|raden"] = { 1, 0, 7, 65 },
			["Iljpll|pagle"] = { 0, 1, -4, 1403 },
			["Kaijoü|raden"] = { 1, 0, 4, 1173 },
			["Larvá|raden"] = { 0, 1, -14, 1185 },
			["Miposhká|raden"] = { 1, 0, 2, 1005 },
			["Roaches|raden"] = { 0, 1, 0, 825 },
			["ßxß|raden"] = { 1, 0, 3, 1005 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 882 },
			["Thughero|raden"] = { 1, 0, 4, 465 },
		},
	},
}

