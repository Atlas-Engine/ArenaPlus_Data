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
	built = 1796234389,
	builtText = "2026-12-02 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Thughero|raden"] = { 1, 0, 4, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 6, 0, 24, 240 },
			["Thughero|raden"] = { 1, 0, 4, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 11, 3, 64, 535 },
			["Virtuoso|raden"] = { 11, 3, 64, 535 },
			["Atiko|galakras"] = { 4, 9, -32, 616 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 519 },
			["Lukew|pagle"] = { 8, 5, 32, 602 },
			["Zuragoo|pagle"] = { 4, 9, -50, 617 },
			["Wongers|raden"] = { 6, 6, 7, 602 },
			["Aleves|pagle"] = { 9, 2, 110, 611 },
			["Guanyîn|raden"] = { 5, 6, -4, 677 },
			["Nilio|raden"] = { 5, 6, 20, 619 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 525 },
			["Statticw|arugal-au"] = { 7, 3, -7, 464 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 705 },
			["Pisch|arugal-au"] = { 3, 4, 2, 508 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 705 },
			["Bigf|arugal-au"] = { 3, 3, 64, 518 },
			["Møønzx|galakras"] = { 6, 0, 24, 240 },
			["Anytips|pagle"] = { 2, 3, -7, 661 },
			["Sashastorm|pagle"] = { 1, 4, 21, 642 },
			["Daddypompum|raden"] = { 1, 3, 23, 705 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 508 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 552 },
			["Spongeboby|pagle"] = { 1, 3, -8, 713 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 525 },
			["Natalia|raden"] = { 0, 3, -8, 636 },
			["Voiddotty|galakras"] = { 1, 2, 12, 631 },
			["Charleez|nazgrim"] = { 0, 2, -14, 525 },
			["Ecafkcufhi|raden"] = { 0, 2, -23, 692 },
			["Livingsteak|galakras"] = { 0, 2, -7, 674 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 525 },
			["Miposhká|raden"] = { 1, 0, 2, 705 },
			["Roaches|raden"] = { 0, 1, 0, 525 },
			["ßxß|raden"] = { 1, 0, 3, 705 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 582 },
			["Thughero|raden"] = { 1, 0, 4, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ecafkcufhi|raden"] = { 13, 13, 35, 692 },
			["Äñtòñçhígûrh|raden"] = { 18, 7, 36, 535 },
			["Virtuoso|raden"] = { 18, 7, 36, 535 },
			["Guanyîn|raden"] = { 8, 11, -23, 677 },
			["Roach|raden"] = { 12, 7, 66, 756 },
			["Møønzx|galakras"] = { 17, 0, 73, 240 },
			["Atiko|galakras"] = { 4, 9, -32, 616 },
			["Juicedaddy|pagle"] = { 6, 7, -34, 519 },
			["Lukew|pagle"] = { 8, 5, 32, 602 },
			["Nikotina|galakras"] = { 13, 0, 75, 1294 },
			["Zuragoo|pagle"] = { 4, 9, -50, 617 },
			["Radendznuts|raden"] = { 5, 7, -18, 733 },
			["Wongers|raden"] = { 6, 6, 7, 602 },
			["Aleves|pagle"] = { 9, 2, 110, 611 },
			["Anytips|pagle"] = { 5, 6, -1, 661 },
			["Nilio|raden"] = { 5, 6, 20, 619 },
			["Savvy|immerseus"] = { 4, 7, 14, 1058 },
			["Champmage|raden"] = { 10, 0, 45, 918 },
			["Drogon|immerseus"] = { 3, 7, -25, 840 },
			["Heriberto|pagle"] = { 2, 8, 18, 861 },
			["Holidayhamii|pagle"] = { 1, 9, -17, 525 },
			["Rëyy|raden"] = { 6, 4, 5, 723 },
			["Statticw|arugal-au"] = { 7, 3, -7, 464 },
			["Tharealnerds|pagle"] = { 3, 7, -33, 840 },
			["Mwgødx|raden"] = { 7, 2, 30, 732 },
			["Soyinfelíz|raden"] = { 7, 2, -1, 705 },
			["Drzynphd|raden"] = { 8, 0, 31, 828 },
			["Littlesneky|pagle"] = { 4, 4, 49, 1058 },
			["Teatable|raden"] = { 8, 0, 32, 827 },
			["Antartik|lei-shen"] = { 7, 0, 28, 1425 },
			["Pisch|arugal-au"] = { 3, 4, 2, 508 },
			["Tigrexwp|raden"] = { 2, 5, -49, 885 },
			["Bichsluvsosa|pagle"] = { 4, 2, 68, 705 },
			["Bigf|arugal-au"] = { 3, 3, 64, 518 },
			["Bigpipegivèr|pagle"] = { 3, 3, 14, 760 },
			["Cconsequence|raden"] = { 1, 4, -24, 1199 },
			["Firephantom|immerseus"] = { 0, 5, -43, 1323 },
			["Pablosanchez|raden"] = { 1, 4, -17, 1202 },
			["Sashastorm|pagle"] = { 1, 4, 21, 642 },
			["Aarôn|raden"] = { 2, 2, 1, 998 },
			["Alarayia|raden"] = { 4, 0, 36, 1227 },
			["Çøld|pagle"] = { 2, 2, 42, 1019 },
			["Daddypompum|raden"] = { 1, 3, 23, 705 },
			["Jacobspillow|arugal-au"] = { 1, 3, -9, 508 },
			["Judaahh|arugal-au"] = { 0, 4, -25, 552 },
			["Lockiecan|pagle"] = { 0, 4, 0, 734 },
			["Lunchmeat|nazgrim"] = { 1, 3, -20, 1065 },
			["Putinga|pagle"] = { 2, 2, 10, 860 },
			["Spongeboby|pagle"] = { 1, 3, -8, 713 },
			["Untaked|pagle"] = { 0, 4, -4, 885 },
			["Annoyinghunt|immerseus"] = { 0, 3, -10, 525 },
			["Fabermors|pagle"] = { 1, 2, 8, 885 },
			["Fctry|raden"] = { 1, 2, -3, 739 },
			["Longkidneygg|pagle"] = { 0, 3, 0, 817 },
			["Mikaylaa|raden"] = { 1, 2, -9, 778 },
			["Natalia|raden"] = { 0, 3, -8, 636 },
			["Voiddotty|galakras"] = { 1, 2, 12, 631 },
			["Whisper|raden"] = { 1, 2, 17, 885 },
			["Xatyka|pagle"] = { 1, 2, -7, 885 },
			["Artlight|nazgrim"] = { 0, 2, -8, 885 },
			["Charleez|nazgrim"] = { 0, 2, -14, 525 },
			["Chotter|pagle"] = { 0, 2, -6, 832 },
			["Cursedblood|pagle"] = { 1, 1, 16, 1123 },
			["Darkdeamon|pagle"] = { 0, 2, -4, 993 },
			["Livingsteak|galakras"] = { 0, 2, -7, 674 },
			["Lukexl|nazgrim"] = { 0, 2, -14, 525 },
			["Nebuboom|nazgrim"] = { 2, 0, 24, 912 },
			["Nopants|raden"] = { 0, 2, 0, 770 },
			["Pedreirø|nazgrim"] = { 2, 0, 19, 1147 },
			["Prettigood|raden"] = { 1, 1, -11, 872 },
			["Shadowkenja|benediction"] = { 0, 2, 0, 792 },
			["Tastetheshot|raden"] = { 1, 1, -9, 871 },
			["Xatica|pagle"] = { 2, 0, 15, 913 },
			["Dunkyb|raden"] = { 1, 0, 8, 1166 },
			["Iljpll|pagle"] = { 0, 1, -4, 1103 },
			["Kaijoü|raden"] = { 1, 0, 4, 873 },
			["Larvá|raden"] = { 0, 1, -14, 885 },
			["Miposhká|raden"] = { 1, 0, 2, 705 },
			["Poizøønzx|galakras"] = { 1, 0, 1, 1335 },
			["Roaches|raden"] = { 0, 1, 0, 525 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 1326 },
			["ßxß|raden"] = { 1, 0, 3, 705 },
			["Statticmw|arugal-au"] = { 0, 1, -12, 582 },
			["Thughero|raden"] = { 1, 0, 4, 165 },
		},
	},
}

