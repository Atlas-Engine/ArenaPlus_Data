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
	built = 1796248792,
	builtText = "2026-12-02 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 31 },
			["Shieldzx|lei-shen"] = { 5, 0, 37, 45 },
			["Cconsequence|raden"] = { 1, 0, 7, 5 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 31 },
			["Shieldzx|lei-shen"] = { 5, 0, 37, 45 },
			["Cconsequence|raden"] = { 1, 0, 7, 5 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 12 },
			["Møønzx|galakras"] = { 0, 1, -13, 70 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 6, 1, 40, 31 },
			["Shieldzx|lei-shen"] = { 5, 0, 37, 45 },
			["Cconsequence|raden"] = { 1, 0, 7, 5 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 12 },
			["Møønzx|galakras"] = { 0, 1, -13, 70 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 6, 1, 11, 70 },
			["Nikotina|galakras"] = { 6, 1, 40, 31 },
			["Shieldzx|lei-shen"] = { 5, 0, 37, 45 },
			["Statticw|arugal-au"] = { 2, 1, 4, 704 },
			["Cconsequence|raden"] = { 1, 0, 7, 5 },
			["Ecafkcufhi|raden"] = { 1, 0, 3, 12 },
			["Thughero|raden"] = { 1, 0, 4, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ecafkcufhi|raden"] = { 14, 13, 38, 12 },
			["Äñtòñçhígûrh|raden"] = { 18, 7, 36, 775 },
			["Virtuoso|raden"] = { 18, 7, 36, 775 },
			["Guanyîn|raden"] = { 8, 11, -23, 917 },
			["Roach|raden"] = { 12, 7, 66, 996 },
			["Atiko|galakras"] = { 4, 9, -32, 856 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 759 },
			["Lukew|pagle"] = { 8, 5, 32, 842 },
			["Zuragoo|pagle"] = { 4, 9, -50, 857 },
			["Radendznuts|raden"] = { 5, 7, -18, 973 },
			["Wongers|raden"] = { 6, 6, 7, 842 },
			["Aleves|pagle"] = { 9, 2, 110, 851 },
			["Anytips|pagle"] = { 5, 6, -1, 901 },
			["Nilio|raden"] = { 5, 6, 20, 859 },
			["Champmage|raden"] = { 10, 0, 45, 1158 },
			["Drogon|immerseus"] = { 3, 7, -25, 1080 },
			["Heriberto|pagle"] = { 2, 8, 18, 1101 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 765 },
			["Statticw|arugal-au"] = { 7, 3, -7, 704 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 1080 },
			["Mwgødx|raden"] = { 7, 2, 30, 972 },
			["Savvy|immerseus"] = { 4, 5, 20, 1298 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 945 },
			["Drzynphd|raden"] = { 8, 0, 31, 1068 },
			["Littlesneky|pagle"] = { 4, 4, 49, 1298 },
			["Teatable|raden"] = { 8, 0, 32, 1067 },
			["Møønzx|galakras"] = { 6, 1, 11, 70 },
			["Nikotina|galakras"] = { 6, 1, 40, 31 },
			["Pisch|arugal-au"] = { 3, 4, 2, 748 },
			["Rëyy|raden"] = { 3, 4, -12, 963 },
			["Tigrexwp|raden"] = { 2, 5, -49, 1125 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 945 },
			["Bigf|arugal-au"] = { 3, 3, 64, 758 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 1000 },
			["Sashastorm|pagle"] = { 1, 4, 21, 882 },
			["Shieldzx|lei-shen"] = { 5, 0, 37, 45 },
			["Aarôn|raden"] = { 2, 2, 1, 1238 },
			["Çøld|pagle"] = { 2, 2, 42, 1259 },
			["Daddypompum|raden"] = { 1, 3, 23, 945 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 748 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 793 },
			["Lockiecan|pagle"] = { 0, 4, 0, 974 },
			["Lunchmeat|nazgrim"] = { 1, 3, -20, 1305 },
			["Putinga|pagle"] = { 2, 2, 10, 1101 },
			["Spongeboby|pagle"] = { 1, 3, -8, 953 },
			["Untaked|pagle"] = { 0, 4, -4, 1125 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 765 },
			["Cconsequence|raden"] = { 1, 2, -5, 5 },
			["Fabermors|pagle"] = { 1, 2, 8, 1125 },
			["Fctry|raden"] = { 1, 2, -3, 979 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 1057 },
			["Mikaylaa|raden"] = { 1, 2, -9, 1018 },
			["Natalia|raden"] = { 0, 3, -8, 877 },
			["Voiddotty|galakras"] = { 1, 2, 12, 872 },
			["Whisper|raden"] = { 1, 2, 17, 1125 },
			["Xatyka|pagle"] = { 1, 2, -7, 1125 },
			["Artlight|nazgrim"] = { 0, 2, -8, 1125 },
			["Charleez|nazgrim"] = { 0, 2, -14, 765 },
			["Chotter|pagle"] = { 0, 2, -6, 1072 },
			["Cursedblood|pagle"] = { 1, 1, 16, 1363 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 1233 },
			["Livingsteak|galakras"] = { 0, 2, -7, 914 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 765 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 1152 },
			["Nopants|raden"] = { 0, 2, 0, 1010 },
			["Pedreirø|nazgrim"] = { 2, 0, 19, 1387 },
			["Prettigood|raden"] = { 1, 1, -11, 1112 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 1032 },
			["Tastetheshot|raden"] = { 1, 1, -9, 1111 },
			["Xatica|pagle"] = { 2, 0, 15, 1153 },
			["Dunkyb|raden"] = { 1, 0, 8, 1406 },
			["Iljpll|pagle"] = { 0, 1, -4, 1343 },
			["Kaijoü|raden"] = { 1, 0, 4, 1113 },
			["Larvá|raden"] = { 0, 1, -14, 1125 },
			["Miposhká|raden"] = { 1, 0, 2, 945 },
			["Roaches|raden"] = { 0, 1, 0, 765 },
			["ßxß|raden"] = { 1, 0, 3, 945 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 822 },
			["Thughero|raden"] = { 1, 0, 4, 405 },
		},
	},
}

