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
	built = 1797382787,
	builtText = "2026-12-15 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Testndbolwar|raden"] = { 3, 0, 18, 17 },
			["Codiplay|pagle"] = { 0, 1, -3, 29 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 34 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Testndbolwar|raden"] = { 3, 0, 18, 17 },
			["Codiplay|pagle"] = { 0, 1, -3, 29 },
			["Dartmaul|pagle"] = { 1, 0, 8, 61 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 170 },
			["Leddyx|pagle"] = { 0, 1, -1, 175 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 34 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Testndbolwar|raden"] = { 3, 0, 18, 17 },
			["Codiplay|pagle"] = { 0, 1, -3, 29 },
			["Dartmaul|pagle"] = { 1, 0, 8, 61 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 170 },
			["Leddyx|pagle"] = { 0, 1, -1, 175 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 34 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Testndbolwar|raden"] = { 3, 0, 18, 17 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 637 },
			["Codiplay|pagle"] = { 0, 1, -3, 29 },
			["Dartmaul|pagle"] = { 1, 0, 8, 61 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 170 },
			["Leddyx|pagle"] = { 0, 1, -1, 175 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 34 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 1003 },
			["Stealurgirl|raden"] = { 27, 18, 24, 1002 },
			["Jimcramer|raden"] = { 16, 17, -17, 916 },
			["Nurfmedk|raden"] = { 19, 14, 16, 976 },
			["Reckology|raden"] = { 19, 14, 52, 976 },
			["Bigf|arugal-au"] = { 13, 11, 165, 963 },
			["Spongethroby|pagle"] = { 9, 13, -30, 1091 },
			["Drogon|immerseus"] = { 12, 9, 55, 1135 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 817 },
			["Statticw|arugal-au"] = { 12, 9, 14, 971 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 1133 },
			["Lukew|pagle"] = { 7, 13, -53, 1099 },
			["Slumpfoo|raden"] = { 7, 13, -32, 1100 },
			["Røach|raden"] = { 9, 9, 20, 1092 },
			["Pablosanchez|raden"] = { 4, 10, -101, 1193 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 1146 },
			["Çlix|pagle"] = { 6, 6, 38, 1145 },
			["Mondozen|raden"] = { 4, 8, -24, 1197 },
			["Omnixide|raden"] = { 4, 8, -9, 1177 },
			["Anytips|pagle"] = { 5, 6, -12, 1075 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 1078 },
			["Bamboi|pagle"] = { 6, 4, 11, 1239 },
			["Sponsor|raden"] = { 8, 2, 25, 1211 },
			["Verbzy|raden"] = { 6, 4, 92, 1240 },
			["Youcutebb|raden"] = { 8, 2, 30, 1211 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 637 },
			["Reckington|raden"] = { 9, 0, 44, 942 },
			["Slumpbucks|raden"] = { 5, 4, 12, 1121 },
			["Spongeboby|pagle"] = { 3, 6, -24, 1208 },
			["Tortaslayer|raden"] = { 9, 0, 52, 941 },
			["Champmage|raden"] = { 4, 4, -28, 1347 },
			["Saintarmor|pagle"] = { 4, 4, 24, 997 },
			["Drgspit|pagle"] = { 3, 4, 17, 1280 },
			["Saintjuan|raden"] = { 2, 5, -15, 1177 },
			["Theweave|raden"] = { 3, 4, -36, 1135 },
			["Windstorm|raden"] = { 2, 5, -44, 1260 },
			["Chotter|pagle"] = { 3, 3, 41, 1038 },
			["Deathundeath|pagle"] = { 2, 4, 18, 1054 },
			["Defeated|raden"] = { 3, 3, -11, 1177 },
			["Menotsmart|raden"] = { 3, 3, 51, 1192 },
			["Skeletonzx|galakras"] = { 6, 0, 15, 817 },
			["Guanyîn|raden"] = { 1, 4, -26, 961 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 1314 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 1262 },
			["Radendznuts|raden"] = { 1, 4, -23, 959 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 1200 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 1140 },
			["Huntardspec|raden"] = { 1, 3, 1, 1128 },
			["Roach|raden"] = { 0, 4, -38, 1180 },
			["Ganggangg|immerseus"] = { 2, 1, 27, 170 },
			["Leddyx|pagle"] = { 2, 1, 25, 175 },
			["Plum|raden"] = { 2, 1, 10, 1204 },
			["Poizøønzx|galakras"] = { 3, 0, 7, 46 },
			["Rockmejalala|nazgrim"] = { 0, 3, -6, 997 },
			["Testndbolwar|raden"] = { 3, 0, 18, 17 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 1127 },
			["Carnilumen|pagle"] = { 2, 0, 18, 1177 },
			["Cornflakes|raden"] = { 0, 2, 0, 1262 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1437 },
			["Laritza|lei-shen"] = { 2, 0, 14, 1357 },
			["Magdalenia|pagle"] = { 0, 2, -23, 1262 },
			["Møønzx|galakras"] = { 2, 0, 4, 817 },
			["Slumplord|raden"] = { 0, 2, -12, 1029 },
			["Stattic|arugal-au"] = { 2, 0, 19, 1122 },
			["Suxatheals|pagle"] = { 0, 2, -4, 1357 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 997 },
			["Champlock|raden"] = { 0, 1, -10, 1136 },
			["Chumpele|raden"] = { 0, 1, -11, 1195 },
			["Codiplay|pagle"] = { 0, 1, -3, 29 },
			["Dartmaul|pagle"] = { 1, 0, 8, 61 },
			["Hewters|lei-shen"] = { 1, 0, 8, 1357 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 34 },
		},
	},
}

