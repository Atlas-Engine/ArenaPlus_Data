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
	built = 1797267589,
	builtText = "2026-12-14 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 1, 0, 0, 157 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 0, 46, 337 },
			["Juliuscaesar|pagle"] = { 1, 3, 23, 337 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 157 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 16, -34, 677 },
			["Juliuscaesar|pagle"] = { 11, 16, 229, 337 },
			["Musician|raden"] = { 21, 6, 69, 557 },
			["Stealurgirl|raden"] = { 21, 6, 69, 557 },
			["Lunchmeat|nazgrim"] = { 14, 10, 49, 517 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 467 },
			["Reflex|raden"] = { 9, 12, 80, 656 },
			["Statticw|arugal-au"] = { 12, 9, 0, 471 },
			["Zuragoo|pagle"] = { 11, 7, -1, 550 },
			["Paulmanafort|pagle"] = { 4, 8, -37, 657 },
			["Fefy|pagle"] = { 5, 6, 67, 649 },
			["Guanyîn|raden"] = { 4, 6, -26, 617 },
			["Møønzx|galakras"] = { 8, 2, 104, 697 },
			["Radendznuts|raden"] = { 4, 6, -18, 616 },
			["Hewters|lei-shen"] = { 7, 2, 68, 337 },
			["Statt|arugal-au"] = { 4, 5, -21, 528 },
			["Isåbell|pagle"] = { 1, 6, -16, 697 },
			["Teatable|raden"] = { 6, 1, 7, 607 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 697 },
			["Dat|raden"] = { 5, 1, 90, 599 },
			["Jimcramer|raden"] = { 4, 2, 22, 697 },
			["Mikaylaa|raden"] = { 3, 3, -10, 625 },
			["Mistortea|pagle"] = { 5, 1, 29, 614 },
			["Spongeboby|pagle"] = { 4, 2, 25, 697 },
			["Fingrplay|raden"] = { 1, 3, 12, 644 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 565 },
			["Nurfmedk|raden"] = { 3, 1, 15, 468 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 157 },
			["Creamytotem|galakras"] = { 0, 3, 0, 556 },
			["Gooseus|pagle"] = { 3, 0, 30, 399 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 712 },
			["Xatica|pagle"] = { 3, 0, 33, 714 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 584 },
			["Dominis|lei-shen"] = { 1, 0, 20, 429 },
			["Frasno|nazgrim"] = { 0, 1, -9, 624 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 21, 10, 1, 924 },
			["Dankenbrew|lei-shen"] = { 21, 10, 1, 923 },
			["Juliuscaesar|pagle"] = { 14, 16, 299, 337 },
			["Roaches|raden"] = { 12, 16, -34, 677 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 517 },
			["Musician|raden"] = { 21, 6, 69, 557 },
			["Stealurgirl|raden"] = { 21, 6, 69, 557 },
			["Hewters|lei-shen"] = { 16, 10, 181, 337 },
			["Statticw|arugal-au"] = { 15, 9, 25, 471 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 467 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 657 },
			["Reflex|raden"] = { 9, 12, 80, 656 },
			["Zuragoo|pagle"] = { 11, 7, -1, 550 },
			["Plum|raden"] = { 10, 6, 32, 741 },
			["Chotter|pagle"] = { 1, 14, 14, 777 },
			["Blankisa|raden"] = { 3, 9, -49, 764 },
			["Fefy|pagle"] = { 5, 6, 67, 649 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 892 },
			["Guanyîn|raden"] = { 4, 6, -26, 617 },
			["Møønzx|galakras"] = { 8, 2, 104, 697 },
			["Radendznuts|raden"] = { 4, 6, -18, 616 },
			["Statt|arugal-au"] = { 4, 5, -21, 528 },
			["Eixilddam|pagle"] = { 7, 1, 52, 909 },
			["Isabellee|raden"] = { 4, 4, -18, 804 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 1063 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 995 },
			["Xatica|pagle"] = { 4, 4, -9, 714 },
			["Isåbell|pagle"] = { 1, 6, -16, 697 },
			["Protmain|raden"] = { 3, 4, 0, 913 },
			["Teatable|raden"] = { 6, 1, 7, 607 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 697 },
			["Dat|raden"] = { 5, 1, 90, 599 },
			["Jimcramer|raden"] = { 4, 2, 22, 697 },
			["Mikaylaa|raden"] = { 3, 3, -10, 625 },
			["Mistortea|pagle"] = { 5, 1, 29, 614 },
			["Spongeboby|pagle"] = { 4, 2, 25, 697 },
			["Volcoom|pagle"] = { 5, 1, 55, 877 },
			["Ngmi|pagle"] = { 3, 2, 44, 961 },
			["Fingrplay|raden"] = { 1, 3, 12, 644 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 565 },
			["Hueland|raden"] = { 1, 3, -7, 1135 },
			["Nguyen|raden"] = { 0, 4, -40, 891 },
			["Nurfmedk|raden"] = { 3, 1, 15, 468 },
			["Sheerwill|pagle"] = { 2, 2, 18, 1149 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 157 },
			["Xatyka|pagle"] = { 0, 4, -56, 754 },
			["Creamytotem|galakras"] = { 0, 3, 0, 556 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 1233 },
			["Gooseus|pagle"] = { 3, 0, 30, 399 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 1175 },
			["Jackelinc|pagle"] = { 3, 0, 23, 1233 },
			["Natalia|raden"] = { 2, 1, 23, 775 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 712 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 877 },
			["Cvs|raden"] = { 0, 2, 0, 893 },
			["Delvina|raden"] = { 0, 2, -26, 767 },
			["Drogon|immerseus"] = { 0, 2, -11, 1032 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 584 },
			["Stattic|arugal-au"] = { 2, 0, 12, 888 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 1031 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 877 },
			["Blankis|raden"] = { 0, 1, -12, 757 },
			["Danyshadow|raden"] = { 0, 1, 0, 842 },
			["Dominis|lei-shen"] = { 1, 0, 20, 429 },
			["Frasno|nazgrim"] = { 0, 1, -9, 624 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 1217 },
			["Roach|raden"] = { 0, 1, -7, 724 },
		},
	},
}

