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
	built = 1797260390,
	builtText = "2026-12-14 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 1, 0, 0, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skeletonzx|galakras"] = { 1, 0, 0, 37 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hewters|lei-shen"] = { 4, 0, 46, 217 },
			["Juliuscaesar|pagle"] = { 1, 3, 23, 217 },
			["Nurfmedk|raden"] = { 3, 1, 15, 348 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 37 },
			["Statticw|arugal-au"] = { 1, 3, -27, 351 },
			["Chiokeme|arugal-au"] = { 3, 0, 30, 347 },
			["Gooseus|pagle"] = { 3, 0, 30, 279 },
			["Dominis|lei-shen"] = { 1, 0, 20, 309 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 16, -34, 557 },
			["Juliuscaesar|pagle"] = { 11, 16, 229, 217 },
			["Musician|raden"] = { 21, 6, 69, 437 },
			["Stealurgirl|raden"] = { 21, 6, 69, 437 },
			["Lunchmeat|nazgrim"] = { 14, 10, 49, 397 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 347 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 537 },
			["Reflex|raden"] = { 9, 12, 80, 536 },
			["Statticw|arugal-au"] = { 12, 9, 0, 351 },
			["Zuragoo|pagle"] = { 11, 7, -1, 430 },
			["Plum|raden"] = { 10, 4, 55, 621 },
			["Blankisa|raden"] = { 3, 9, -49, 644 },
			["Fefy|pagle"] = { 5, 6, 67, 529 },
			["Guanyîn|raden"] = { 4, 6, -26, 497 },
			["Møønzx|galakras"] = { 8, 2, 104, 577 },
			["Radendznuts|raden"] = { 4, 6, -18, 496 },
			["Hewters|lei-shen"] = { 7, 2, 68, 217 },
			["Statt|arugal-au"] = { 4, 5, -21, 408 },
			["Isabellee|raden"] = { 4, 4, -18, 684 },
			["Xatica|pagle"] = { 4, 4, -9, 594 },
			["Chotter|pagle"] = { 0, 7, 0, 657 },
			["Isåbell|pagle"] = { 1, 6, -16, 577 },
			["Teatable|raden"] = { 6, 1, 7, 487 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 577 },
			["Dat|raden"] = { 5, 1, 90, 479 },
			["Jimcramer|raden"] = { 4, 2, 22, 577 },
			["Mikaylaa|raden"] = { 3, 3, -10, 505 },
			["Mistortea|pagle"] = { 5, 1, 29, 495 },
			["Spongeboby|pagle"] = { 4, 2, 25, 577 },
			["Fingrplay|raden"] = { 1, 3, 12, 524 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 445 },
			["Nurfmedk|raden"] = { 3, 1, 15, 348 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 37 },
			["Xatyka|pagle"] = { 0, 4, -56, 634 },
			["Creamytotem|galakras"] = { 0, 3, 0, 436 },
			["Gooseus|pagle"] = { 3, 0, 30, 279 },
			["Natalia|raden"] = { 2, 1, 23, 655 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 592 },
			["Delvina|raden"] = { 0, 2, -26, 647 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 464 },
			["Blankis|raden"] = { 0, 1, -12, 637 },
			["Dominis|lei-shen"] = { 1, 0, 20, 309 },
			["Frasno|nazgrim"] = { 0, 1, -9, 504 },
			["Roach|raden"] = { 0, 1, -7, 604 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 21, 10, 1, 804 },
			["Dankenbrew|lei-shen"] = { 21, 10, 1, 803 },
			["Juliuscaesar|pagle"] = { 14, 16, 299, 217 },
			["Roaches|raden"] = { 12, 16, -34, 557 },
			["Lunchmeat|nazgrim"] = { 16, 11, 49, 397 },
			["Musician|raden"] = { 21, 6, 69, 437 },
			["Stealurgirl|raden"] = { 21, 6, 69, 437 },
			["Hewters|lei-shen"] = { 16, 10, 181, 217 },
			["Statticw|arugal-au"] = { 15, 9, 25, 351 },
			["Chiokeme|arugal-au"] = { 14, 7, 51, 347 },
			["Paulmanafort|pagle"] = { 9, 12, -38, 537 },
			["Reflex|raden"] = { 9, 12, 80, 536 },
			["Zuragoo|pagle"] = { 11, 7, -1, 430 },
			["Plum|raden"] = { 10, 6, 32, 621 },
			["Chotter|pagle"] = { 1, 14, 14, 657 },
			["Blankisa|raden"] = { 3, 9, -49, 644 },
			["Fefy|pagle"] = { 5, 6, 67, 529 },
			["Ohmsnothing|galakras"] = { 3, 8, -4, 772 },
			["Guanyîn|raden"] = { 4, 6, -26, 497 },
			["Møønzx|galakras"] = { 8, 2, 104, 577 },
			["Radendznuts|raden"] = { 4, 6, -18, 496 },
			["Statt|arugal-au"] = { 4, 5, -21, 408 },
			["Eixilddam|pagle"] = { 7, 1, 52, 789 },
			["Isabellee|raden"] = { 4, 4, -18, 684 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 943 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 875 },
			["Xatica|pagle"] = { 4, 4, -9, 594 },
			["Isåbell|pagle"] = { 1, 6, -16, 577 },
			["Protmain|raden"] = { 3, 4, 0, 793 },
			["Teatable|raden"] = { 6, 1, 7, 487 },
			["Dankenshroom|lei-shen"] = { 3, 3, 8, 577 },
			["Dat|raden"] = { 5, 1, 90, 479 },
			["Jimcramer|raden"] = { 4, 2, 22, 577 },
			["Mikaylaa|raden"] = { 3, 3, -10, 505 },
			["Mistortea|pagle"] = { 5, 1, 29, 495 },
			["Spongeboby|pagle"] = { 4, 2, 25, 577 },
			["Volcoom|pagle"] = { 5, 1, 55, 757 },
			["Ngmi|pagle"] = { 3, 2, 44, 841 },
			["Fingrplay|raden"] = { 1, 3, 12, 524 },
			["Holidayhamii|pagle"] = { 2, 2, 24, 445 },
			["Hueland|raden"] = { 1, 3, -7, 1015 },
			["Nguyen|raden"] = { 0, 4, -40, 771 },
			["Nurfmedk|raden"] = { 3, 1, 15, 348 },
			["Sheerwill|pagle"] = { 2, 2, 18, 1029 },
			["Skeletonzx|galakras"] = { 1, 3, -48, 37 },
			["Xatyka|pagle"] = { 0, 4, -56, 634 },
			["Creamytotem|galakras"] = { 0, 3, 0, 436 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 1113 },
			["Gooseus|pagle"] = { 3, 0, 30, 279 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 1055 },
			["Jackelinc|pagle"] = { 3, 0, 23, 1113 },
			["Natalia|raden"] = { 2, 1, 23, 655 },
			["Rankonewarz|benediction"] = { 1, 2, 7, 592 },
			["Rockmejalala|nazgrim"] = { 3, 0, 29, 757 },
			["Cvs|raden"] = { 0, 2, 0, 773 },
			["Delvina|raden"] = { 0, 2, -26, 647 },
			["Drogon|immerseus"] = { 0, 2, -11, 913 },
			["Oliverqueenn|galakras"] = { 0, 2, -21, 464 },
			["Stattic|arugal-au"] = { 2, 0, 12, 768 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 911 },
			["Ynweaver|nazgrim"] = { 2, 0, 14, 757 },
			["Blankis|raden"] = { 0, 1, -12, 637 },
			["Danyshadow|raden"] = { 0, 1, 0, 722 },
			["Dominis|lei-shen"] = { 1, 0, 20, 309 },
			["Frasno|nazgrim"] = { 0, 1, -9, 504 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 1097 },
			["Roach|raden"] = { 0, 1, -7, 604 },
		},
	},
}

