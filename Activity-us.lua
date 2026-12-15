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
	built = 1797292792,
	builtText = "2026-12-14 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 45 },
			["Carnilumen|pagle"] = { 1, 0, 14, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nazmirr|pagle"] = { 4, 4, -8, 72 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 45 },
			["Saintarmor|pagle"] = { 3, 2, -8, 63 },
			["Carnilumen|pagle"] = { 1, 0, 14, 37 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nazmirr|pagle"] = { 4, 4, -8, 72 },
			["Skeletonzx|galakras"] = { 8, 0, 28, 217 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 235 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 45 },
			["Saintarmor|pagle"] = { 3, 2, -8, 63 },
			["Carnilumen|pagle"] = { 1, 0, 14, 37 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 0, 28, 217 },
			["Nazmirr|pagle"] = { 4, 4, -8, 72 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 235 },
			["Rockmejalala|nazgrim"] = { 3, 2, 10, 45 },
			["Saintarmor|pagle"] = { 3, 2, -8, 63 },
			["Carnilumen|pagle"] = { 1, 0, 14, 37 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 14, 16, 299, 757 },
			["Roaches|raden"] = { 12, 16, -34, 1097 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 937 },
			["Musician|raden"] = { 21, 6, 69, 977 },
			["Stealurgirl|raden"] = { 21, 6, 69, 977 },
			["Statticw|arugal-au"] = { 15, 9, 25, 891 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 887 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 1077 },
			["Reflex|raden"] = { 9, 12, 80, 1076 },
			["Zuragoo|pagle"] = { 11, 7, -1, 970 },
			["Plum|raden"] = { 10, 6, 32, 1161 },
			["Atreyuz|galakras"] = { 7, 7, -29, 1344 },
			["Dankenbrew|lei-shen"] = { 7, 7, -29, 1343 },
			["Chotter|pagle"] = { 0, 13, -5, 1197 },
			["Blankisa|raden"] = { 3, 9, -49, 1184 },
			["Skeletonzx|galakras"] = { 9, 3, -20, 217 },
			["Fefy|pagle"] = { 5, 6, 67, 1070 },
			["Hewters|lei-shen"] = { 9, 2, 93, 757 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1312 },
			["Guanyîn|raden"] = { 4, 6, -26, 1037 },
			["Møønzx|galakras"] = { 8, 2, 104, 1117 },
			["Radendznuts|raden"] = { 4, 6, -18, 1037 },
			["Statt|arugal-au"] = { 4, 5, -21, 948 },
			["Eixilddam|pagle"] = { 7, 1, 52, 1329 },
			["Isabellee|raden"] = { 4, 4, -18, 1224 },
			["Nazmirr|pagle"] = { 4, 4, -8, 72 },
			["Rockmejalala|nazgrim"] = { 6, 2, 39, 45 },
			["Xatica|pagle"] = { 4, 4, -9, 1134 },
			["Isåbell|pagle"] = { 1, 6, -16, 1117 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 235 },
			["Protmain|raden"] = { 3, 4, 0, 1334 },
			["Teatable|raden"] = { 6, 1, 7, 1027 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 1117 },
			["Dat|raden"] = { 5, 1, 90, 1019 },
			["Jimcramer|raden"] = { 4, 2, 22, 1117 },
			["Mikaylaa|raden"] = { 3, 3, -10, 1045 },
			["Mistortea|pagle"] = { 5, 1, 29, 1035 },
			["Spongeboby|pagle"] = { 4, 2, 25, 1117 },
			["Volcoom|pagle"] = { 5, 1, 55, 1297 },
			["Ngmi|pagle"] = { 3, 2, 44, 1381 },
			["Saintarmor|pagle"] = { 3, 2, -8, 63 },
			["Statticmw|arugal-au"] = { 2, 3, -6, 1415 },
			["Fingrplay|raden"] = { 1, 3, 12, 1064 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 985 },
			["Nguyen|raden"] = { 0, 4, -40, 1311 },
			["Nurfmedk|raden"] = { 3, 1, 15, 888 },
			["Xatyka|pagle"] = { 0, 4, -56, 1174 },
			["Creamytotem|galakras"] = { 0, 3, 0, 976 },
			["Gooseus|pagle"] = { 3, 0, 30, 819 },
			["Natalia|raden"] = { 2, 1, 23, 1195 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 1132 },
			["Cvs|raden"] = { 0, 2, 0, 1313 },
			["Delvina|raden"] = { 0, 2, -26, 1187 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 1004 },
			["Stattic|arugal-au"] = { 2, 0, 12, 1308 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 1297 },
			["Blankis|raden"] = { 0, 1, -12, 1178 },
			["Carnilumen|pagle"] = { 1, 0, 14, 37 },
			["Danyshadow|raden"] = { 0, 1, 0, 1262 },
			["Dominis|lei-shen"] = { 1, 0, 20, 849 },
			["Frasno|nazgrim"] = { 0, 1, -9, 1044 },
			["Roach|raden"] = { 0, 1, -7, 1144 },
		},
	},
}

