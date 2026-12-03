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
	built = 1796320787,
	builtText = "2026-12-03 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Phugoid|pagle"] = { 2, 16, 43, 342 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 340 },
			["Sifus|pagle"] = { 9, 4, 54, 345 },
			["Bigf|arugal-au"] = { 8, 1, 117, 339 },
			["Ynweaver|nazgrim"] = { 5, 1, 94, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sifus|pagle"] = { 19, 17, 34, 345 },
			["Pisch|arugal-au"] = { 18, 17, -11, 362 },
			["Atreyuz|galakras"] = { 11, 18, -29, 644 },
			["Dankenbrew|lei-shen"] = { 11, 18, -29, 650 },
			["Äñtòñçhígûrh|raden"] = { 17, 9, 80, 642 },
			["Virtuoso|raden"] = { 17, 9, 80, 642 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 345 },
			["Phugoid|pagle"] = { 4, 17, 84, 342 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 541 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 700 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 340 },
			["Zuragoo|pagle"] = { 3, 11, -68, 528 },
			["Atiko|galakras"] = { 2, 10, -48, 573 },
			["Delvina|raden"] = { 6, 4, 6, 718 },
			["Statticw|arugal-au"] = { 9, 1, 33, 530 },
			["Xatyka|pagle"] = { 6, 4, 12, 717 },
			["Bigf|arugal-au"] = { 8, 1, 117, 339 },
			["Ecafkcufhi|raden"] = { 3, 5, -28, 653 },
			["Codiplay|pagle"] = { 2, 4, -14, 420 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 414 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 705 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 525 },
			["Nilio|raden"] = { 0, 3, -22, 641 },
			["Sponsor|raden"] = { 3, 0, 29, 702 },
			["Youcutebb|raden"] = { 3, 0, 35, 698 },
			["Annikà|nazgrim"] = { 1, 1, 3, 525 },
			["Fctry|raden"] = { 1, 0, 6, 624 },
			["Rëyy|raden"] = { 1, 0, 6, 612 },
		},
		[2] = {
			["Rëyy|raden"] = { 1, 0, 20, 705 },
			["Tigrexwp|raden"] = { 1, 0, 23, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 362 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 642 },
			["Virtuoso|raden"] = { 24, 17, 116, 642 },
			["Atreyuz|galakras"] = { 16, 21, -6, 644 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 650 },
			["Sifus|pagle"] = { 19, 17, 34, 345 },
			["Phugoid|pagle"] = { 7, 24, 127, 342 },
			["Ecafkcufhi|raden"] = { 12, 17, -54, 653 },
			["Guanyîn|raden"] = { 14, 11, 82, 736 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 345 },
			["Bàng|galakras"] = { 14, 7, 8, 803 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 541 },
			["Roaches|raden"] = { 8, 12, 7, 782 },
			["Zuragoo|pagle"] = { 7, 12, -23, 528 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 876 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 700 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 340 },
			["Tharealnerds|pagle"] = { 5, 10, -43, 865 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 737 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 837 },
			["Teatable|raden"] = { 13, 0, 71, 822 },
			["Atiko|galakras"] = { 2, 10, -48, 573 },
			["Radendznuts|raden"] = { 7, 5, 62, 860 },
			["Drzynphd|raden"] = { 11, 0, 68, 844 },
			["Delvina|raden"] = { 6, 4, 6, 718 },
			["Persa|nazgrim"] = { 2, 8, -48, 909 },
			["Statticw|arugal-au"] = { 9, 1, 33, 530 },
			["Xatyka|pagle"] = { 6, 4, 12, 717 },
			["Bigf|arugal-au"] = { 8, 1, 117, 339 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 939 },
			["Theweave|raden"] = { 7, 2, 47, 764 },
			["Xander|raden"] = { 7, 2, 64, 764 },
			["Mwgødx|raden"] = { 4, 4, 6, 924 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 885 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 796 },
			["Larvá|raden"] = { 5, 2, -21, 885 },
			["Nikotina|galakras"] = { 6, 1, 40, 1231 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 1196 },
			["ßxß|raden"] = { 5, 2, -26, 997 },
			["Codiplay|pagle"] = { 2, 4, -14, 420 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 832 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 414 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 951 },
			["Bamboi|pagle"] = { 3, 2, 36, 815 },
			["Çlix|pagle"] = { 2, 3, 15, 865 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 984 },
			["Horniaf|pagle"] = { 3, 2, 32, 822 },
			["Jujubeanz|raden"] = { 2, 3, -5, 811 },
			["Mossrt|raden"] = { 1, 4, -14, 923 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 705 },
			["Heriberto|pagle"] = { 1, 3, 10, 829 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 525 },
			["Technique|raden"] = { 2, 2, -6, 775 },
			["Apechamp|raden"] = { 0, 3, -25, 901 },
			["Daddypompum|raden"] = { 3, 0, 69, 732 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 825 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 749 },
			["Nilio|raden"] = { 0, 3, -22, 641 },
			["Spongeboby|pagle"] = { 3, 0, 47, 730 },
			["Sponsor|raden"] = { 3, 0, 29, 702 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 997 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 721 },
			["Youcutebb|raden"] = { 3, 0, 35, 698 },
			["Annikà|nazgrim"] = { 1, 1, 3, 525 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 1162 },
			["Killstrike|immerseus"] = { 2, 0, 5, 1163 },
			["Mikaylaa|raden"] = { 0, 2, -25, 795 },
			["Mistortea|pagle"] = { 0, 2, -24, 848 },
			["Putinga|pagle"] = { 1, 1, 13, 829 },
			["Sponsorx|raden"] = { 0, 2, 0, 899 },
			["Untaked|pagle"] = { 0, 2, -10, 885 },
			["Xatica|pagle"] = { 0, 2, -22, 799 },
			["Cconsequence|raden"] = { 1, 0, 7, 1205 },
			["Fctry|raden"] = { 1, 0, 6, 624 },
			["Firephantom|immerseus"] = { 0, 1, -1, 1105 },
			["Møønzx|galakras"] = { 0, 1, -13, 1270 },
			["Rëyy|raden"] = { 1, 0, 6, 612 },
			["Sponsorz|raden"] = { 0, 1, -7, 917 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 737 },
			["Rëyy|raden"] = { 1, 0, 20, 705 },
			["Tigrexwp|raden"] = { 1, 0, 23, 705 },
		},
	},
}

