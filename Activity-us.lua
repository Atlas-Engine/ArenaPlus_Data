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
	built = 1796245200,
	builtText = "2026-12-02 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 0, 1, -13, 10 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 0, 1, -13, 10 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 0, 1, -13, 10 },
			["Thughero|raden"] = { 1, 0, 4, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 11, 3, 64, 715 },
			["Virtuoso|raden"] = { 11, 3, 64, 715 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 705 },
			["Statticw|arugal-au"] = { 7, 3, -7, 644 },
			["Møønzx|galakras"] = { 6, 1, 11, 10 },
			["Bigf|arugal-au"] = { 3, 3, 64, 698 },
			["Juicedaddy|pagle"] = { 3, 3, -12, 699 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 688 },
			["Pisch|arugal-au"] = { 1, 3, -10, 688 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 705 },
			["Charleez|nazgrim"] = { 0, 2, -14, 705 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 705 },
			["Roaches|raden"] = { 0, 1, 0, 705 },
			["Thughero|raden"] = { 1, 0, 4, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ecafkcufhi|raden"] = { 13, 13, 35, 873 },
			["Äñtòñçhígûrh|raden"] = { 18, 7, 36, 715 },
			["Virtuoso|raden"] = { 18, 7, 36, 715 },
			["Guanyîn|raden"] = { 8, 11, -23, 857 },
			["Roach|raden"] = { 12, 7, 66, 936 },
			["Atiko|galakras"] = { 4, 9, -32, 796 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 699 },
			["Lukew|pagle"] = { 8, 5, 32, 782 },
			["Zuragoo|pagle"] = { 4, 9, -50, 797 },
			["Radendznuts|raden"] = { 5, 7, -18, 913 },
			["Wongers|raden"] = { 6, 6, 7, 782 },
			["Aleves|pagle"] = { 9, 2, 110, 791 },
			["Anytips|pagle"] = { 5, 6, -1, 842 },
			["Nilio|raden"] = { 5, 6, 20, 799 },
			["Savvy|immerseus"] = { 4, 7, 14, 1239 },
			["Champmage|raden"] = { 10, 0, 45, 1098 },
			["Drogon|immerseus"] = { 3, 7, -25, 1020 },
			["Heriberto|pagle"] = { 2, 8, 18, 1041 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 705 },
			["Rëyy|raden"] = { 6, 4, 5, 903 },
			["Statticw|arugal-au"] = { 7, 3, -7, 644 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 1020 },
			["Mwgødx|raden"] = { 7, 2, 30, 912 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 885 },
			["Drzynphd|raden"] = { 8, 0, 31, 1009 },
			["Littlesneky|pagle"] = { 4, 4, 49, 1238 },
			["Teatable|raden"] = { 8, 0, 32, 1007 },
			["Møønzx|galakras"] = { 6, 1, 11, 10 },
			["Pisch|arugal-au"] = { 3, 4, 2, 688 },
			["Tigrexwp|raden"] = { 2, 5, -49, 1065 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 885 },
			["Bigf|arugal-au"] = { 3, 3, 64, 698 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 940 },
			["Cconsequence|raden"] = { 1, 4, -24, 1379 },
			["Pablosanchez|raden"] = { 1, 4, -17, 1382 },
			["Sashastorm|pagle"] = { 1, 4, 21, 822 },
			["Aarôn|raden"] = { 2, 2, 1, 1178 },
			["Alarayia|raden"] = { 4, 0, 36, 1407 },
			["Çøld|pagle"] = { 2, 2, 42, 1199 },
			["Daddypompum|raden"] = { 1, 3, 23, 885 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 688 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 733 },
			["Lockiecan|pagle"] = { 0, 4, 0, 914 },
			["Lunchmeat|nazgrim"] = { 1, 3, -20, 1245 },
			["Putinga|pagle"] = { 2, 2, 10, 1041 },
			["Spongeboby|pagle"] = { 1, 3, -8, 894 },
			["Untaked|pagle"] = { 0, 4, -4, 1065 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 705 },
			["Fabermors|pagle"] = { 1, 2, 8, 1065 },
			["Fctry|raden"] = { 1, 2, -3, 919 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 997 },
			["Mikaylaa|raden"] = { 1, 2, -9, 958 },
			["Natalia|raden"] = { 0, 3, -8, 817 },
			["Voiddotty|galakras"] = { 1, 2, 12, 812 },
			["Whisper|raden"] = { 1, 2, 17, 1065 },
			["Xatyka|pagle"] = { 1, 2, -7, 1065 },
			["Artlight|nazgrim"] = { 0, 2, -8, 1065 },
			["Charleez|nazgrim"] = { 0, 2, -14, 705 },
			["Chotter|pagle"] = { 0, 2, -6, 1012 },
			["Cursedblood|pagle"] = { 1, 1, 16, 1303 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 1173 },
			["Livingsteak|galakras"] = { 0, 2, -7, 854 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 705 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 1092 },
			["Nopants|raden"] = { 0, 2, 0, 950 },
			["Pedreirø|nazgrim"] = { 2, 0, 19, 1328 },
			["Prettigood|raden"] = { 1, 1, -11, 1052 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 972 },
			["Tastetheshot|raden"] = { 1, 1, -9, 1051 },
			["Xatica|pagle"] = { 2, 0, 15, 1093 },
			["Dunkyb|raden"] = { 1, 0, 8, 1346 },
			["Iljpll|pagle"] = { 0, 1, -4, 1283 },
			["Kaijoü|raden"] = { 1, 0, 4, 1053 },
			["Larvá|raden"] = { 0, 1, -14, 1065 },
			["Miposhká|raden"] = { 1, 0, 2, 885 },
			["Roaches|raden"] = { 0, 1, 0, 705 },
			["ßxß|raden"] = { 1, 0, 3, 885 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 762 },
			["Thughero|raden"] = { 1, 0, 4, 345 },
		},
	},
}

