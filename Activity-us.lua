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
	built = 1797386389,
	builtText = "2026-12-15 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 4, 6, -13, 6 },
			["Nattypriest|pagle"] = { 4, 0, 39, 45 },
			["Woland|raden"] = { 4, 0, 90, 44 },
			["Drgspit|pagle"] = { 0, 3, -17, 15 },
			["Guanyîn|raden"] = { 1, 0, 6, 42 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 35 },
			["Radendznuts|raden"] = { 1, 0, 7, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 4, 8, -17, 6 },
			["Nattypriest|pagle"] = { 4, 0, 39, 45 },
			["Woland|raden"] = { 4, 0, 90, 44 },
			["Drgspit|pagle"] = { 0, 3, -17, 15 },
			["Testndbolwar|raden"] = { 3, 0, 18, 77 },
			["Codiplay|pagle"] = { 0, 1, -3, 89 },
			["Dartmaul|pagle"] = { 1, 0, 8, 121 },
			["Guanyîn|raden"] = { 1, 0, 6, 42 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 35 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 94 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 106 },
			["Radendznuts|raden"] = { 1, 0, 7, 42 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 4, 8, -17, 6 },
			["Nattypriest|pagle"] = { 4, 0, 39, 45 },
			["Woland|raden"] = { 4, 0, 90, 44 },
			["Drgspit|pagle"] = { 0, 3, -17, 15 },
			["Testndbolwar|raden"] = { 3, 0, 18, 77 },
			["Codiplay|pagle"] = { 0, 1, -3, 89 },
			["Dartmaul|pagle"] = { 1, 0, 8, 121 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 230 },
			["Guanyîn|raden"] = { 1, 0, 6, 42 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 35 },
			["Leddyx|pagle"] = { 0, 1, -1, 235 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 94 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 106 },
			["Radendznuts|raden"] = { 1, 0, 7, 42 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 4, 8, -17, 6 },
			["Nattypriest|pagle"] = { 4, 0, 39, 45 },
			["Woland|raden"] = { 4, 0, 90, 44 },
			["Drgspit|pagle"] = { 0, 3, -17, 15 },
			["Testndbolwar|raden"] = { 3, 0, 18, 77 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 697 },
			["Codiplay|pagle"] = { 0, 1, -3, 89 },
			["Dartmaul|pagle"] = { 1, 0, 8, 121 },
			["Ganggangg|immerseus"] = { 0, 1, -1, 230 },
			["Guanyîn|raden"] = { 1, 0, 6, 42 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 35 },
			["Leddyx|pagle"] = { 0, 1, -1, 235 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 94 },
			["Poizøønzx|galakras"] = { 1, 0, 3, 106 },
			["Radendznuts|raden"] = { 1, 0, 7, 42 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 1063 },
			["Stealurgirl|raden"] = { 27, 18, 24, 1062 },
			["Jimcramer|raden"] = { 16, 17, -17, 976 },
			["Nurfmedk|raden"] = { 18, 14, 6, 1036 },
			["Reckology|raden"] = { 18, 14, 40, 1036 },
			["Bigf|arugal-au"] = { 13, 11, 165, 1024 },
			["Spongethroby|pagle"] = { 9, 13, -30, 1151 },
			["Drogon|immerseus"] = { 12, 9, 55, 1195 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 877 },
			["Statticw|arugal-au"] = { 12, 9, 14, 1032 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 1193 },
			["Lukew|pagle"] = { 7, 13, -53, 1159 },
			["Slumpfoo|raden"] = { 7, 13, -32, 1160 },
			["Røach|raden"] = { 9, 9, 20, 1152 },
			["Pablosanchez|raden"] = { 4, 10, -101, 1253 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 1206 },
			["Çlix|pagle"] = { 6, 6, 38, 1205 },
			["Mondozen|raden"] = { 4, 8, -24, 1257 },
			["Nebuboom|nazgrim"] = { 4, 8, -17, 6 },
			["Omnixide|raden"] = { 4, 8, -9, 1237 },
			["Anytips|pagle"] = { 5, 6, -12, 1135 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 1138 },
			["Bamboi|pagle"] = { 6, 4, 11, 1299 },
			["Drgspit|pagle"] = { 3, 7, 0, 15 },
			["Sponsor|raden"] = { 8, 2, 25, 1271 },
			["Verbzy|raden"] = { 6, 4, 92, 1300 },
			["Youcutebb|raden"] = { 8, 2, 30, 1271 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 697 },
			["Reckington|raden"] = { 9, 0, 44, 1002 },
			["Slumpbucks|raden"] = { 5, 4, 12, 1181 },
			["Spongeboby|pagle"] = { 3, 6, -24, 1268 },
			["Tortaslayer|raden"] = { 9, 0, 52, 1001 },
			["Champmage|raden"] = { 4, 4, -28, 1407 },
			["Saintarmor|pagle"] = { 4, 4, 24, 1057 },
			["Saintjuan|raden"] = { 2, 5, -15, 1237 },
			["Theweave|raden"] = { 3, 4, -36, 1195 },
			["Windstorm|raden"] = { 2, 5, -44, 1320 },
			["Chotter|pagle"] = { 3, 3, 41, 1098 },
			["Deathundeath|pagle"] = { 2, 4, 18, 1114 },
			["Defeated|raden"] = { 3, 3, -11, 1237 },
			["Guanyîn|raden"] = { 2, 4, -20, 42 },
			["Menotsmart|raden"] = { 3, 3, 51, 1252 },
			["Radendznuts|raden"] = { 2, 4, -16, 42 },
			["Skeletonzx|galakras"] = { 6, 0, 15, 877 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 1374 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 1322 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 1260 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 1200 },
			["Huntardspec|raden"] = { 1, 3, 1, 1188 },
			["Nattypriest|pagle"] = { 4, 0, 39, 45 },
			["Roach|raden"] = { 0, 4, -38, 1240 },
			["Woland|raden"] = { 4, 0, 90, 44 },
			["Ganggangg|immerseus"] = { 2, 1, 27, 230 },
			["Leddyx|pagle"] = { 2, 1, 25, 235 },
			["Plum|raden"] = { 2, 1, 10, 1264 },
			["Poizøønzx|galakras"] = { 3, 0, 7, 106 },
			["Rockmejalala|nazgrim"] = { 0, 3, -6, 1057 },
			["Testndbolwar|raden"] = { 3, 0, 18, 77 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 1187 },
			["Carnilumen|pagle"] = { 2, 0, 18, 1237 },
			["Cornflakes|raden"] = { 0, 2, 0, 1322 },
			["Laritza|lei-shen"] = { 2, 0, 14, 1417 },
			["Magdalenia|pagle"] = { 0, 2, -23, 1322 },
			["Møønzx|galakras"] = { 2, 0, 4, 877 },
			["Slumplord|raden"] = { 0, 2, -12, 1089 },
			["Stattic|arugal-au"] = { 2, 0, 19, 1182 },
			["Suxatheals|pagle"] = { 0, 2, -4, 1417 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 1057 },
			["Champlock|raden"] = { 0, 1, -10, 1196 },
			["Chumpele|raden"] = { 0, 1, -11, 1255 },
			["Codiplay|pagle"] = { 0, 1, -3, 89 },
			["Dartmaul|pagle"] = { 1, 0, 8, 121 },
			["Hewters|lei-shen"] = { 1, 0, 8, 1417 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 35 },
			["Mòónfirebeam|raden"] = { 0, 1, -4, 94 },
		},
	},
}

