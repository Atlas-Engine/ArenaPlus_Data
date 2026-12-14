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
	built = 1797285589,
	builtText = "2026-12-14 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 8, 0, 28, 97 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 115 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 8, 0, 28, 97 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 115 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 3, -20, 97 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 115 },
			["Hewters|lei-shen"] = { 4, 0, 46, 637 },
			["Juliuscaesar|pagle"] = { 1, 3, 23, 637 },
			["Gooseus|pagle"] = { 3, 0, 30, 699 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 14, 16, 299, 637 },
			["Roaches|raden"] = { 12, 16, -34, 977 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 817 },
			["Musician|raden"] = { 21, 6, 69, 857 },
			["Stealurgirl|raden"] = { 21, 6, 69, 857 },
			["Atreyuz|galakras"] = { 16, 10, -22, 1224 },
			["Dankenbrew|lei-shen"] = { 16, 10, -22, 1223 },
			["Statticw|arugal-au"] = { 15, 9, 25, 771 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 767 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 957 },
			["Reflex|raden"] = { 9, 12, 80, 956 },
			["Hewters|lei-shen"] = { 12, 8, 119, 637 },
			["Zuragoo|pagle"] = { 11, 7, -1, 850 },
			["Plum|raden"] = { 10, 6, 32, 1041 },
			["Chotter|pagle"] = { 1, 14, 14, 1077 },
			["Blankisa|raden"] = { 3, 9, -49, 1064 },
			["Skeletonzx|galakras"] = { 9, 3, -20, 97 },
			["Fefy|pagle"] = { 5, 6, 67, 949 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1192 },
			["Guanyîn|raden"] = { 4, 6, -26, 917 },
			["Jizzyreincar|raden"] = { 7, 3, 27, 115 },
			["Møønzx|galakras"] = { 8, 2, 104, 997 },
			["Radendznuts|raden"] = { 4, 6, -18, 916 },
			["Statt|arugal-au"] = { 4, 5, -21, 828 },
			["Eixilddam|pagle"] = { 7, 1, 52, 1209 },
			["Isabellee|raden"] = { 4, 4, -18, 1104 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 1295 },
			["Xatica|pagle"] = { 4, 4, -9, 1014 },
			["Isåbell|pagle"] = { 1, 6, -16, 997 },
			["Protmain|raden"] = { 3, 4, 0, 1213 },
			["Teatable|raden"] = { 6, 1, 7, 907 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 997 },
			["Dat|raden"] = { 5, 1, 90, 899 },
			["Jimcramer|raden"] = { 4, 2, 22, 997 },
			["Mikaylaa|raden"] = { 3, 3, -10, 925 },
			["Mistortea|pagle"] = { 5, 1, 29, 914 },
			["Spongeboby|pagle"] = { 4, 2, 25, 997 },
			["Volcoom|pagle"] = { 5, 1, 55, 1177 },
			["Ngmi|pagle"] = { 3, 2, 44, 1261 },
			["Fingrplay|raden"] = { 1, 3, 12, 944 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 865 },
			["Hueland|raden"] = { 1, 3, -7, 1435 },
			["Nguyen|raden"] = { 0, 4, -40, 1191 },
			["Nurfmedk|raden"] = { 3, 1, 15, 768 },
			["Xatyka|pagle"] = { 0, 4, -56, 1054 },
			["Creamytotem|galakras"] = { 0, 3, 0, 856 },
			["Gooseus|pagle"] = { 3, 0, 30, 699 },
			["Natalia|raden"] = { 2, 1, 23, 1075 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 1012 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 1177 },
			["Cvs|raden"] = { 0, 2, 0, 1193 },
			["Delvina|raden"] = { 0, 2, -26, 1067 },
			["Drogon|immerseus"] = { 0, 2, -11, 1332 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 884 },
			["Stattic|arugal-au"] = { 2, 0, 12, 1188 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 1331 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 1177 },
			["Blankis|raden"] = { 0, 1, -12, 1057 },
			["Danyshadow|raden"] = { 0, 1, 0, 1142 },
			["Dominis|lei-shen"] = { 1, 0, 20, 729 },
			["Frasno|nazgrim"] = { 0, 1, -9, 924 },
			["Roach|raden"] = { 0, 1, -7, 1024 },
		},
	},
}

