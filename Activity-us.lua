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
	built = 1797307189,
	builtText = "2026-12-14 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Drgspit|pagle"] = { 3, 4, 17, 20 },
			["Holidayhamii|pagle"] = { 3, 4, 42, 44 },
			["Mondozen|raden"] = { 0, 2, -21, 6 },
			["Ohmsnothing|galakras"] = { 0, 1, 0, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Champmage|raden"] = { 4, 4, -28, 87 },
			["Drgspit|pagle"] = { 3, 4, 17, 20 },
			["Holidayhamii|pagle"] = { 3, 4, 42, 44 },
			["Musician|raden"] = { 2, 4, -48, 97 },
			["Stealurgirl|raden"] = { 2, 4, -48, 97 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 54 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 177 },
			["Laritza|lei-shen"] = { 2, 0, 14, 97 },
			["Mondozen|raden"] = { 0, 2, -21, 6 },
			["Saintarmor|pagle"] = { 2, 0, 17, 97 },
			["Suxatheals|pagle"] = { 0, 2, -4, 97 },
			["Carnilumen|pagle"] = { 1, 0, 5, 97 },
			["Hewters|lei-shen"] = { 1, 0, 8, 97 },
			["Nurfmedk|raden"] = { 1, 0, 10, 149 },
			["Reckology|raden"] = { 1, 0, 12, 147 },
			["Skeletonzx|galakras"] = { 1, 0, 5, 97 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Champmage|raden"] = { 4, 4, -28, 87 },
			["Nazmirr|pagle"] = { 4, 4, -8, 312 },
			["Drgspit|pagle"] = { 3, 4, 17, 20 },
			["Holidayhamii|pagle"] = { 3, 4, 42, 44 },
			["Saintarmor|pagle"] = { 5, 2, 9, 97 },
			["Musician|raden"] = { 2, 4, -48, 97 },
			["Stealurgirl|raden"] = { 2, 4, -48, 97 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 54 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 285 },
			["Carnilumen|pagle"] = { 2, 0, 19, 97 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 177 },
			["Laritza|lei-shen"] = { 2, 0, 14, 97 },
			["Mondozen|raden"] = { 0, 2, -21, 6 },
			["Reckington|raden"] = { 2, 0, 0, 239 },
			["Suxatheals|pagle"] = { 0, 2, -4, 97 },
			["Tortaslayer|raden"] = { 2, 0, 2, 238 },
			["Hewters|lei-shen"] = { 1, 0, 8, 97 },
			["Hifukface|raden"] = { 1, 0, 5, 211 },
			["Huntardspec|raden"] = { 1, 0, 13, 210 },
			["Nurfmedk|raden"] = { 1, 0, 10, 149 },
			["Reckology|raden"] = { 1, 0, 12, 147 },
			["Skeletonzx|galakras"] = { 1, 0, 5, 97 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 0, 33, 97 },
			["Champmage|raden"] = { 4, 4, -28, 87 },
			["Nazmirr|pagle"] = { 4, 4, -8, 312 },
			["Drgspit|pagle"] = { 3, 4, 17, 20 },
			["Holidayhamii|pagle"] = { 3, 4, 42, 44 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 475 },
			["Saintarmor|pagle"] = { 5, 2, 9, 97 },
			["Musician|raden"] = { 2, 4, -48, 97 },
			["Stealurgirl|raden"] = { 2, 4, -48, 97 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 54 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 285 },
			["Carnilumen|pagle"] = { 2, 0, 19, 97 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 177 },
			["Laritza|lei-shen"] = { 2, 0, 14, 97 },
			["Mondozen|raden"] = { 0, 2, -21, 6 },
			["Reckington|raden"] = { 2, 0, 0, 239 },
			["Suxatheals|pagle"] = { 0, 2, -4, 97 },
			["Tortaslayer|raden"] = { 2, 0, 2, 238 },
			["Hewters|lei-shen"] = { 1, 0, 8, 97 },
			["Hifukface|raden"] = { 1, 0, 5, 211 },
			["Huntardspec|raden"] = { 1, 0, 13, 210 },
			["Nurfmedk|raden"] = { 1, 0, 10, 149 },
			["Reckology|raden"] = { 1, 0, 12, 147 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 23, 10, 21, 97 },
			["Stealurgirl|raden"] = { 23, 10, 21, 97 },
			["Roaches|raden"] = { 12, 16, -34, 1337 },
			["Juliuscaesar|pagle"] = { 11, 16, 229, 997 },
			["Lunchmeat|nazgrim"] = { 14, 10, 49, 1177 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 1127 },
			["Reflex|raden"] = { 9, 12, 80, 1316 },
			["Statticw|arugal-au"] = { 12, 9, 0, 1131 },
			["Zuragoo|pagle"] = { 11, 7, -1, 1210 },
			["Plum|raden"] = { 10, 4, 55, 1401 },
			["Skeletonzx|galakras"] = { 10, 3, -15, 97 },
			["Blankisa|raden"] = { 3, 9, -49, 1424 },
			["Paulmanafort|pagle"] = { 4, 8, -37, 1317 },
			["Fefy|pagle"] = { 5, 6, 67, 1309 },
			["Holidayhamii|pagle"] = { 5, 6, 66, 44 },
			["Guanyîn|raden"] = { 4, 6, -26, 1277 },
			["Hewters|lei-shen"] = { 8, 2, 76, 97 },
			["Møønzx|galakras"] = { 8, 2, 104, 1357 },
			["Radendznuts|raden"] = { 4, 6, -18, 1276 },
			["Statt|arugal-au"] = { 4, 5, -21, 1188 },
			["Champmage|raden"] = { 4, 4, -28, 87 },
			["Nazmirr|pagle"] = { 4, 4, -8, 312 },
			["Chotter|pagle"] = { 0, 7, 0, 1437 },
			["Drgspit|pagle"] = { 3, 4, 17, 20 },
			["Isåbell|pagle"] = { 1, 6, -16, 1357 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 475 },
			["Saintarmor|pagle"] = { 5, 2, 9, 97 },
			["Teatable|raden"] = { 6, 1, 7, 1267 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 1357 },
			["Dat|raden"] = { 5, 1, 90, 1259 },
			["Jimcramer|raden"] = { 4, 2, 22, 1357 },
			["Mikaylaa|raden"] = { 3, 3, -10, 1285 },
			["Mistortea|pagle"] = { 5, 1, 29, 1274 },
			["Spongeboby|pagle"] = { 4, 2, 25, 1357 },
			["Nurfmedk|raden"] = { 4, 1, 25, 149 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 54 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 285 },
			["Fingrplay|raden"] = { 1, 3, 12, 1304 },
			["Xatyka|pagle"] = { 0, 4, -56, 1414 },
			["Creamytotem|galakras"] = { 0, 3, 0, 1216 },
			["Gooseus|pagle"] = { 3, 0, 30, 1059 },
			["Natalia|raden"] = { 2, 1, 23, 1435 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 1372 },
			["Xatica|pagle"] = { 3, 0, 33, 1374 },
			["Carnilumen|pagle"] = { 2, 0, 19, 97 },
			["Delvina|raden"] = { 0, 2, -26, 1427 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 177 },
			["Laritza|lei-shen"] = { 2, 0, 14, 97 },
			["Mondozen|raden"] = { 0, 2, -21, 6 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 1244 },
			["Reckington|raden"] = { 2, 0, 0, 239 },
			["Suxatheals|pagle"] = { 0, 2, -4, 97 },
			["Tortaslayer|raden"] = { 2, 0, 2, 238 },
			["Blankis|raden"] = { 0, 1, -12, 1417 },
			["Dominis|lei-shen"] = { 1, 0, 20, 1089 },
			["Frasno|nazgrim"] = { 0, 1, -9, 1284 },
			["Hifukface|raden"] = { 1, 0, 5, 211 },
			["Huntardspec|raden"] = { 1, 0, 13, 210 },
			["Reckology|raden"] = { 1, 0, 12, 147 },
			["Roach|raden"] = { 0, 1, -7, 1384 },
		},
	},
}

