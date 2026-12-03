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
	built = 1796324390,
	builtText = "2026-12-03 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ynweaver|nazgrim"] = { 19, 3, 373, 405 },
			["Phugoid|pagle"] = { 4, 17, 84, 402 },
			["Pisch|arugal-au"] = { 9, 11, -16, 422 },
			["Bettyrage|nazgrim"] = { 8, 9, 59, 601 },
			["Sifus|pagle"] = { 9, 8, 22, 405 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 400 },
			["Zuragoo|pagle"] = { 3, 11, -68, 588 },
			["Atiko|galakras"] = { 2, 10, -48, 633 },
			["Statticw|arugal-au"] = { 9, 1, 33, 590 },
			["Bigf|arugal-au"] = { 8, 1, 117, 399 },
			["Atreyuz|galakras"] = { 4, 4, 17, 704 },
			["Dankenbrew|lei-shen"] = { 4, 4, 17, 711 },
			["Ecafkcufhi|raden"] = { 3, 5, -28, 713 },
			["Äñtòñçhígûrh|raden"] = { 6, 0, 41, 702 },
			["Codiplay|pagle"] = { 2, 4, -14, 480 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 474 },
			["Virtuoso|raden"] = { 6, 0, 41, 702 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 585 },
			["Nilio|raden"] = { 0, 3, -22, 701 },
			["Annikà|nazgrim"] = { 1, 1, 3, 585 },
			["Fctry|raden"] = { 1, 0, 6, 684 },
			["Rëyy|raden"] = { 1, 0, 6, 672 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 422 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 702 },
			["Virtuoso|raden"] = { 24, 17, 116, 702 },
			["Atreyuz|galakras"] = { 16, 21, -6, 704 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 711 },
			["Sifus|pagle"] = { 19, 17, 34, 405 },
			["Phugoid|pagle"] = { 7, 24, 127, 402 },
			["Ecafkcufhi|raden"] = { 12, 17, -54, 713 },
			["Guanyîn|raden"] = { 14, 11, 82, 796 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 405 },
			["Bàng|galakras"] = { 14, 7, 8, 863 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 601 },
			["Roaches|raden"] = { 8, 12, 7, 842 },
			["Zuragoo|pagle"] = { 7, 12, -23, 588 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 936 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 760 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 400 },
			["Tharealnerds|pagle"] = { 5, 10, -43, 925 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 797 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 897 },
			["Teatable|raden"] = { 13, 0, 71, 882 },
			["Atiko|galakras"] = { 2, 10, -48, 633 },
			["Radendznuts|raden"] = { 7, 5, 62, 920 },
			["Drzynphd|raden"] = { 11, 0, 68, 904 },
			["Delvina|raden"] = { 6, 4, 6, 778 },
			["Persa|nazgrim"] = { 2, 8, -48, 969 },
			["Statticw|arugal-au"] = { 9, 1, 33, 590 },
			["Xatyka|pagle"] = { 6, 4, 12, 777 },
			["Bigf|arugal-au"] = { 8, 1, 117, 399 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 999 },
			["Theweave|raden"] = { 7, 2, 47, 824 },
			["Xander|raden"] = { 7, 2, 64, 824 },
			["Mwgødx|raden"] = { 4, 4, 6, 984 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 945 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 857 },
			["Larvá|raden"] = { 5, 2, -21, 945 },
			["Nikotina|galakras"] = { 6, 1, 40, 1291 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 1256 },
			["ßxß|raden"] = { 5, 2, -26, 1057 },
			["Codiplay|pagle"] = { 2, 4, -14, 480 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 892 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 474 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 1011 },
			["Bamboi|pagle"] = { 3, 2, 36, 875 },
			["Çlix|pagle"] = { 2, 3, 15, 925 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 1044 },
			["Horniaf|pagle"] = { 3, 2, 32, 882 },
			["Jujubeanz|raden"] = { 2, 3, -5, 871 },
			["Mossrt|raden"] = { 1, 4, -14, 983 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 765 },
			["Heriberto|pagle"] = { 1, 3, 10, 889 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 585 },
			["Technique|raden"] = { 2, 2, -6, 835 },
			["Apechamp|raden"] = { 0, 3, -25, 961 },
			["Daddypompum|raden"] = { 3, 0, 69, 792 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 885 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 809 },
			["Nilio|raden"] = { 0, 3, -22, 701 },
			["Spongeboby|pagle"] = { 3, 0, 47, 790 },
			["Sponsor|raden"] = { 3, 0, 29, 762 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 1057 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 781 },
			["Youcutebb|raden"] = { 3, 0, 35, 758 },
			["Annikà|nazgrim"] = { 1, 1, 3, 585 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 1222 },
			["Killstrike|immerseus"] = { 2, 0, 5, 1223 },
			["Mikaylaa|raden"] = { 0, 2, -25, 855 },
			["Mistortea|pagle"] = { 0, 2, -24, 908 },
			["Putinga|pagle"] = { 1, 1, 13, 889 },
			["Sponsorx|raden"] = { 0, 2, 0, 959 },
			["Untaked|pagle"] = { 0, 2, -10, 945 },
			["Xatica|pagle"] = { 0, 2, -22, 859 },
			["Cconsequence|raden"] = { 1, 0, 7, 1265 },
			["Fctry|raden"] = { 1, 0, 6, 684 },
			["Firephantom|immerseus"] = { 0, 1, -1, 1165 },
			["Møønzx|galakras"] = { 0, 1, -13, 1330 },
			["Rëyy|raden"] = { 1, 0, 6, 672 },
			["Sponsorz|raden"] = { 0, 1, -7, 977 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 797 },
			["Rëyy|raden"] = { 1, 0, 20, 765 },
			["Tigrexwp|raden"] = { 1, 0, 23, 765 },
		},
	},
}

