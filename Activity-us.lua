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
	built = 1797289190,
	builtText = "2026-12-14 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 3, 2, -8, 3 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 8, 0, 28, 157 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 175 },
			["Saintarmor|pagle"] = { 3, 2, -8, 3 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 8, 0, 28, 157 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 175 },
			["Saintarmor|pagle"] = { 3, 2, -8, 3 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 3, -20, 157 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 175 },
			["Saintarmor|pagle"] = { 3, 2, -8, 3 },
			["Hewters|lei-shen"] = { 4, 0, 46, 697 },
			["Juliuscaesar|pagle"] = { 1, 3, 23, 697 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 14, 16, 299, 697 },
			["Roaches|raden"] = { 12, 16, -34, 1037 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 877 },
			["Musician|raden"] = { 21, 6, 69, 917 },
			["Stealurgirl|raden"] = { 21, 6, 69, 917 },
			["Dankenbrew|lei-shen"] = { 16, 10, -22, 1283 },
			["Statticw|arugal-au"] = { 15, 9, 25, 831 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 827 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 1017 },
			["Reflex|raden"] = { 9, 12, 80, 1016 },
			["Hewters|lei-shen"] = { 12, 8, 119, 697 },
			["Zuragoo|pagle"] = { 11, 7, -1, 910 },
			["Atreyuz|galakras"] = { 10, 7, -2, 1284 },
			["Plum|raden"] = { 10, 6, 32, 1101 },
			["Chotter|pagle"] = { 0, 13, -5, 1137 },
			["Blankisa|raden"] = { 3, 9, -49, 1124 },
			["Skeletonzx|galakras"] = { 9, 3, -20, 157 },
			["Fefy|pagle"] = { 5, 6, 67, 1009 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1252 },
			["Guanyîn|raden"] = { 4, 6, -26, 977 },
			["Jizzyreincar|raden"] = { 7, 3, 27, 175 },
			["Møønzx|galakras"] = { 8, 2, 104, 1057 },
			["Radendznuts|raden"] = { 4, 6, -18, 976 },
			["Statt|arugal-au"] = { 4, 5, -21, 888 },
			["Eixilddam|pagle"] = { 7, 1, 52, 1269 },
			["Isabellee|raden"] = { 4, 4, -18, 1164 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 1355 },
			["Xatica|pagle"] = { 4, 4, -9, 1074 },
			["Isåbell|pagle"] = { 1, 6, -16, 1057 },
			["Protmain|raden"] = { 3, 4, 0, 1273 },
			["Teatable|raden"] = { 6, 1, 7, 967 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 1057 },
			["Dat|raden"] = { 5, 1, 90, 959 },
			["Jimcramer|raden"] = { 4, 2, 22, 1057 },
			["Mikaylaa|raden"] = { 3, 3, -10, 985 },
			["Mistortea|pagle"] = { 5, 1, 29, 975 },
			["Spongeboby|pagle"] = { 4, 2, 25, 1057 },
			["Volcoom|pagle"] = { 5, 1, 55, 1237 },
			["Ngmi|pagle"] = { 3, 2, 44, 1321 },
			["Saintarmor|pagle"] = { 3, 2, -8, 3 },
			["Fingrplay|raden"] = { 1, 3, 12, 1004 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 925 },
			["Nguyen|raden"] = { 0, 4, -40, 1251 },
			["Nurfmedk|raden"] = { 3, 1, 15, 828 },
			["Xatyka|pagle"] = { 0, 4, -56, 1114 },
			["Creamytotem|galakras"] = { 0, 3, 0, 916 },
			["Gooseus|pagle"] = { 3, 0, 30, 759 },
			["Natalia|raden"] = { 2, 1, 23, 1135 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 1072 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 1237 },
			["Cvs|raden"] = { 0, 2, 0, 1253 },
			["Delvina|raden"] = { 0, 2, -26, 1127 },
			["Drogon|immerseus"] = { 0, 2, -11, 1393 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 944 },
			["Stattic|arugal-au"] = { 2, 0, 12, 1248 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 1391 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 1237 },
			["Blankis|raden"] = { 0, 1, -12, 1117 },
			["Danyshadow|raden"] = { 0, 1, 0, 1202 },
			["Dominis|lei-shen"] = { 1, 0, 20, 789 },
			["Frasno|nazgrim"] = { 0, 1, -9, 984 },
			["Roach|raden"] = { 0, 1, -7, 1084 },
		},
	},
}

