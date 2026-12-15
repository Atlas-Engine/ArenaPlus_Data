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
	built = 1797299988,
	builtText = "2026-12-14 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ironheart|lei-shen"] = { 2, 0, 35, 57 },
			["Nurfmedk|raden"] = { 1, 0, 10, 29 },
			["Reckology|raden"] = { 1, 0, 12, 27 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 165 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 57 },
			["Reckington|raden"] = { 2, 0, 0, 119 },
			["Tortaslayer|raden"] = { 2, 0, 2, 118 },
			["Carnilumen|pagle"] = { 1, 0, 14, 157 },
			["Hifukface|raden"] = { 1, 0, 5, 91 },
			["Huntardspec|raden"] = { 1, 0, 13, 90 },
			["Nurfmedk|raden"] = { 1, 0, 10, 29 },
			["Reckology|raden"] = { 1, 0, 12, 27 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nazmirr|pagle"] = { 4, 4, -8, 192 },
			["Skeletonzx|galakras"] = { 8, 0, 28, 337 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 355 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 165 },
			["Saintarmor|pagle"] = { 3, 2, -8, 183 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 57 },
			["Reckington|raden"] = { 2, 0, 0, 119 },
			["Tortaslayer|raden"] = { 2, 0, 2, 118 },
			["Carnilumen|pagle"] = { 1, 0, 14, 157 },
			["Hifukface|raden"] = { 1, 0, 5, 91 },
			["Huntardspec|raden"] = { 1, 0, 13, 90 },
			["Nurfmedk|raden"] = { 1, 0, 10, 29 },
			["Reckology|raden"] = { 1, 0, 12, 27 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 0, 28, 337 },
			["Nazmirr|pagle"] = { 4, 4, -8, 192 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 355 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 165 },
			["Saintarmor|pagle"] = { 3, 2, -8, 183 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 57 },
			["Reckington|raden"] = { 2, 0, 0, 119 },
			["Tortaslayer|raden"] = { 2, 0, 2, 118 },
			["Carnilumen|pagle"] = { 1, 0, 14, 157 },
			["Hifukface|raden"] = { 1, 0, 5, 91 },
			["Huntardspec|raden"] = { 1, 0, 13, 90 },
			["Nurfmedk|raden"] = { 1, 0, 10, 29 },
			["Reckology|raden"] = { 1, 0, 12, 27 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 14, 16, 299, 877 },
			["Roaches|raden"] = { 12, 16, -34, 1217 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 1057 },
			["Musician|raden"] = { 21, 6, 69, 1097 },
			["Stealurgirl|raden"] = { 21, 6, 69, 1097 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 1007 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 1197 },
			["Reflex|raden"] = { 9, 12, 80, 1196 },
			["Statticw|arugal-au"] = { 12, 9, 0, 1011 },
			["Zuragoo|pagle"] = { 11, 7, -1, 1090 },
			["Plum|raden"] = { 10, 4, 55, 1281 },
			["Chotter|pagle"] = { 0, 13, -5, 1317 },
			["Blankisa|raden"] = { 3, 9, -49, 1304 },
			["Skeletonzx|galakras"] = { 9, 3, -20, 337 },
			["Fefy|pagle"] = { 5, 6, 67, 1189 },
			["Hewters|lei-shen"] = { 9, 2, 93, 877 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1432 },
			["Guanyîn|raden"] = { 4, 6, -26, 1157 },
			["Møønzx|galakras"] = { 8, 2, 104, 1237 },
			["Radendznuts|raden"] = { 4, 6, -18, 1156 },
			["Statt|arugal-au"] = { 4, 5, -21, 1068 },
			["Isabellee|raden"] = { 4, 4, -18, 1344 },
			["Nazmirr|pagle"] = { 4, 4, -8, 192 },
			["Rockmejalala|nazgrim"] = { 6, 2, 39, 165 },
			["Xatica|pagle"] = { 4, 4, -9, 1254 },
			["Isåbell|pagle"] = { 1, 6, -16, 1237 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 355 },
			["Teatable|raden"] = { 6, 1, 7, 1147 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 1237 },
			["Dat|raden"] = { 5, 1, 90, 1139 },
			["Jimcramer|raden"] = { 4, 2, 22, 1237 },
			["Mikaylaa|raden"] = { 3, 3, -10, 1165 },
			["Mistortea|pagle"] = { 5, 1, 29, 1154 },
			["Spongeboby|pagle"] = { 4, 2, 25, 1237 },
			["Volcoom|pagle"] = { 5, 1, 55, 1417 },
			["Nurfmedk|raden"] = { 4, 1, 25, 29 },
			["Saintarmor|pagle"] = { 3, 2, -8, 183 },
			["Fingrplay|raden"] = { 1, 3, 12, 1184 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 1105 },
			["Nguyen|raden"] = { 0, 4, -40, 1431 },
			["Xatyka|pagle"] = { 0, 4, -56, 1294 },
			["Creamytotem|galakras"] = { 0, 3, 0, 1096 },
			["Gooseus|pagle"] = { 3, 0, 30, 939 },
			["Natalia|raden"] = { 2, 1, 23, 1315 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 1252 },
			["Cvs|raden"] = { 0, 2, 0, 1433 },
			["Delvina|raden"] = { 0, 2, -26, 1307 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 57 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 1124 },
			["Reckington|raden"] = { 2, 0, 0, 119 },
			["Tortaslayer|raden"] = { 2, 0, 2, 118 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 1417 },
			["Blankis|raden"] = { 0, 1, -12, 1297 },
			["Carnilumen|pagle"] = { 1, 0, 14, 157 },
			["Danyshadow|raden"] = { 0, 1, 0, 1382 },
			["Dominis|lei-shen"] = { 1, 0, 20, 969 },
			["Frasno|nazgrim"] = { 0, 1, -9, 1164 },
			["Hifukface|raden"] = { 1, 0, 5, 91 },
			["Huntardspec|raden"] = { 1, 0, 13, 90 },
			["Reckology|raden"] = { 1, 0, 12, 27 },
			["Roach|raden"] = { 0, 1, -7, 1264 },
			["Stattic|arugal-au"] = { 1, 0, 8, 1428 },
		},
	},
}

