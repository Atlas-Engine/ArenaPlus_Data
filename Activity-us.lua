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
	built = 1797274788,
	builtText = "2026-12-14 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 1, 0, 0, 277 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 8, 13, 164, 457 },
			["Lunchmeat|nazgrim"] = { 11, 7, 36, 637 },
			["Zuragoo|pagle"] = { 11, 7, -1, 670 },
			["Musician|raden"] = { 7, 4, -2, 677 },
			["Stealurgirl|raden"] = { 7, 4, -2, 677 },
			["Statt|arugal-au"] = { 4, 5, -21, 648 },
			["Hewters|lei-shen"] = { 6, 2, 59, 457 },
			["Dat|raden"] = { 5, 1, 90, 719 },
			["Chiokeme|arugal-au"] = { 3, 1, 15, 587 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 685 },
			["Nurfmedk|raden"] = { 3, 1, 15, 588 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 277 },
			["Statticw|arugal-au"] = { 1, 3, -27, 591 },
			["Creamytotem|galakras"] = { 0, 3, 0, 676 },
			["Gooseus|pagle"] = { 3, 0, 30, 519 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 704 },
			["Dominis|lei-shen"] = { 1, 0, 20, 549 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 21, 10, 1, 1044 },
			["Dankenbrew|lei-shen"] = { 21, 10, 1, 1043 },
			["Juliuscaesar|pagle"] = { 14, 16, 299, 457 },
			["Roaches|raden"] = { 12, 16, -34, 797 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 637 },
			["Musician|raden"] = { 21, 6, 69, 677 },
			["Stealurgirl|raden"] = { 21, 6, 69, 677 },
			["Hewters|lei-shen"] = { 16, 10, 181, 457 },
			["Statticw|arugal-au"] = { 15, 9, 25, 591 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 587 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 777 },
			["Reflex|raden"] = { 9, 12, 80, 776 },
			["Zuragoo|pagle"] = { 11, 7, -1, 670 },
			["Plum|raden"] = { 10, 6, 32, 861 },
			["Chotter|pagle"] = { 1, 14, 14, 897 },
			["Blankisa|raden"] = { 3, 9, -49, 884 },
			["Fefy|pagle"] = { 5, 6, 67, 769 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 1012 },
			["Guanyîn|raden"] = { 4, 6, -26, 737 },
			["Møønzx|galakras"] = { 8, 2, 104, 817 },
			["Radendznuts|raden"] = { 4, 6, -18, 736 },
			["Statt|arugal-au"] = { 4, 5, -21, 648 },
			["Eixilddam|pagle"] = { 7, 1, 52, 1029 },
			["Isabellee|raden"] = { 4, 4, -18, 924 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 1183 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 1115 },
			["Xatica|pagle"] = { 4, 4, -9, 834 },
			["Isåbell|pagle"] = { 1, 6, -16, 817 },
			["Protmain|raden"] = { 3, 4, 0, 1033 },
			["Teatable|raden"] = { 6, 1, 7, 727 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 817 },
			["Dat|raden"] = { 5, 1, 90, 719 },
			["Jimcramer|raden"] = { 4, 2, 22, 817 },
			["Mikaylaa|raden"] = { 3, 3, -10, 745 },
			["Mistortea|pagle"] = { 5, 1, 29, 734 },
			["Spongeboby|pagle"] = { 4, 2, 25, 817 },
			["Volcoom|pagle"] = { 5, 1, 55, 997 },
			["Ngmi|pagle"] = { 3, 2, 44, 1081 },
			["Fingrplay|raden"] = { 1, 3, 12, 764 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 685 },
			["Hueland|raden"] = { 1, 3, -7, 1255 },
			["Nguyen|raden"] = { 0, 4, -40, 1011 },
			["Nurfmedk|raden"] = { 3, 1, 15, 588 },
			["Sheerwill|pagle"] = { 2, 2, 18, 1269 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 277 },
			["Xatyka|pagle"] = { 0, 4, -56, 874 },
			["Creamytotem|galakras"] = { 0, 3, 0, 676 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 1353 },
			["Gooseus|pagle"] = { 3, 0, 30, 519 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 1294 },
			["Jackelinc|pagle"] = { 3, 0, 23, 1353 },
			["Natalia|raden"] = { 2, 1, 23, 895 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 832 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 997 },
			["Cvs|raden"] = { 0, 2, 0, 1013 },
			["Delvina|raden"] = { 0, 2, -26, 887 },
			["Drogon|immerseus"] = { 0, 2, -11, 1152 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 704 },
			["Stattic|arugal-au"] = { 2, 0, 12, 1008 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 1151 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 997 },
			["Blankis|raden"] = { 0, 1, -12, 877 },
			["Danyshadow|raden"] = { 0, 1, 0, 962 },
			["Dominis|lei-shen"] = { 1, 0, 20, 549 },
			["Frasno|nazgrim"] = { 0, 1, -9, 744 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 1337 },
			["Roach|raden"] = { 0, 1, -7, 844 },
		},
	},
}

