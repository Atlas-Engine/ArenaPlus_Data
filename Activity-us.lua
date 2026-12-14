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
	built = 1797271187,
	builtText = "2026-12-14 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 1, 0, 0, 217 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 8, 13, 164, 397 },
			["Lunchmeat|nazgrim"] = { 11, 7, 36, 577 },
			["Zuragoo|pagle"] = { 11, 7, -1, 610 },
			["Musician|raden"] = { 7, 4, -2, 617 },
			["Stealurgirl|raden"] = { 7, 4, -2, 617 },
			["Chiokeme|arugal-au"] = { 8, 2, 44, 527 },
			["Statticw|arugal-au"] = { 6, 4, -2, 531 },
			["Statt|arugal-au"] = { 4, 5, -21, 588 },
			["Fefy|pagle"] = { 3, 5, 46, 709 },
			["Guanyîn|raden"] = { 4, 4, 2, 676 },
			["Hewters|lei-shen"] = { 6, 2, 59, 397 },
			["Radendznuts|raden"] = { 4, 4, 7, 676 },
			["Teatable|raden"] = { 6, 1, 7, 667 },
			["Dat|raden"] = { 5, 1, 90, 659 },
			["Mistortea|pagle"] = { 5, 1, 29, 674 },
			["Paulmanafort|pagle"] = { 4, 2, 19, 717 },
			["Reflex|raden"] = { 4, 2, 36, 716 },
			["Fingrplay|raden"] = { 1, 3, 12, 704 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 625 },
			["Nurfmedk|raden"] = { 3, 1, 15, 528 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 217 },
			["Creamytotem|galakras"] = { 0, 3, 0, 616 },
			["Gooseus|pagle"] = { 3, 0, 30, 459 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 644 },
			["Dominis|lei-shen"] = { 1, 0, 20, 489 },
			["Frasno|nazgrim"] = { 0, 1, -9, 684 },
			["Mikaylaa|raden"] = { 0, 1, -16, 685 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 21, 10, 1, 984 },
			["Dankenbrew|lei-shen"] = { 21, 10, 1, 983 },
			["Juliuscaesar|pagle"] = { 14, 16, 299, 397 },
			["Roaches|raden"] = { 12, 16, -34, 737 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 577 },
			["Musician|raden"] = { 21, 6, 69, 617 },
			["Stealurgirl|raden"] = { 21, 6, 69, 617 },
			["Hewters|lei-shen"] = { 16, 10, 181, 397 },
			["Statticw|arugal-au"] = { 15, 9, 25, 531 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 527 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 717 },
			["Reflex|raden"] = { 9, 12, 80, 716 },
			["Zuragoo|pagle"] = { 11, 7, -1, 610 },
			["Plum|raden"] = { 10, 6, 32, 801 },
			["Chotter|pagle"] = { 1, 14, 14, 837 },
			["Blankisa|raden"] = { 3, 9, -49, 824 },
			["Fefy|pagle"] = { 5, 6, 67, 709 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 952 },
			["Guanyîn|raden"] = { 4, 6, -26, 676 },
			["Møønzx|galakras"] = { 8, 2, 104, 757 },
			["Radendznuts|raden"] = { 4, 6, -18, 676 },
			["Statt|arugal-au"] = { 4, 5, -21, 588 },
			["Eixilddam|pagle"] = { 7, 1, 52, 969 },
			["Isabellee|raden"] = { 4, 4, -18, 864 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 1123 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 1055 },
			["Xatica|pagle"] = { 4, 4, -9, 774 },
			["Isåbell|pagle"] = { 1, 6, -16, 757 },
			["Protmain|raden"] = { 3, 4, 0, 973 },
			["Teatable|raden"] = { 6, 1, 7, 667 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 757 },
			["Dat|raden"] = { 5, 1, 90, 659 },
			["Jimcramer|raden"] = { 4, 2, 22, 757 },
			["Mikaylaa|raden"] = { 3, 3, -10, 685 },
			["Mistortea|pagle"] = { 5, 1, 29, 674 },
			["Spongeboby|pagle"] = { 4, 2, 25, 757 },
			["Volcoom|pagle"] = { 5, 1, 55, 937 },
			["Ngmi|pagle"] = { 3, 2, 44, 1020 },
			["Fingrplay|raden"] = { 1, 3, 12, 704 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 625 },
			["Hueland|raden"] = { 1, 3, -7, 1195 },
			["Nguyen|raden"] = { 0, 4, -40, 951 },
			["Nurfmedk|raden"] = { 3, 1, 15, 528 },
			["Sheerwill|pagle"] = { 2, 2, 18, 1209 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 217 },
			["Xatyka|pagle"] = { 0, 4, -56, 814 },
			["Creamytotem|galakras"] = { 0, 3, 0, 616 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 1293 },
			["Gooseus|pagle"] = { 3, 0, 30, 459 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 1234 },
			["Jackelinc|pagle"] = { 3, 0, 23, 1293 },
			["Natalia|raden"] = { 2, 1, 23, 835 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 772 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 937 },
			["Cvs|raden"] = { 0, 2, 0, 953 },
			["Delvina|raden"] = { 0, 2, -26, 827 },
			["Drogon|immerseus"] = { 0, 2, -11, 1092 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 644 },
			["Stattic|arugal-au"] = { 2, 0, 12, 948 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 1091 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 937 },
			["Blankis|raden"] = { 0, 1, -12, 817 },
			["Danyshadow|raden"] = { 0, 1, 0, 902 },
			["Dominis|lei-shen"] = { 1, 0, 20, 489 },
			["Frasno|nazgrim"] = { 0, 1, -9, 684 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 1277 },
			["Roach|raden"] = { 0, 1, -7, 784 },
		},
	},
}

