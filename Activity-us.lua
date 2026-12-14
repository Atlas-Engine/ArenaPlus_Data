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
	built = 1797278388,
	builtText = "2026-12-14 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 1, 0, 0, 337 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 8, 13, 164, 517 },
			["Lunchmeat|nazgrim"] = { 11, 7, 36, 697 },
			["Statt|arugal-au"] = { 4, 5, -21, 708 },
			["Hewters|lei-shen"] = { 6, 2, 59, 517 },
			["Chiokeme|arugal-au"] = { 3, 1, 15, 647 },
			["Nurfmedk|raden"] = { 3, 1, 15, 648 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 337 },
			["Statticw|arugal-au"] = { 1, 3, -27, 651 },
			["Gooseus|pagle"] = { 3, 0, 30, 579 },
			["Dominis|lei-shen"] = { 1, 0, 20, 609 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 21, 10, 1, 1104 },
			["Dankenbrew|lei-shen"] = { 21, 10, 1, 1103 },
			["Juliuscaesar|pagle"] = { 14, 16, 299, 517 },
			["Roaches|raden"] = { 12, 16, -34, 857 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 697 },
			["Musician|raden"] = { 21, 6, 69, 737 },
			["Stealurgirl|raden"] = { 21, 6, 69, 737 },
			["Hewters|lei-shen"] = { 16, 10, 181, 517 },
			["Statticw|arugal-au"] = { 15, 9, 25, 651 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 647 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 837 },
			["Reflex|raden"] = { 9, 12, 80, 836 },
			["Zuragoo|pagle"] = { 11, 7, -1, 730 },
			["Plum|raden"] = { 10, 6, 32, 921 },
			["Chotter|pagle"] = { 1, 14, 14, 957 },
			["Blankisa|raden"] = { 3, 9, -49, 944 },
			["Fefy|pagle"] = { 5, 6, 67, 829 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1072 },
			["Guanyîn|raden"] = { 4, 6, -26, 797 },
			["Møønzx|galakras"] = { 8, 2, 104, 877 },
			["Radendznuts|raden"] = { 4, 6, -18, 796 },
			["Statt|arugal-au"] = { 4, 5, -21, 708 },
			["Eixilddam|pagle"] = { 7, 1, 52, 1089 },
			["Isabellee|raden"] = { 4, 4, -18, 984 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 1243 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 1175 },
			["Xatica|pagle"] = { 4, 4, -9, 894 },
			["Isåbell|pagle"] = { 1, 6, -16, 877 },
			["Protmain|raden"] = { 3, 4, 0, 1093 },
			["Teatable|raden"] = { 6, 1, 7, 787 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 877 },
			["Dat|raden"] = { 5, 1, 90, 779 },
			["Jimcramer|raden"] = { 4, 2, 22, 877 },
			["Mikaylaa|raden"] = { 3, 3, -10, 805 },
			["Mistortea|pagle"] = { 5, 1, 29, 794 },
			["Spongeboby|pagle"] = { 4, 2, 25, 877 },
			["Volcoom|pagle"] = { 5, 1, 55, 1057 },
			["Ngmi|pagle"] = { 3, 2, 44, 1141 },
			["Fingrplay|raden"] = { 1, 3, 12, 824 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 745 },
			["Hueland|raden"] = { 1, 3, -7, 1315 },
			["Nguyen|raden"] = { 0, 4, -40, 1071 },
			["Nurfmedk|raden"] = { 3, 1, 15, 648 },
			["Sheerwill|pagle"] = { 2, 2, 18, 1329 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 337 },
			["Xatyka|pagle"] = { 0, 4, -56, 934 },
			["Creamytotem|galakras"] = { 0, 3, 0, 736 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 1413 },
			["Gooseus|pagle"] = { 3, 0, 30, 579 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 1354 },
			["Jackelinc|pagle"] = { 3, 0, 23, 1413 },
			["Natalia|raden"] = { 2, 1, 23, 955 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 892 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 1057 },
			["Cvs|raden"] = { 0, 2, 0, 1073 },
			["Delvina|raden"] = { 0, 2, -26, 947 },
			["Drogon|immerseus"] = { 0, 2, -11, 1212 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 764 },
			["Stattic|arugal-au"] = { 2, 0, 12, 1068 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 1211 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 1057 },
			["Blankis|raden"] = { 0, 1, -12, 937 },
			["Danyshadow|raden"] = { 0, 1, 0, 1022 },
			["Dominis|lei-shen"] = { 1, 0, 20, 609 },
			["Frasno|nazgrim"] = { 0, 1, -9, 804 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 1397 },
			["Roach|raden"] = { 0, 1, -7, 904 },
		},
	},
}

