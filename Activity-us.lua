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
	built = 1796749189,
	builtText = "2026-12-08 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Drlovee|benediction"] = { 0, 3, -11, 24 },
			["Euspy|raden"] = { 0, 1, 0, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 2, 3, -28, 106 },
			["Drlovee|benediction"] = { 0, 3, -11, 24 },
			["Survivorzx|raden"] = { 3, 0, 5, 106 },
			["Euspy|raden"] = { 0, 1, 0, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 7, 1, 25, 339 },
			["Thughero|raden"] = { 7, 1, 14, 285 },
			["Møønzx|galakras"] = { 2, 3, -28, 106 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 190 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 181 },
			["Drlovee|benediction"] = { 0, 3, -11, 24 },
			["Survivorzx|raden"] = { 3, 0, 5, 106 },
			["Møonxz|raden"] = { 2, 0, 28, 321 },
			["Euspy|raden"] = { 0, 1, 0, 25 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 16, 16, 45, 339 },
			["Slumpbucks|raden"] = { 9, 15, -44, 676 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 390 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 465 },
			["Codiplay|pagle"] = { 8, 6, 10, 631 },
			["Saintarmor|pagle"] = { 8, 6, 47, 465 },
			["Thughero|raden"] = { 10, 3, 34, 285 },
			["Gogo|raden"] = { 3, 9, -37, 719 },
			["Sheerwill|pagle"] = { 3, 9, -46, 718 },
			["Bdb|pagle"] = { 7, 4, 125, 505 },
			["Garnaby|pagle"] = { 3, 8, 31, 648 },
			["Shiski|raden"] = { 7, 3, 137, 503 },
			["Iloveyouxx|raden"] = { 4, 5, 15, 645 },
			["Stattic|arugal-au"] = { 8, 1, 41, 549 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 465 },
			["Fingerplay|galakras"] = { 2, 6, 24, 648 },
			["Guanyîn|raden"] = { 7, 1, 30, 498 },
			["Raijinkumax|pagle"] = { 7, 1, 46, 499 },
			["Daddypompum|raden"] = { 3, 4, 55, 618 },
			["Møønzx|galakras"] = { 2, 5, -45, 106 },
			["Spongeboby|pagle"] = { 3, 4, -16, 618 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 439 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 435 },
			["Bigf|arugal-au"] = { 5, 0, 70, 389 },
			["Møonxz|raden"] = { 2, 2, 20, 321 },
			["Nilio|raden"] = { 0, 4, -17, 590 },
			["Plumxo|raden"] = { 3, 1, 12, 705 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 190 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 181 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 566 },
			["Terentino|raden"] = { 3, 1, 49, 703 },
			["Drlovee|benediction"] = { 0, 3, -11, 24 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 719 },
			["Survivorzx|raden"] = { 3, 0, 5, 106 },
			["Teatable|raden"] = { 3, 0, 7, 672 },
			["Bdx|raden"] = { 2, 0, 4, 498 },
			["Voiddotty|galakras"] = { 0, 2, -4, 606 },
			["Euspy|raden"] = { 0, 1, 0, 25 },
			["Livingsteak|galakras"] = { 0, 1, -3, 626 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 605 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 339 },
			["Atreyuz|galakras"] = { 16, 15, 5, 744 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 729 },
			["Slumpbucks|raden"] = { 10, 16, -46, 676 },
			["Thughero|raden"] = { 22, 3, 63, 285 },
			["Flayzr|raden"] = { 10, 9, 165, 783 },
			["Gogo|raden"] = { 5, 14, -54, 719 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 390 },
			["Reckula|raden"] = { 10, 9, -1, 783 },
			["Sheerwill|pagle"] = { 5, 14, -69, 718 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 645 },
			["Putinga|pagle"] = { 9, 9, 35, 766 },
			["Gelonad|raden"] = { 9, 8, 98, 799 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 465 },
			["Pablosanchez|raden"] = { 9, 8, 62, 819 },
			["Guanyîn|raden"] = { 10, 6, -8, 498 },
			["Codiplay|pagle"] = { 8, 6, 10, 631 },
			["Saintarmor|pagle"] = { 8, 6, 47, 465 },
			["Teatable|raden"] = { 14, 0, 22, 672 },
			["Arator|nazgrim"] = { 3, 10, 58, 806 },
			["Drogon|immerseus"] = { 7, 6, 22, 789 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 499 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 788 },
			["Bdb|pagle"] = { 7, 4, 125, 505 },
			["Garnaby|pagle"] = { 3, 8, 31, 648 },
			["Honorbuddy|raden"] = { 11, 0, 18, 774 },
			["Møonxz|raden"] = { 3, 7, 13, 321 },
			["Shiski|raden"] = { 7, 3, 137, 503 },
			["Regd|nazgrim"] = { 2, 7, 40, 825 },
			["Stattic|arugal-au"] = { 8, 1, 41, 549 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 465 },
			["Fingerplay|galakras"] = { 2, 6, 24, 648 },
			["Whisper|raden"] = { 5, 3, 82, 825 },
			["Daddypompum|raden"] = { 3, 4, 55, 618 },
			["Møønzx|galakras"] = { 2, 5, -45, 106 },
			["Spongeboby|pagle"] = { 3, 4, -16, 618 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 439 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 435 },
			["Survivorzx|raden"] = { 6, 0, 15, 106 },
			["Bigf|arugal-au"] = { 5, 0, 70, 389 },
			["Maddlexie|pagle"] = { 2, 3, 7, 1021 },
			["Sashastorm|pagle"] = { 2, 3, 13, 1314 },
			["Savvy|immerseus"] = { 3, 2, 26, 924 },
			["Slumpfoo|raden"] = { 2, 3, -10, 1037 },
			["Clomar|nazgrim"] = { 1, 3, -17, 804 },
			["Nilio|raden"] = { 0, 4, -17, 590 },
			["Plumxo|raden"] = { 3, 1, 12, 705 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 190 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 181 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 566 },
			["Terentino|raden"] = { 3, 1, 49, 703 },
			["Drlovee|benediction"] = { 0, 3, -11, 24 },
			["Euspy|raden"] = { 2, 1, 41, 25 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 719 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 858 },
			["Radendznuts|raden"] = { 2, 1, -7, 916 },
			["Theweave|raden"] = { 3, 0, 20, 858 },
			["Bdx|raden"] = { 2, 0, 4, 498 },
			["Glinna|raden"] = { 1, 1, 9, 861 },
			["Heydrew|raden"] = { 0, 2, 0, 1005 },
			["Jung|immerseus"] = { 1, 1, 13, 1303 },
			["Protmain|raden"] = { 0, 2, -30, 1075 },
			["Scarykitty|raden"] = { 2, 0, 6, 1076 },
			["Voiddotty|galakras"] = { 0, 2, -4, 606 },
			["Livingsteak|galakras"] = { 0, 1, -3, 626 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 605 },
		},
	},
}

