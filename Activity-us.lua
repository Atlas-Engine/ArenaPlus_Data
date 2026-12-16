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
	built = 1797461989,
	builtText = "2026-12-16 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Steezy|raden"] = { 0, 4, -30, 684 },
			["Juliuscaesar|pagle"] = { 0, 2, -7, 646 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 8, 25, -123, 798 },
			["Pzychoze|lei-shen"] = { 11, 21, 221, 646 },
			["Steezy|raden"] = { 9, 15, 40, 684 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 1006 },
			["Reflex|raden"] = { 7, 13, 12, 860 },
			["Atreyuz|galakras"] = { 9, 10, 0, 939 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 965 },
			["Nilio|raden"] = { 9, 9, 71, 915 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 646 },
			["Saintjuan|raden"] = { 12, 4, 66, 970 },
			["Zheani|raden"] = { 8, 8, -29, 936 },
			["Drgspit|pagle"] = { 4, 11, -42, 1006 },
			["Averthery|pagle"] = { 7, 7, 33, 1052 },
			["Fatguccimane|raden"] = { 10, 4, 133, 975 },
			["Iemon|raden"] = { 10, 4, 94, 975 },
			["Champlock|raden"] = { 8, 5, 6, 1161 },
			["Maddlexie|pagle"] = { 11, 2, 130, 969 },
			["Slumpbucks|raden"] = { 6, 7, -36, 1084 },
			["Someidiot|raden"] = { 8, 5, 11, 1161 },
			["Statticw|arugal-au"] = { 9, 4, -24, 843 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 1226 },
			["Guanyîn|raden"] = { 6, 5, -13, 936 },
			["Headchef|raden"] = { 7, 4, 24, 1178 },
			["Nebubanana|raden"] = { 7, 4, 24, 1121 },
			["Bigf|arugal-au"] = { 9, 1, 58, 803 },
			["Jimcramer|raden"] = { 9, 1, 40, 804 },
			["Lukesmash|raden"] = { 4, 5, -82, 952 },
			["Magdalenia|pagle"] = { 6, 3, 46, 1133 },
			["Natalia|raden"] = { 6, 3, 38, 1109 },
			["Slumpfoo|raden"] = { 3, 6, -36, 1037 },
			["Efekz|immerseus"] = { 6, 2, 45, 875 },
			["Hoo|raden"] = { 2, 6, -19, 881 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 873 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 917 },
			["Codiplay|pagle"] = { 3, 4, 16, 1158 },
			["Trapfiendx|raden"] = { 2, 5, -27, 943 },
			["Chotter|pagle"] = { 0, 6, -14, 1086 },
			["Drogon|immerseus"] = { 1, 5, -22, 1203 },
			["Hifukface|raden"] = { 2, 4, -20, 1216 },
			["Reckula|raden"] = { 1, 5, -24, 1182 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 1197 },
			["Washeduptko|raden"] = { 1, 5, -28, 1181 },
			["Fabermors|pagle"] = { 2, 3, 23, 1006 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 791 },
			["Hustlehard|pagle"] = { 4, 0, 42, 1209 },
			["Lukew|pagle"] = { 2, 2, -6, 1037 },
			["Nattypriest|pagle"] = { 4, 0, 39, 1305 },
			["Plum|raden"] = { 3, 1, 2, 1106 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 1084 },
			["Woland|raden"] = { 4, 0, 90, 1304 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 1013 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 1241 },
			["Sponsor|raden"] = { 2, 1, -6, 1120 },
			["Statt|arugal-au"] = { 1, 2, 0, 817 },
			["Stattic|arugal-au"] = { 3, 0, 16, 962 },
			["Testndbolwar|raden"] = { 3, 0, 18, 1337 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 826 },
			["Youcutebb|raden"] = { 2, 1, -6, 1122 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 1017 },
			["Iightz|raden"] = { 2, 0, 15, 1080 },
			["Notluke|raden"] = { 0, 2, -8, 826 },
			["Windstorm|raden"] = { 0, 2, -17, 1125 },
			["Carnilumen|pagle"] = { 1, 0, 10, 1006 },
			["Dartmaul|pagle"] = { 1, 0, 8, 1381 },
			["Drazzuh|pagle"] = { 1, 0, 10, 759 },
			["Eixilddam|pagle"] = { 1, 0, 17, 1121 },
			["Forion|galakras"] = { 1, 0, 16, 1149 },
			["Gigawimpx|raden"] = { 0, 1, -11, 1006 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1186 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 1295 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 1354 },
			["Møønzx|galakras"] = { 1, 0, 1, 1186 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 1366 },
			["Radendznuts|raden"] = { 1, 0, 7, 1302 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1186 },
		},
	},
}

