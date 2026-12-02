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
	built = 1796237992,
	builtText = "2026-12-02 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 6, 0, 24, 300 },
			["Thughero|raden"] = { 1, 0, 4, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 11, 3, 64, 595 },
			["Virtuoso|raden"] = { 11, 3, 64, 595 },
			["Atiko|galakras"] = { 4, 9, -32, 676 },
			["Zuragoo|pagle"] = { 4, 9, -50, 677 },
			["Wongers|raden"] = { 6, 6, 7, 662 },
			["Aleves|pagle"] = { 9, 2, 110, 671 },
			["Nilio|raden"] = { 5, 6, 20, 679 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 585 },
			["Statticw|arugal-au"] = { 7, 3, -7, 524 },
			["Lukew|pagle"] = { 4, 3, -2, 662 },
			["Pisch|arugal-au"] = { 3, 4, 2, 568 },
			["Bigf|arugal-au"] = { 3, 3, 64, 578 },
			["Juicedaddy|pagle"] = { 3, 3, -12, 579 },
			["Møønzx|galakras"] = { 6, 0, 24, 300 },
			["Sashastorm|pagle"] = { 1, 4, 21, 702 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 568 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 613 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 585 },
			["Natalia|raden"] = { 0, 3, -8, 697 },
			["Voiddotty|galakras"] = { 1, 2, 12, 692 },
			["Charleez|nazgrim"] = { 0, 2, -14, 585 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 585 },
			["Roaches|raden"] = { 0, 1, 0, 585 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 642 },
			["Thughero|raden"] = { 1, 0, 4, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ecafkcufhi|raden"] = { 13, 13, 35, 752 },
			["Äñtòñçhígûrh|raden"] = { 18, 7, 36, 595 },
			["Virtuoso|raden"] = { 18, 7, 36, 595 },
			["Guanyîn|raden"] = { 8, 11, -23, 737 },
			["Roach|raden"] = { 12, 7, 66, 816 },
			["Møønzx|galakras"] = { 17, 0, 73, 300 },
			["Atiko|galakras"] = { 4, 9, -32, 676 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 579 },
			["Lukew|pagle"] = { 8, 5, 32, 662 },
			["Nikotina|galakras"] = { 13, 0, 75, 1355 },
			["Zuragoo|pagle"] = { 4, 9, -50, 677 },
			["Radendznuts|raden"] = { 5, 7, -18, 793 },
			["Wongers|raden"] = { 6, 6, 7, 662 },
			["Aleves|pagle"] = { 9, 2, 110, 671 },
			["Anytips|pagle"] = { 5, 6, -1, 721 },
			["Nilio|raden"] = { 5, 6, 20, 679 },
			["Savvy|immerseus"] = { 4, 7, 14, 1118 },
			["Champmage|raden"] = { 10, 0, 45, 978 },
			["Drogon|immerseus"] = { 3, 7, -25, 900 },
			["Heriberto|pagle"] = { 2, 8, 18, 921 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 585 },
			["Rëyy|raden"] = { 6, 4, 5, 783 },
			["Statticw|arugal-au"] = { 7, 3, -7, 524 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 900 },
			["Mwgødx|raden"] = { 7, 2, 30, 792 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 765 },
			["Drzynphd|raden"] = { 8, 0, 31, 888 },
			["Littlesneky|pagle"] = { 4, 4, 49, 1118 },
			["Teatable|raden"] = { 8, 0, 32, 887 },
			["Pisch|arugal-au"] = { 3, 4, 2, 568 },
			["Tigrexwp|raden"] = { 2, 5, -49, 945 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 765 },
			["Bigf|arugal-au"] = { 3, 3, 64, 578 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 820 },
			["Cconsequence|raden"] = { 1, 4, -24, 1259 },
			["Firephantom|immerseus"] = { 0, 5, -43, 1383 },
			["Pablosanchez|raden"] = { 1, 4, -17, 1262 },
			["Sashastorm|pagle"] = { 1, 4, 21, 702 },
			["Aarôn|raden"] = { 2, 2, 1, 1058 },
			["Alarayia|raden"] = { 4, 0, 36, 1287 },
			["Çøld|pagle"] = { 2, 2, 42, 1079 },
			["Daddypompum|raden"] = { 1, 3, 23, 765 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 568 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 613 },
			["Lockiecan|pagle"] = { 0, 4, 0, 794 },
			["Lunchmeat|nazgrim"] = { 1, 3, -20, 1125 },
			["Putinga|pagle"] = { 2, 2, 10, 921 },
			["Spongeboby|pagle"] = { 1, 3, -8, 773 },
			["Untaked|pagle"] = { 0, 4, -4, 945 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 585 },
			["Fabermors|pagle"] = { 1, 2, 8, 945 },
			["Fctry|raden"] = { 1, 2, -3, 799 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 877 },
			["Mikaylaa|raden"] = { 1, 2, -9, 838 },
			["Natalia|raden"] = { 0, 3, -8, 697 },
			["Voiddotty|galakras"] = { 1, 2, 12, 692 },
			["Whisper|raden"] = { 1, 2, 17, 945 },
			["Xatyka|pagle"] = { 1, 2, -7, 945 },
			["Artlight|nazgrim"] = { 0, 2, -8, 945 },
			["Charleez|nazgrim"] = { 0, 2, -14, 585 },
			["Chotter|pagle"] = { 0, 2, -6, 892 },
			["Cursedblood|pagle"] = { 1, 1, 16, 1183 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 1053 },
			["Livingsteak|galakras"] = { 0, 2, -7, 734 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 585 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 972 },
			["Nopants|raden"] = { 0, 2, 0, 830 },
			["Pedreirø|nazgrim"] = { 2, 0, 19, 1207 },
			["Prettigood|raden"] = { 1, 1, -11, 932 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 852 },
			["Tastetheshot|raden"] = { 1, 1, -9, 931 },
			["Xatica|pagle"] = { 2, 0, 15, 973 },
			["Dunkyb|raden"] = { 1, 0, 8, 1226 },
			["Iljpll|pagle"] = { 0, 1, -4, 1163 },
			["Kaijoü|raden"] = { 1, 0, 4, 933 },
			["Larvá|raden"] = { 0, 1, -14, 945 },
			["Miposhká|raden"] = { 1, 0, 2, 765 },
			["Poizøønzx|galakras"] = { 1, 0, 1, 1395 },
			["Roaches|raden"] = { 0, 1, 0, 585 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 1386 },
			["ßxß|raden"] = { 1, 0, 3, 765 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 642 },
			["Thughero|raden"] = { 1, 0, 4, 225 },
		},
	},
}

