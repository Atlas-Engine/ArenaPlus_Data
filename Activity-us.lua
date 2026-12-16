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
	built = 1797454787,
	builtText = "2026-12-16 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Steezy|raden"] = { 9, 15, 40, 564 },
			["Nebuboom|nazgrim"] = { 2, 15, -91, 678 },
			["Pzychoze|lei-shen"] = { 5, 12, 106, 526 },
			["Juliuscaesar|pagle"] = { 9, 6, 66, 526 },
			["Bigf|arugal-au"] = { 9, 1, 58, 683 },
			["Jimcramer|raden"] = { 9, 1, 40, 684 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 671 },
			["Statt|arugal-au"] = { 1, 2, 0, 697 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 706 },
			["Notluke|raden"] = { 0, 2, -8, 706 },
			["Drazzuh|pagle"] = { 1, 0, 10, 639 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 8, 25, -123, 678 },
			["Pzychoze|lei-shen"] = { 11, 21, 221, 526 },
			["Steezy|raden"] = { 9, 15, 40, 564 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 886 },
			["Reflex|raden"] = { 7, 13, 12, 740 },
			["Atreyuz|galakras"] = { 9, 10, 0, 819 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 845 },
			["Nilio|raden"] = { 9, 9, 71, 795 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 526 },
			["Saintjuan|raden"] = { 12, 4, 66, 850 },
			["Zheani|raden"] = { 8, 8, -29, 816 },
			["Drgspit|pagle"] = { 4, 11, -42, 886 },
			["Averthery|pagle"] = { 7, 7, 33, 932 },
			["Fatguccimane|raden"] = { 10, 4, 133, 855 },
			["Iemon|raden"] = { 10, 4, 94, 855 },
			["Champlock|raden"] = { 8, 5, 6, 1041 },
			["Maddlexie|pagle"] = { 11, 2, 130, 848 },
			["Slumpbucks|raden"] = { 6, 7, -36, 964 },
			["Someidiot|raden"] = { 8, 5, 11, 1041 },
			["Statticw|arugal-au"] = { 9, 4, -24, 723 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 1106 },
			["Guanyîn|raden"] = { 6, 5, -13, 816 },
			["Headchef|raden"] = { 7, 4, 24, 1057 },
			["Nebubanana|raden"] = { 7, 4, 24, 1001 },
			["Bigf|arugal-au"] = { 9, 1, 58, 683 },
			["Jimcramer|raden"] = { 9, 1, 40, 684 },
			["Lukesmash|raden"] = { 4, 5, -82, 832 },
			["Magdalenia|pagle"] = { 6, 3, 46, 1013 },
			["Natalia|raden"] = { 6, 3, 38, 989 },
			["Slumpfoo|raden"] = { 3, 6, -36, 917 },
			["Efekz|immerseus"] = { 6, 2, 45, 755 },
			["Hoo|raden"] = { 2, 6, -19, 761 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 753 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 797 },
			["Codiplay|pagle"] = { 3, 4, 16, 1038 },
			["Trapfiendx|raden"] = { 2, 5, -27, 823 },
			["Chotter|pagle"] = { 0, 6, -14, 966 },
			["Drogon|immerseus"] = { 1, 5, -22, 1083 },
			["Hifukface|raden"] = { 2, 4, -20, 1096 },
			["Reckula|raden"] = { 1, 5, -24, 1062 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 1077 },
			["Washeduptko|raden"] = { 1, 5, -28, 1061 },
			["Fabermors|pagle"] = { 2, 3, 23, 886 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 671 },
			["Hustlehard|pagle"] = { 4, 0, 42, 1089 },
			["Lukew|pagle"] = { 2, 2, -6, 917 },
			["Nattypriest|pagle"] = { 4, 0, 39, 1185 },
			["Plum|raden"] = { 3, 1, 2, 986 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 964 },
			["Woland|raden"] = { 4, 0, 90, 1184 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 892 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 1121 },
			["Sponsor|raden"] = { 2, 1, -6, 1000 },
			["Statt|arugal-au"] = { 1, 2, 0, 697 },
			["Stattic|arugal-au"] = { 3, 0, 16, 842 },
			["Testndbolwar|raden"] = { 3, 0, 18, 1217 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 706 },
			["Youcutebb|raden"] = { 2, 1, -6, 1002 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 897 },
			["Iightz|raden"] = { 2, 0, 15, 959 },
			["Notluke|raden"] = { 0, 2, -8, 706 },
			["Windstorm|raden"] = { 0, 2, -17, 1005 },
			["Carnilumen|pagle"] = { 1, 0, 10, 886 },
			["Dartmaul|pagle"] = { 1, 0, 8, 1261 },
			["Drazzuh|pagle"] = { 1, 0, 10, 639 },
			["Eixilddam|pagle"] = { 1, 0, 17, 1001 },
			["Forion|galakras"] = { 1, 0, 16, 1029 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 1370 },
			["Gigawimpx|raden"] = { 0, 1, -11, 886 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1066 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 1174 },
			["Leddyx|pagle"] = { 0, 1, -1, 1375 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 1234 },
			["Møønzx|galakras"] = { 1, 0, 1, 1066 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 1246 },
			["Radendznuts|raden"] = { 1, 0, 7, 1182 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1066 },
		},
	},
}

