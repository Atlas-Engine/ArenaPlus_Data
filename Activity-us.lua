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
	built = 1796335189,
	builtText = "2026-12-03 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Phugoid|pagle"] = { 2, 16, 43, 582 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 580 },
			["Pisch|arugal-au"] = { 9, 4, 51, 602 },
			["Sifus|pagle"] = { 9, 4, 54, 585 },
			["Bigf|arugal-au"] = { 8, 1, 117, 579 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 654 },
			["Ynweaver|nazgrim"] = { 5, 1, 94, 585 },
			["Codiplay|pagle"] = { 2, 3, -4, 660 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 602 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 882 },
			["Virtuoso|raden"] = { 24, 17, 116, 882 },
			["Atreyuz|galakras"] = { 16, 21, -6, 884 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 891 },
			["Sifus|pagle"] = { 19, 17, 34, 585 },
			["Phugoid|pagle"] = { 7, 24, 127, 582 },
			["Ecafkcufhi|raden"] = { 11, 17, -57, 893 },
			["Guanyîn|raden"] = { 14, 11, 82, 976 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 585 },
			["Bàng|galakras"] = { 14, 7, 8, 1043 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 781 },
			["Roaches|raden"] = { 8, 12, 7, 1022 },
			["Zuragoo|pagle"] = { 7, 12, -23, 768 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 1116 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 940 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 580 },
			["Tharealnerds|pagle"] = { 5, 10, -43, 1105 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 977 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 1077 },
			["Teatable|raden"] = { 13, 0, 71, 1062 },
			["Atiko|galakras"] = { 2, 10, -48, 813 },
			["Radendznuts|raden"] = { 7, 5, 62, 1100 },
			["Drzynphd|raden"] = { 11, 0, 68, 1084 },
			["Delvina|raden"] = { 6, 4, 6, 958 },
			["Persa|nazgrim"] = { 2, 8, -48, 1149 },
			["Statticw|arugal-au"] = { 9, 1, 33, 770 },
			["Xatyka|pagle"] = { 6, 4, 12, 957 },
			["Bigf|arugal-au"] = { 8, 1, 117, 579 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 1179 },
			["Theweave|raden"] = { 7, 2, 47, 1004 },
			["Xander|raden"] = { 7, 2, 64, 1004 },
			["Mwgødx|raden"] = { 4, 4, 6, 1164 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 1125 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 1036 },
			["Larvá|raden"] = { 5, 2, -21, 1125 },
			["ßxß|raden"] = { 5, 2, -26, 1237 },
			["Codiplay|pagle"] = { 2, 4, -14, 660 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 1072 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 654 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 1191 },
			["Bamboi|pagle"] = { 3, 2, 36, 1055 },
			["Çlix|pagle"] = { 2, 3, 15, 1105 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 1224 },
			["Horniaf|pagle"] = { 3, 2, 32, 1062 },
			["Jujubeanz|raden"] = { 2, 3, -5, 1051 },
			["Mossrt|raden"] = { 1, 4, -14, 1163 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 945 },
			["Heriberto|pagle"] = { 1, 3, 10, 1069 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 765 },
			["Technique|raden"] = { 2, 2, -6, 1015 },
			["Apechamp|raden"] = { 0, 3, -25, 1141 },
			["Daddypompum|raden"] = { 3, 0, 69, 972 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 1065 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 989 },
			["Nilio|raden"] = { 0, 3, -22, 881 },
			["Spongeboby|pagle"] = { 3, 0, 47, 970 },
			["Sponsor|raden"] = { 3, 0, 29, 942 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 1237 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 961 },
			["Youcutebb|raden"] = { 3, 0, 35, 938 },
			["Annikà|nazgrim"] = { 1, 1, 3, 765 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 1402 },
			["Killstrike|immerseus"] = { 2, 0, 5, 1403 },
			["Mikaylaa|raden"] = { 0, 2, -25, 1035 },
			["Mistortea|pagle"] = { 0, 2, -24, 1088 },
			["Putinga|pagle"] = { 1, 1, 13, 1069 },
			["Shieldzx|lei-shen"] = { 1, 1, 2, 1436 },
			["Sponsorx|raden"] = { 0, 2, 0, 1139 },
			["Untaked|pagle"] = { 0, 2, -10, 1125 },
			["Xatica|pagle"] = { 0, 2, -22, 1039 },
			["Fctry|raden"] = { 1, 0, 6, 864 },
			["Firephantom|immerseus"] = { 0, 1, -1, 1345 },
			["Rëyy|raden"] = { 1, 0, 6, 852 },
			["Sponsorz|raden"] = { 0, 1, -7, 1157 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 977 },
			["Rëyy|raden"] = { 1, 0, 20, 945 },
			["Tigrexwp|raden"] = { 1, 0, 23, 945 },
		},
	},
}

