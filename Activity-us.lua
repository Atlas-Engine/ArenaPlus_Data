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
	built = 1797465592,
	builtText = "2026-12-16 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 0, 2, -7, 706 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 8, 25, -123, 858 },
			["Pzychoze|lei-shen"] = { 11, 21, 221, 706 },
			["Steezy|raden"] = { 9, 15, 40, 744 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 1066 },
			["Reflex|raden"] = { 7, 13, 12, 920 },
			["Atreyuz|galakras"] = { 9, 10, 0, 999 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 1025 },
			["Nilio|raden"] = { 9, 9, 71, 975 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 706 },
			["Saintjuan|raden"] = { 12, 4, 66, 1030 },
			["Zheani|raden"] = { 8, 8, -29, 996 },
			["Drgspit|pagle"] = { 4, 11, -42, 1066 },
			["Averthery|pagle"] = { 7, 7, 33, 1112 },
			["Fatguccimane|raden"] = { 10, 4, 133, 1035 },
			["Iemon|raden"] = { 10, 4, 94, 1035 },
			["Champlock|raden"] = { 8, 5, 6, 1221 },
			["Maddlexie|pagle"] = { 11, 2, 130, 1029 },
			["Slumpbucks|raden"] = { 6, 7, -36, 1144 },
			["Someidiot|raden"] = { 8, 5, 11, 1221 },
			["Statticw|arugal-au"] = { 9, 4, -24, 903 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 1286 },
			["Guanyîn|raden"] = { 6, 5, -13, 996 },
			["Headchef|raden"] = { 7, 4, 24, 1238 },
			["Nebubanana|raden"] = { 7, 4, 24, 1181 },
			["Bigf|arugal-au"] = { 9, 1, 58, 863 },
			["Jimcramer|raden"] = { 9, 1, 40, 864 },
			["Lukesmash|raden"] = { 4, 5, -82, 1012 },
			["Magdalenia|pagle"] = { 6, 3, 46, 1193 },
			["Natalia|raden"] = { 6, 3, 38, 1169 },
			["Slumpfoo|raden"] = { 3, 6, -36, 1097 },
			["Efekz|immerseus"] = { 6, 2, 45, 935 },
			["Hoo|raden"] = { 2, 6, -19, 941 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 933 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 977 },
			["Codiplay|pagle"] = { 3, 4, 16, 1218 },
			["Trapfiendx|raden"] = { 2, 5, -27, 1003 },
			["Chotter|pagle"] = { 0, 6, -14, 1146 },
			["Drogon|immerseus"] = { 1, 5, -22, 1263 },
			["Hifukface|raden"] = { 2, 4, -20, 1276 },
			["Reckula|raden"] = { 1, 5, -24, 1242 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 1257 },
			["Washeduptko|raden"] = { 1, 5, -28, 1241 },
			["Fabermors|pagle"] = { 2, 3, 23, 1066 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 851 },
			["Hustlehard|pagle"] = { 4, 0, 42, 1269 },
			["Lukew|pagle"] = { 2, 2, -6, 1097 },
			["Nattypriest|pagle"] = { 4, 0, 39, 1366 },
			["Plum|raden"] = { 3, 1, 2, 1166 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 1144 },
			["Woland|raden"] = { 4, 0, 90, 1364 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 1073 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 1301 },
			["Sponsor|raden"] = { 2, 1, -6, 1180 },
			["Statt|arugal-au"] = { 1, 2, 0, 877 },
			["Stattic|arugal-au"] = { 3, 0, 16, 1022 },
			["Testndbolwar|raden"] = { 3, 0, 18, 1397 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 886 },
			["Youcutebb|raden"] = { 2, 1, -6, 1182 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 1077 },
			["Iightz|raden"] = { 2, 0, 15, 1140 },
			["Notluke|raden"] = { 0, 2, -8, 886 },
			["Windstorm|raden"] = { 0, 2, -17, 1185 },
			["Carnilumen|pagle"] = { 1, 0, 10, 1066 },
			["Drazzuh|pagle"] = { 1, 0, 10, 819 },
			["Eixilddam|pagle"] = { 1, 0, 17, 1181 },
			["Forion|galakras"] = { 1, 0, 16, 1209 },
			["Gigawimpx|raden"] = { 0, 1, -11, 1066 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1246 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 1355 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 1414 },
			["Møønzx|galakras"] = { 1, 0, 1, 1246 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 1426 },
			["Radendznuts|raden"] = { 1, 0, 7, 1362 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1246 },
		},
	},
}

