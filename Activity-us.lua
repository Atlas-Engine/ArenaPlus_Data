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
	built = 1796745589,
	builtText = "2026-12-08 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 0, 3, -32, 46 },
			["Survivorzx|raden"] = { 3, 0, 5, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 2, 3, -28, 46 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 130 },
			["Survivorzx|raden"] = { 3, 0, 5, 46 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 121 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 7, 1, 25, 279 },
			["Thughero|raden"] = { 7, 1, 14, 225 },
			["Møønzx|galakras"] = { 2, 5, -45, 46 },
			["Møonxz|raden"] = { 2, 2, 20, 261 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 130 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 121 },
			["Survivorzx|raden"] = { 3, 0, 5, 46 },
			["Bigf|arugal-au"] = { 2, 0, 25, 329 },
			["Mòónfirebeam|raden"] = { 1, 0, 5, 330 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 16, 16, 45, 279 },
			["Slumpbucks|raden"] = { 9, 15, -44, 616 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 330 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 405 },
			["Atreyuz|galakras"] = { 9, 5, 51, 684 },
			["Codiplay|pagle"] = { 8, 6, 10, 571 },
			["Dankenbrew|lei-shen"] = { 9, 5, 51, 669 },
			["Saintarmor|pagle"] = { 8, 6, 47, 405 },
			["Thughero|raden"] = { 10, 3, 34, 225 },
			["Gogo|raden"] = { 3, 9, -37, 659 },
			["Sheerwill|pagle"] = { 3, 9, -46, 658 },
			["Bdb|pagle"] = { 7, 4, 125, 445 },
			["Garnaby|pagle"] = { 3, 8, 31, 588 },
			["Shiski|raden"] = { 7, 3, 137, 443 },
			["Iloveyouxx|raden"] = { 4, 5, 15, 585 },
			["Putinga|pagle"] = { 4, 5, 8, 706 },
			["Stattic|arugal-au"] = { 8, 1, 41, 489 },
			["Teatable|raden"] = { 9, 0, 15, 612 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 405 },
			["Fingerplay|galakras"] = { 2, 6, 24, 588 },
			["Guanyîn|raden"] = { 7, 1, 30, 438 },
			["Raijinkumax|pagle"] = { 7, 1, 46, 439 },
			["Daddypompum|raden"] = { 3, 4, 55, 558 },
			["Møønzx|galakras"] = { 2, 5, -45, 46 },
			["Spongeboby|pagle"] = { 3, 4, -16, 558 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 379 },
			["Honorbuddy|raden"] = { 6, 0, 10, 714 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 375 },
			["Bigf|arugal-au"] = { 5, 0, 70, 329 },
			["Møonxz|raden"] = { 2, 2, 20, 261 },
			["Nilio|raden"] = { 0, 4, -17, 530 },
			["Plumxo|raden"] = { 3, 1, 12, 645 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 130 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 121 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 506 },
			["Terentino|raden"] = { 3, 1, 49, 643 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 659 },
			["Survivorzx|raden"] = { 3, 0, 5, 46 },
			["Bdx|raden"] = { 2, 0, 4, 438 },
			["Voiddotty|galakras"] = { 0, 2, -4, 546 },
			["Livingsteak|galakras"] = { 0, 1, -3, 566 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 545 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 279 },
			["Atreyuz|galakras"] = { 16, 15, 5, 684 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 669 },
			["Slumpbucks|raden"] = { 10, 16, -46, 616 },
			["Thughero|raden"] = { 22, 3, 63, 225 },
			["Flayzr|raden"] = { 10, 9, 165, 723 },
			["Gogo|raden"] = { 5, 14, -54, 659 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 330 },
			["Reckula|raden"] = { 10, 9, -1, 723 },
			["Sheerwill|pagle"] = { 5, 14, -69, 658 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 585 },
			["Putinga|pagle"] = { 9, 9, 35, 706 },
			["Gelonad|raden"] = { 9, 8, 98, 739 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 405 },
			["Pablosanchez|raden"] = { 9, 8, 62, 759 },
			["Guanyîn|raden"] = { 10, 6, -8, 438 },
			["Codiplay|pagle"] = { 8, 6, 10, 571 },
			["Saintarmor|pagle"] = { 8, 6, 47, 405 },
			["Teatable|raden"] = { 14, 0, 22, 612 },
			["Arator|nazgrim"] = { 3, 10, 58, 746 },
			["Drogon|immerseus"] = { 7, 6, 22, 729 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 439 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 728 },
			["Bdb|pagle"] = { 7, 4, 125, 445 },
			["Garnaby|pagle"] = { 3, 8, 31, 588 },
			["Honorbuddy|raden"] = { 11, 0, 18, 714 },
			["Møonxz|raden"] = { 3, 7, 13, 261 },
			["Shiski|raden"] = { 7, 3, 137, 443 },
			["Regd|nazgrim"] = { 2, 7, 40, 765 },
			["Stattic|arugal-au"] = { 8, 1, 41, 489 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 405 },
			["Fingerplay|galakras"] = { 2, 6, 24, 588 },
			["Whisper|raden"] = { 5, 3, 82, 765 },
			["Daddypompum|raden"] = { 3, 4, 55, 558 },
			["Møønzx|galakras"] = { 2, 5, -45, 46 },
			["Spongeboby|pagle"] = { 3, 4, -16, 558 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 379 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 375 },
			["Survivorzx|raden"] = { 6, 0, 15, 46 },
			["Bigf|arugal-au"] = { 5, 0, 70, 329 },
			["Maddlexie|pagle"] = { 2, 3, 7, 961 },
			["Sashastorm|pagle"] = { 2, 3, 13, 1254 },
			["Savvy|immerseus"] = { 3, 2, 26, 864 },
			["Slumpfoo|raden"] = { 2, 3, -10, 977 },
			["Clomar|nazgrim"] = { 1, 3, -17, 744 },
			["Nilio|raden"] = { 0, 4, -17, 530 },
			["Plumxo|raden"] = { 3, 1, 12, 645 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 130 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 121 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 506 },
			["Terentino|raden"] = { 3, 1, 49, 643 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 659 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 798 },
			["Radendznuts|raden"] = { 2, 1, -7, 856 },
			["Theweave|raden"] = { 3, 0, 20, 798 },
			["Bdx|raden"] = { 2, 0, 4, 438 },
			["Euspy|raden"] = { 2, 0, 41, 1018 },
			["Glinna|raden"] = { 1, 1, 9, 801 },
			["Heydrew|raden"] = { 0, 2, 0, 945 },
			["Jung|immerseus"] = { 1, 1, 13, 1243 },
			["Protmain|raden"] = { 0, 2, -30, 1015 },
			["Scarykitty|raden"] = { 2, 0, 6, 1016 },
			["Voiddotty|galakras"] = { 0, 2, -4, 546 },
			["Livingsteak|galakras"] = { 0, 1, -3, 566 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 545 },
		},
	},
}

