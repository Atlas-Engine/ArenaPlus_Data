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
	built = 1796241594,
	builtText = "2026-12-02 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 6, 0, 24, 360 },
			["Thughero|raden"] = { 1, 0, 4, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 11, 3, 64, 655 },
			["Virtuoso|raden"] = { 11, 3, 64, 655 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 645 },
			["Statticw|arugal-au"] = { 7, 3, -7, 584 },
			["Bigf|arugal-au"] = { 3, 3, 64, 638 },
			["Juicedaddy|pagle"] = { 3, 3, -12, 639 },
			["Møønzx|galakras"] = { 6, 0, 24, 360 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 628 },
			["Pisch|arugal-au"] = { 1, 3, -10, 628 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 645 },
			["Judaahh|arugal-au"] = { 0, 3, -20, 673 },
			["Charleez|nazgrim"] = { 0, 2, -14, 645 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 645 },
			["Roaches|raden"] = { 0, 1, 0, 645 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 702 },
			["Thughero|raden"] = { 1, 0, 4, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ecafkcufhi|raden"] = { 13, 13, 35, 812 },
			["Äñtòñçhígûrh|raden"] = { 18, 7, 36, 655 },
			["Virtuoso|raden"] = { 18, 7, 36, 655 },
			["Guanyîn|raden"] = { 8, 11, -23, 797 },
			["Roach|raden"] = { 12, 7, 66, 876 },
			["Atiko|galakras"] = { 4, 9, -32, 736 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 639 },
			["Lukew|pagle"] = { 8, 5, 32, 722 },
			["Nikotina|galakras"] = { 13, 0, 75, 1415 },
			["Zuragoo|pagle"] = { 4, 9, -50, 737 },
			["Radendznuts|raden"] = { 5, 7, -18, 853 },
			["Wongers|raden"] = { 6, 6, 7, 722 },
			["Aleves|pagle"] = { 9, 2, 110, 731 },
			["Anytips|pagle"] = { 5, 6, -1, 782 },
			["Nilio|raden"] = { 5, 6, 20, 739 },
			["Savvy|immerseus"] = { 4, 7, 14, 1179 },
			["Champmage|raden"] = { 10, 0, 45, 1038 },
			["Drogon|immerseus"] = { 3, 7, -25, 960 },
			["Heriberto|pagle"] = { 2, 8, 18, 981 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 645 },
			["Rëyy|raden"] = { 6, 4, 5, 843 },
			["Statticw|arugal-au"] = { 7, 3, -7, 584 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 960 },
			["Mwgødx|raden"] = { 7, 2, 30, 852 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 825 },
			["Drzynphd|raden"] = { 8, 0, 31, 949 },
			["Littlesneky|pagle"] = { 4, 4, 49, 1178 },
			["Teatable|raden"] = { 8, 0, 32, 947 },
			["Pisch|arugal-au"] = { 3, 4, 2, 628 },
			["Tigrexwp|raden"] = { 2, 5, -49, 1005 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 825 },
			["Bigf|arugal-au"] = { 3, 3, 64, 638 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 880 },
			["Møønzx|galakras"] = { 6, 0, 24, 360 },
			["Cconsequence|raden"] = { 1, 4, -24, 1319 },
			["Pablosanchez|raden"] = { 1, 4, -17, 1322 },
			["Sashastorm|pagle"] = { 1, 4, 21, 762 },
			["Aarôn|raden"] = { 2, 2, 1, 1118 },
			["Alarayia|raden"] = { 4, 0, 36, 1347 },
			["Çøld|pagle"] = { 2, 2, 42, 1139 },
			["Daddypompum|raden"] = { 1, 3, 23, 825 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 628 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 673 },
			["Lockiecan|pagle"] = { 0, 4, 0, 854 },
			["Lunchmeat|nazgrim"] = { 1, 3, -20, 1185 },
			["Putinga|pagle"] = { 2, 2, 10, 981 },
			["Spongeboby|pagle"] = { 1, 3, -8, 833 },
			["Untaked|pagle"] = { 0, 4, -4, 1005 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 645 },
			["Fabermors|pagle"] = { 1, 2, 8, 1005 },
			["Fctry|raden"] = { 1, 2, -3, 859 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 937 },
			["Mikaylaa|raden"] = { 1, 2, -9, 898 },
			["Natalia|raden"] = { 0, 3, -8, 757 },
			["Voiddotty|galakras"] = { 1, 2, 12, 752 },
			["Whisper|raden"] = { 1, 2, 17, 1005 },
			["Xatyka|pagle"] = { 1, 2, -7, 1005 },
			["Artlight|nazgrim"] = { 0, 2, -8, 1005 },
			["Charleez|nazgrim"] = { 0, 2, -14, 645 },
			["Chotter|pagle"] = { 0, 2, -6, 952 },
			["Cursedblood|pagle"] = { 1, 1, 16, 1243 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 1113 },
			["Livingsteak|galakras"] = { 0, 2, -7, 794 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 645 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 1032 },
			["Nopants|raden"] = { 0, 2, 0, 890 },
			["Pedreirø|nazgrim"] = { 2, 0, 19, 1268 },
			["Prettigood|raden"] = { 1, 1, -11, 992 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 912 },
			["Tastetheshot|raden"] = { 1, 1, -9, 991 },
			["Xatica|pagle"] = { 2, 0, 15, 1033 },
			["Dunkyb|raden"] = { 1, 0, 8, 1286 },
			["Iljpll|pagle"] = { 0, 1, -4, 1223 },
			["Kaijoü|raden"] = { 1, 0, 4, 993 },
			["Larvá|raden"] = { 0, 1, -14, 1005 },
			["Miposhká|raden"] = { 1, 0, 2, 825 },
			["Roaches|raden"] = { 0, 1, 0, 645 },
			["ßxß|raden"] = { 1, 0, 3, 825 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 702 },
			["Thughero|raden"] = { 1, 0, 4, 285 },
		},
	},
}

