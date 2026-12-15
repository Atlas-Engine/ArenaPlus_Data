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
	built = 1797296386,
	builtText = "2026-12-14 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Reckington|raden"] = { 2, 0, 0, 59 },
			["Tortaslayer|raden"] = { 2, 0, 2, 58 },
			["Hifukface|raden"] = { 1, 0, 5, 31 },
			["Huntardspec|raden"] = { 1, 0, 13, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nazmirr|pagle"] = { 4, 4, -8, 132 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 104 },
			["Saintarmor|pagle"] = { 3, 2, -8, 123 },
			["Reckington|raden"] = { 2, 0, 0, 59 },
			["Tortaslayer|raden"] = { 2, 0, 2, 58 },
			["Carnilumen|pagle"] = { 1, 0, 14, 97 },
			["Hifukface|raden"] = { 1, 0, 5, 31 },
			["Huntardspec|raden"] = { 1, 0, 13, 29 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nazmirr|pagle"] = { 4, 4, -8, 132 },
			["Skeletonzx|galakras"] = { 8, 0, 28, 277 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 295 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 104 },
			["Saintarmor|pagle"] = { 3, 2, -8, 123 },
			["Reckington|raden"] = { 2, 0, 0, 59 },
			["Tortaslayer|raden"] = { 2, 0, 2, 58 },
			["Carnilumen|pagle"] = { 1, 0, 14, 97 },
			["Hifukface|raden"] = { 1, 0, 5, 31 },
			["Huntardspec|raden"] = { 1, 0, 13, 29 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 0, 28, 277 },
			["Nazmirr|pagle"] = { 4, 4, -8, 132 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 295 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 104 },
			["Saintarmor|pagle"] = { 3, 2, -8, 123 },
			["Reckington|raden"] = { 2, 0, 0, 59 },
			["Tortaslayer|raden"] = { 2, 0, 2, 58 },
			["Carnilumen|pagle"] = { 1, 0, 14, 97 },
			["Hifukface|raden"] = { 1, 0, 5, 31 },
			["Huntardspec|raden"] = { 1, 0, 13, 29 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 14, 16, 299, 817 },
			["Roaches|raden"] = { 12, 16, -34, 1157 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 997 },
			["Musician|raden"] = { 21, 6, 69, 1037 },
			["Stealurgirl|raden"] = { 21, 6, 69, 1037 },
			["Statticw|arugal-au"] = { 15, 9, 25, 951 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 947 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 1136 },
			["Reflex|raden"] = { 9, 12, 80, 1136 },
			["Zuragoo|pagle"] = { 11, 7, -1, 1030 },
			["Plum|raden"] = { 10, 6, 32, 1221 },
			["Atreyuz|galakras"] = { 7, 7, -29, 1404 },
			["Dankenbrew|lei-shen"] = { 7, 7, -29, 1403 },
			["Chotter|pagle"] = { 0, 13, -5, 1257 },
			["Blankisa|raden"] = { 3, 9, -49, 1244 },
			["Skeletonzx|galakras"] = { 9, 3, -20, 277 },
			["Fefy|pagle"] = { 5, 6, 67, 1129 },
			["Hewters|lei-shen"] = { 9, 2, 93, 817 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1372 },
			["Guanyîn|raden"] = { 4, 6, -26, 1096 },
			["Møønzx|galakras"] = { 8, 2, 104, 1177 },
			["Radendznuts|raden"] = { 4, 6, -18, 1096 },
			["Statt|arugal-au"] = { 4, 5, -21, 1008 },
			["Eixilddam|pagle"] = { 7, 1, 52, 1389 },
			["Isabellee|raden"] = { 4, 4, -18, 1284 },
			["Nazmirr|pagle"] = { 4, 4, -8, 132 },
			["Rockmejalala|nazgrim"] = { 6, 2, 39, 104 },
			["Xatica|pagle"] = { 4, 4, -9, 1194 },
			["Isåbell|pagle"] = { 1, 6, -16, 1177 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 295 },
			["Protmain|raden"] = { 3, 4, 0, 1393 },
			["Teatable|raden"] = { 6, 1, 7, 1087 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 1177 },
			["Dat|raden"] = { 5, 1, 90, 1079 },
			["Jimcramer|raden"] = { 4, 2, 22, 1177 },
			["Mikaylaa|raden"] = { 3, 3, -10, 1105 },
			["Mistortea|pagle"] = { 5, 1, 29, 1094 },
			["Spongeboby|pagle"] = { 4, 2, 25, 1177 },
			["Volcoom|pagle"] = { 5, 1, 55, 1357 },
			["Saintarmor|pagle"] = { 3, 2, -8, 123 },
			["Fingrplay|raden"] = { 1, 3, 12, 1124 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 1045 },
			["Nguyen|raden"] = { 0, 4, -40, 1371 },
			["Nurfmedk|raden"] = { 3, 1, 15, 948 },
			["Xatyka|pagle"] = { 0, 4, -56, 1234 },
			["Creamytotem|galakras"] = { 0, 3, 0, 1036 },
			["Gooseus|pagle"] = { 3, 0, 30, 879 },
			["Natalia|raden"] = { 2, 1, 23, 1255 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 1192 },
			["Cvs|raden"] = { 0, 2, 0, 1373 },
			["Delvina|raden"] = { 0, 2, -26, 1247 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 1064 },
			["Reckington|raden"] = { 2, 0, 0, 59 },
			["Stattic|arugal-au"] = { 2, 0, 12, 1368 },
			["Tortaslayer|raden"] = { 2, 0, 2, 58 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 1357 },
			["Blankis|raden"] = { 0, 1, -12, 1237 },
			["Carnilumen|pagle"] = { 1, 0, 14, 97 },
			["Danyshadow|raden"] = { 0, 1, 0, 1322 },
			["Dominis|lei-shen"] = { 1, 0, 20, 909 },
			["Frasno|nazgrim"] = { 0, 1, -9, 1104 },
			["Hifukface|raden"] = { 1, 0, 5, 31 },
			["Huntardspec|raden"] = { 1, 0, 13, 29 },
			["Roach|raden"] = { 0, 1, -7, 1204 },
		},
	},
}

