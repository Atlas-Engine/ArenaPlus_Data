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
	built = 1797303587,
	builtText = "2026-12-14 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Champmage|raden"] = { 4, 4, -28, 27 },
			["Musician|raden"] = { 2, 4, -48, 37 },
			["Stealurgirl|raden"] = { 2, 4, -48, 37 },
			["Ohmsnothing|galakras"] = { 0, 4, -12, 37 },
			["Laritza|lei-shen"] = { 2, 0, 14, 37 },
			["Saintarmor|pagle"] = { 2, 0, 17, 37 },
			["Suxatheals|pagle"] = { 0, 2, -4, 37 },
			["Carnilumen|pagle"] = { 1, 0, 5, 37 },
			["Hewters|lei-shen"] = { 1, 0, 8, 37 },
			["Skeletonzx|galakras"] = { 1, 0, 5, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Champmage|raden"] = { 4, 4, -28, 27 },
			["Musician|raden"] = { 2, 4, -48, 37 },
			["Stealurgirl|raden"] = { 2, 4, -48, 37 },
			["Ohmsnothing|galakras"] = { 0, 4, -12, 37 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 117 },
			["Laritza|lei-shen"] = { 2, 0, 14, 37 },
			["Reckington|raden"] = { 2, 0, 0, 179 },
			["Saintarmor|pagle"] = { 2, 0, 17, 37 },
			["Suxatheals|pagle"] = { 0, 2, -4, 37 },
			["Tortaslayer|raden"] = { 2, 0, 2, 178 },
			["Carnilumen|pagle"] = { 1, 0, 5, 37 },
			["Hewters|lei-shen"] = { 1, 0, 8, 37 },
			["Hifukface|raden"] = { 1, 0, 5, 151 },
			["Huntardspec|raden"] = { 1, 0, 13, 150 },
			["Nurfmedk|raden"] = { 1, 0, 10, 89 },
			["Reckology|raden"] = { 1, 0, 12, 87 },
			["Skeletonzx|galakras"] = { 1, 0, 5, 37 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Champmage|raden"] = { 4, 4, -28, 27 },
			["Nazmirr|pagle"] = { 4, 4, -8, 252 },
			["Saintarmor|pagle"] = { 5, 2, 9, 37 },
			["Musician|raden"] = { 2, 4, -48, 37 },
			["Stealurgirl|raden"] = { 2, 4, -48, 37 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 224 },
			["Ohmsnothing|galakras"] = { 0, 4, -12, 37 },
			["Carnilumen|pagle"] = { 2, 0, 19, 37 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 117 },
			["Laritza|lei-shen"] = { 2, 0, 14, 37 },
			["Reckington|raden"] = { 2, 0, 0, 179 },
			["Suxatheals|pagle"] = { 0, 2, -4, 37 },
			["Tortaslayer|raden"] = { 2, 0, 2, 178 },
			["Hewters|lei-shen"] = { 1, 0, 8, 37 },
			["Hifukface|raden"] = { 1, 0, 5, 151 },
			["Huntardspec|raden"] = { 1, 0, 13, 150 },
			["Nurfmedk|raden"] = { 1, 0, 10, 89 },
			["Reckology|raden"] = { 1, 0, 12, 87 },
			["Skeletonzx|galakras"] = { 1, 0, 5, 37 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 0, 33, 37 },
			["Champmage|raden"] = { 4, 4, -28, 27 },
			["Nazmirr|pagle"] = { 4, 4, -8, 252 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 415 },
			["Saintarmor|pagle"] = { 5, 2, 9, 37 },
			["Musician|raden"] = { 2, 4, -48, 37 },
			["Stealurgirl|raden"] = { 2, 4, -48, 37 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 224 },
			["Ohmsnothing|galakras"] = { 0, 4, -12, 37 },
			["Carnilumen|pagle"] = { 2, 0, 19, 37 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 117 },
			["Laritza|lei-shen"] = { 2, 0, 14, 37 },
			["Reckington|raden"] = { 2, 0, 0, 179 },
			["Suxatheals|pagle"] = { 0, 2, -4, 37 },
			["Tortaslayer|raden"] = { 2, 0, 2, 178 },
			["Hewters|lei-shen"] = { 1, 0, 8, 37 },
			["Hifukface|raden"] = { 1, 0, 5, 151 },
			["Huntardspec|raden"] = { 1, 0, 13, 150 },
			["Nurfmedk|raden"] = { 1, 0, 10, 89 },
			["Reckology|raden"] = { 1, 0, 12, 87 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 23, 10, 21, 37 },
			["Stealurgirl|raden"] = { 23, 10, 21, 37 },
			["Roaches|raden"] = { 12, 16, -34, 1277 },
			["Juliuscaesar|pagle"] = { 11, 16, 229, 937 },
			["Lunchmeat|nazgrim"] = { 14, 10, 49, 1117 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 1067 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 1257 },
			["Reflex|raden"] = { 9, 12, 80, 1256 },
			["Statticw|arugal-au"] = { 12, 9, 0, 1071 },
			["Zuragoo|pagle"] = { 11, 7, -1, 1150 },
			["Plum|raden"] = { 10, 4, 55, 1341 },
			["Skeletonzx|galakras"] = { 10, 3, -15, 37 },
			["Blankisa|raden"] = { 3, 9, -49, 1364 },
			["Fefy|pagle"] = { 5, 6, 67, 1249 },
			["Guanyîn|raden"] = { 4, 6, -26, 1216 },
			["Hewters|lei-shen"] = { 8, 2, 76, 37 },
			["Møønzx|galakras"] = { 8, 2, 104, 1297 },
			["Radendznuts|raden"] = { 4, 6, -18, 1216 },
			["Statt|arugal-au"] = { 4, 5, -21, 1128 },
			["Champmage|raden"] = { 4, 4, -28, 27 },
			["Isabellee|raden"] = { 4, 4, -18, 1404 },
			["Nazmirr|pagle"] = { 4, 4, -8, 252 },
			["Xatica|pagle"] = { 4, 4, -9, 1314 },
			["Chotter|pagle"] = { 0, 7, 0, 1377 },
			["Isåbell|pagle"] = { 1, 6, -16, 1297 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 415 },
			["Saintarmor|pagle"] = { 5, 2, 9, 37 },
			["Teatable|raden"] = { 6, 1, 7, 1207 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 1297 },
			["Dat|raden"] = { 5, 1, 90, 1199 },
			["Jimcramer|raden"] = { 4, 2, 22, 1297 },
			["Mikaylaa|raden"] = { 3, 3, -10, 1225 },
			["Mistortea|pagle"] = { 5, 1, 29, 1214 },
			["Spongeboby|pagle"] = { 4, 2, 25, 1297 },
			["Nurfmedk|raden"] = { 4, 1, 25, 89 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 224 },
			["Fingrplay|raden"] = { 1, 3, 12, 1244 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 1165 },
			["Ohmsnothing|galakras"] = { 0, 4, -12, 37 },
			["Xatyka|pagle"] = { 0, 4, -56, 1354 },
			["Creamytotem|galakras"] = { 0, 3, 0, 1156 },
			["Gooseus|pagle"] = { 3, 0, 30, 999 },
			["Natalia|raden"] = { 2, 1, 23, 1375 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 1312 },
			["Carnilumen|pagle"] = { 2, 0, 19, 37 },
			["Delvina|raden"] = { 0, 2, -26, 1367 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 117 },
			["Laritza|lei-shen"] = { 2, 0, 14, 37 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 1184 },
			["Reckington|raden"] = { 2, 0, 0, 179 },
			["Suxatheals|pagle"] = { 0, 2, -4, 37 },
			["Tortaslayer|raden"] = { 2, 0, 2, 178 },
			["Blankis|raden"] = { 0, 1, -12, 1357 },
			["Dominis|lei-shen"] = { 1, 0, 20, 1029 },
			["Frasno|nazgrim"] = { 0, 1, -9, 1224 },
			["Hifukface|raden"] = { 1, 0, 5, 151 },
			["Huntardspec|raden"] = { 1, 0, 13, 150 },
			["Reckology|raden"] = { 1, 0, 12, 87 },
			["Roach|raden"] = { 0, 1, -7, 1324 },
		},
	},
}

