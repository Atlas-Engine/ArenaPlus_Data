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
	built = 1796327987,
	builtText = "2026-12-03 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ynweaver|nazgrim"] = { 19, 3, 373, 465 },
			["Phugoid|pagle"] = { 4, 17, 84, 462 },
			["Pisch|arugal-au"] = { 9, 11, -16, 482 },
			["Bettyrage|nazgrim"] = { 8, 9, 59, 661 },
			["Sifus|pagle"] = { 9, 8, 22, 465 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 460 },
			["Zuragoo|pagle"] = { 3, 11, -68, 648 },
			["Atiko|galakras"] = { 2, 10, -48, 693 },
			["Statticw|arugal-au"] = { 9, 1, 33, 650 },
			["Bigf|arugal-au"] = { 8, 1, 117, 459 },
			["Codiplay|pagle"] = { 2, 4, -14, 540 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 534 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 645 },
			["Annikà|nazgrim"] = { 1, 1, 3, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 482 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 762 },
			["Virtuoso|raden"] = { 24, 17, 116, 762 },
			["Atreyuz|galakras"] = { 16, 21, -6, 764 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 770 },
			["Sifus|pagle"] = { 19, 17, 34, 465 },
			["Phugoid|pagle"] = { 7, 24, 127, 462 },
			["Ecafkcufhi|raden"] = { 12, 17, -54, 773 },
			["Guanyîn|raden"] = { 14, 11, 82, 856 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 465 },
			["Bàng|galakras"] = { 14, 7, 8, 923 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 661 },
			["Roaches|raden"] = { 8, 12, 7, 902 },
			["Zuragoo|pagle"] = { 7, 12, -23, 648 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 996 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 820 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 460 },
			["Tharealnerds|pagle"] = { 5, 10, -43, 985 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 857 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 957 },
			["Teatable|raden"] = { 13, 0, 71, 942 },
			["Atiko|galakras"] = { 2, 10, -48, 693 },
			["Radendznuts|raden"] = { 7, 5, 62, 980 },
			["Drzynphd|raden"] = { 11, 0, 68, 964 },
			["Delvina|raden"] = { 6, 4, 6, 838 },
			["Persa|nazgrim"] = { 2, 8, -48, 1029 },
			["Statticw|arugal-au"] = { 9, 1, 33, 650 },
			["Xatyka|pagle"] = { 6, 4, 12, 837 },
			["Bigf|arugal-au"] = { 8, 1, 117, 459 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 1059 },
			["Theweave|raden"] = { 7, 2, 47, 884 },
			["Xander|raden"] = { 7, 2, 64, 884 },
			["Mwgødx|raden"] = { 4, 4, 6, 1044 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 1005 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 916 },
			["Larvá|raden"] = { 5, 2, -21, 1005 },
			["Nikotina|galakras"] = { 6, 1, 40, 1351 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 1316 },
			["ßxß|raden"] = { 5, 2, -26, 1117 },
			["Codiplay|pagle"] = { 2, 4, -14, 540 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 952 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 534 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 1071 },
			["Bamboi|pagle"] = { 3, 2, 36, 935 },
			["Çlix|pagle"] = { 2, 3, 15, 985 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 1104 },
			["Horniaf|pagle"] = { 3, 2, 32, 942 },
			["Jujubeanz|raden"] = { 2, 3, -5, 931 },
			["Mossrt|raden"] = { 1, 4, -14, 1043 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 825 },
			["Heriberto|pagle"] = { 1, 3, 10, 949 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 645 },
			["Technique|raden"] = { 2, 2, -6, 895 },
			["Apechamp|raden"] = { 0, 3, -25, 1021 },
			["Daddypompum|raden"] = { 3, 0, 69, 852 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 945 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 869 },
			["Nilio|raden"] = { 0, 3, -22, 761 },
			["Spongeboby|pagle"] = { 3, 0, 47, 850 },
			["Sponsor|raden"] = { 3, 0, 29, 822 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 1117 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 841 },
			["Youcutebb|raden"] = { 3, 0, 35, 818 },
			["Annikà|nazgrim"] = { 1, 1, 3, 645 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 1282 },
			["Killstrike|immerseus"] = { 2, 0, 5, 1283 },
			["Mikaylaa|raden"] = { 0, 2, -25, 915 },
			["Mistortea|pagle"] = { 0, 2, -24, 968 },
			["Putinga|pagle"] = { 1, 1, 13, 949 },
			["Sponsorx|raden"] = { 0, 2, 0, 1019 },
			["Untaked|pagle"] = { 0, 2, -10, 1005 },
			["Xatica|pagle"] = { 0, 2, -22, 919 },
			["Cconsequence|raden"] = { 1, 0, 7, 1325 },
			["Fctry|raden"] = { 1, 0, 6, 744 },
			["Firephantom|immerseus"] = { 0, 1, -1, 1225 },
			["Møønzx|galakras"] = { 0, 1, -13, 1390 },
			["Rëyy|raden"] = { 1, 0, 6, 732 },
			["Sponsorz|raden"] = { 0, 1, -7, 1037 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 857 },
			["Rëyy|raden"] = { 1, 0, 20, 825 },
			["Tigrexwp|raden"] = { 1, 0, 23, 825 },
		},
	},
}

