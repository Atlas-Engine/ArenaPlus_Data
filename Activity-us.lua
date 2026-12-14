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
	built = 1797263984,
	builtText = "2026-12-14 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 1, 0, 0, 97 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 0, 46, 277 },
			["Juliuscaesar|pagle"] = { 1, 3, 23, 277 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 97 },
			["Gooseus|pagle"] = { 3, 0, 30, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 16, -34, 617 },
			["Juliuscaesar|pagle"] = { 11, 16, 229, 277 },
			["Musician|raden"] = { 21, 6, 69, 497 },
			["Stealurgirl|raden"] = { 21, 6, 69, 497 },
			["Lunchmeat|nazgrim"] = { 14, 10, 49, 457 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 407 },
			["Reflex|raden"] = { 9, 12, 80, 596 },
			["Statticw|arugal-au"] = { 12, 9, 0, 411 },
			["Zuragoo|pagle"] = { 11, 7, -1, 490 },
			["Plum|raden"] = { 10, 4, 55, 681 },
			["Blankisa|raden"] = { 3, 9, -49, 704 },
			["Paulmanafort|pagle"] = { 4, 8, -37, 596 },
			["Fefy|pagle"] = { 5, 6, 67, 589 },
			["Guanyîn|raden"] = { 4, 6, -26, 556 },
			["Møønzx|galakras"] = { 8, 2, 104, 637 },
			["Radendznuts|raden"] = { 4, 6, -18, 556 },
			["Hewters|lei-shen"] = { 7, 2, 68, 277 },
			["Statt|arugal-au"] = { 4, 5, -21, 468 },
			["Chotter|pagle"] = { 0, 7, 0, 716 },
			["Isåbell|pagle"] = { 1, 6, -16, 637 },
			["Teatable|raden"] = { 6, 1, 7, 547 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 637 },
			["Dat|raden"] = { 5, 1, 90, 539 },
			["Jimcramer|raden"] = { 4, 2, 22, 637 },
			["Mikaylaa|raden"] = { 3, 3, -10, 565 },
			["Mistortea|pagle"] = { 5, 1, 29, 554 },
			["Spongeboby|pagle"] = { 4, 2, 25, 637 },
			["Fingrplay|raden"] = { 1, 3, 12, 584 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 505 },
			["Nurfmedk|raden"] = { 3, 1, 15, 408 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 97 },
			["Xatyka|pagle"] = { 0, 4, -56, 694 },
			["Creamytotem|galakras"] = { 0, 3, 0, 496 },
			["Gooseus|pagle"] = { 3, 0, 30, 339 },
			["Natalia|raden"] = { 2, 1, 23, 715 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 652 },
			["Xatica|pagle"] = { 3, 0, 33, 654 },
			["Delvina|raden"] = { 0, 2, -26, 707 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 524 },
			["Blankis|raden"] = { 0, 1, -12, 697 },
			["Dominis|lei-shen"] = { 1, 0, 20, 369 },
			["Frasno|nazgrim"] = { 0, 1, -9, 564 },
			["Roach|raden"] = { 0, 1, -7, 664 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 21, 10, 1, 864 },
			["Dankenbrew|lei-shen"] = { 21, 10, 1, 863 },
			["Juliuscaesar|pagle"] = { 14, 16, 299, 277 },
			["Roaches|raden"] = { 12, 16, -34, 617 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 457 },
			["Musician|raden"] = { 21, 6, 69, 497 },
			["Stealurgirl|raden"] = { 21, 6, 69, 497 },
			["Hewters|lei-shen"] = { 16, 10, 181, 277 },
			["Statticw|arugal-au"] = { 15, 9, 25, 411 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 407 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 596 },
			["Reflex|raden"] = { 9, 12, 80, 596 },
			["Zuragoo|pagle"] = { 11, 7, -1, 490 },
			["Plum|raden"] = { 10, 6, 32, 681 },
			["Chotter|pagle"] = { 1, 14, 14, 716 },
			["Blankisa|raden"] = { 3, 9, -49, 704 },
			["Fefy|pagle"] = { 5, 6, 67, 589 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 832 },
			["Guanyîn|raden"] = { 4, 6, -26, 556 },
			["Møønzx|galakras"] = { 8, 2, 104, 637 },
			["Radendznuts|raden"] = { 4, 6, -18, 556 },
			["Statt|arugal-au"] = { 4, 5, -21, 468 },
			["Eixilddam|pagle"] = { 7, 1, 52, 849 },
			["Isabellee|raden"] = { 4, 4, -18, 744 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 1003 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 935 },
			["Xatica|pagle"] = { 4, 4, -9, 654 },
			["Isåbell|pagle"] = { 1, 6, -16, 637 },
			["Protmain|raden"] = { 3, 4, 0, 853 },
			["Teatable|raden"] = { 6, 1, 7, 547 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 637 },
			["Dat|raden"] = { 5, 1, 90, 539 },
			["Jimcramer|raden"] = { 4, 2, 22, 637 },
			["Mikaylaa|raden"] = { 3, 3, -10, 565 },
			["Mistortea|pagle"] = { 5, 1, 29, 554 },
			["Spongeboby|pagle"] = { 4, 2, 25, 637 },
			["Volcoom|pagle"] = { 5, 1, 55, 817 },
			["Ngmi|pagle"] = { 3, 2, 44, 900 },
			["Fingrplay|raden"] = { 1, 3, 12, 584 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 505 },
			["Hueland|raden"] = { 1, 3, -7, 1075 },
			["Nguyen|raden"] = { 0, 4, -40, 831 },
			["Nurfmedk|raden"] = { 3, 1, 15, 408 },
			["Sheerwill|pagle"] = { 2, 2, 18, 1089 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 97 },
			["Xatyka|pagle"] = { 0, 4, -56, 694 },
			["Creamytotem|galakras"] = { 0, 3, 0, 496 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 1173 },
			["Gooseus|pagle"] = { 3, 0, 30, 339 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 1114 },
			["Jackelinc|pagle"] = { 3, 0, 23, 1173 },
			["Natalia|raden"] = { 2, 1, 23, 715 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 652 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 817 },
			["Cvs|raden"] = { 0, 2, 0, 833 },
			["Delvina|raden"] = { 0, 2, -26, 707 },
			["Drogon|immerseus"] = { 0, 2, -11, 972 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 524 },
			["Stattic|arugal-au"] = { 2, 0, 12, 828 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 971 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 817 },
			["Blankis|raden"] = { 0, 1, -12, 697 },
			["Danyshadow|raden"] = { 0, 1, 0, 782 },
			["Dominis|lei-shen"] = { 1, 0, 20, 369 },
			["Frasno|nazgrim"] = { 0, 1, -9, 564 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 1157 },
			["Roach|raden"] = { 0, 1, -7, 664 },
		},
	},
}

