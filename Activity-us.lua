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
	built = 1797281988,
	builtText = "2026-12-14 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 8, 0, 28, 37 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 8, 0, 28, 37 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 55 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 8, 0, 28, 37 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 55 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 9, 3, -20, 37 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 55 },
			["Hewters|lei-shen"] = { 4, 0, 46, 577 },
			["Juliuscaesar|pagle"] = { 1, 3, 23, 577 },
			["Nurfmedk|raden"] = { 3, 1, 15, 708 },
			["Statticw|arugal-au"] = { 1, 3, -27, 711 },
			["Chiokeme|arugal-au"] = { 3, 0, 30, 707 },
			["Gooseus|pagle"] = { 3, 0, 30, 639 },
			["Dominis|lei-shen"] = { 1, 0, 20, 669 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 14, 16, 299, 577 },
			["Roaches|raden"] = { 12, 16, -34, 917 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 757 },
			["Musician|raden"] = { 21, 6, 69, 797 },
			["Stealurgirl|raden"] = { 21, 6, 69, 797 },
			["Atreyuz|galakras"] = { 16, 10, -22, 1164 },
			["Dankenbrew|lei-shen"] = { 16, 10, -22, 1163 },
			["Statticw|arugal-au"] = { 15, 9, 25, 711 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 707 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 897 },
			["Reflex|raden"] = { 9, 12, 80, 896 },
			["Hewters|lei-shen"] = { 12, 8, 119, 577 },
			["Zuragoo|pagle"] = { 11, 7, -1, 790 },
			["Plum|raden"] = { 10, 6, 32, 981 },
			["Chotter|pagle"] = { 1, 14, 14, 1017 },
			["Blankisa|raden"] = { 3, 9, -49, 1004 },
			["Skeletonzx|galakras"] = { 9, 3, -20, 37 },
			["Fefy|pagle"] = { 5, 6, 67, 889 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1132 },
			["Guanyîn|raden"] = { 4, 6, -26, 857 },
			["Jizzyreincar|raden"] = { 7, 3, 27, 55 },
			["Møønzx|galakras"] = { 8, 2, 104, 937 },
			["Radendznuts|raden"] = { 4, 6, -18, 856 },
			["Statt|arugal-au"] = { 4, 5, -21, 768 },
			["Eixilddam|pagle"] = { 7, 1, 52, 1149 },
			["Isabellee|raden"] = { 4, 4, -18, 1044 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 1235 },
			["Xatica|pagle"] = { 4, 4, -9, 954 },
			["Isåbell|pagle"] = { 1, 6, -16, 937 },
			["Protmain|raden"] = { 3, 4, 0, 1153 },
			["Teatable|raden"] = { 6, 1, 7, 847 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 937 },
			["Dat|raden"] = { 5, 1, 90, 839 },
			["Jimcramer|raden"] = { 4, 2, 22, 937 },
			["Mikaylaa|raden"] = { 3, 3, -10, 865 },
			["Mistortea|pagle"] = { 5, 1, 29, 854 },
			["Spongeboby|pagle"] = { 4, 2, 25, 937 },
			["Volcoom|pagle"] = { 5, 1, 55, 1117 },
			["Ngmi|pagle"] = { 3, 2, 44, 1201 },
			["Fingrplay|raden"] = { 1, 3, 12, 884 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 805 },
			["Hueland|raden"] = { 1, 3, -7, 1375 },
			["Nguyen|raden"] = { 0, 4, -40, 1131 },
			["Nurfmedk|raden"] = { 3, 1, 15, 708 },
			["Sheerwill|pagle"] = { 2, 2, 18, 1389 },
			["Xatyka|pagle"] = { 0, 4, -56, 994 },
			["Creamytotem|galakras"] = { 0, 3, 0, 796 },
			["Gooseus|pagle"] = { 3, 0, 30, 639 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 1414 },
			["Natalia|raden"] = { 2, 1, 23, 1015 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 952 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 1117 },
			["Cvs|raden"] = { 0, 2, 0, 1133 },
			["Delvina|raden"] = { 0, 2, -26, 1007 },
			["Drogon|immerseus"] = { 0, 2, -11, 1272 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 824 },
			["Stattic|arugal-au"] = { 2, 0, 12, 1128 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 1271 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 1117 },
			["Blankis|raden"] = { 0, 1, -12, 997 },
			["Danyshadow|raden"] = { 0, 1, 0, 1082 },
			["Dominis|lei-shen"] = { 1, 0, 20, 669 },
			["Frasno|nazgrim"] = { 0, 1, -9, 864 },
			["Roach|raden"] = { 0, 1, -7, 964 },
		},
	},
}

