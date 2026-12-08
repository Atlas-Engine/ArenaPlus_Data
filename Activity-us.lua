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
	built = 1796752791,
	builtText = "2026-12-08 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Drlovee|benediction"] = { 0, 3, -11, 84 },
			["Møønzx|galakras"] = { 0, 3, -32, 166 },
			["Survivorzx|raden"] = { 3, 0, 5, 166 },
			["Euspy|raden"] = { 0, 1, 0, 85 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 7, 1, 14, 345 },
			["Møønzx|galakras"] = { 2, 3, -28, 166 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 250 },
			["Drlovee|benediction"] = { 0, 3, -11, 84 },
			["Survivorzx|raden"] = { 3, 0, 5, 166 },
			["Euspy|raden"] = { 0, 1, 0, 85 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 241 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 525 },
			["Codiplay|pagle"] = { 8, 6, 10, 691 },
			["Saintarmor|pagle"] = { 8, 6, 47, 525 },
			["Thughero|raden"] = { 10, 3, 34, 345 },
			["Bdb|pagle"] = { 7, 4, 125, 565 },
			["Garnaby|pagle"] = { 3, 8, 31, 708 },
			["Shiski|raden"] = { 7, 3, 137, 563 },
			["Iloveyouxx|raden"] = { 4, 5, 15, 705 },
			["Stattic|arugal-au"] = { 8, 1, 41, 609 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 525 },
			["Fingerplay|galakras"] = { 2, 6, 24, 708 },
			["Guanyîn|raden"] = { 7, 1, 30, 558 },
			["Mòónfirebeam|raden"] = { 7, 1, 45, 450 },
			["Nebuboom|nazgrim"] = { 7, 1, 25, 399 },
			["Raijinkumax|pagle"] = { 7, 1, 46, 559 },
			["Daddypompum|raden"] = { 3, 4, 55, 678 },
			["Møønzx|galakras"] = { 2, 5, -45, 166 },
			["Spongeboby|pagle"] = { 3, 4, -16, 678 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 499 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 495 },
			["Bigf|arugal-au"] = { 5, 0, 70, 449 },
			["Møonxz|raden"] = { 2, 2, 20, 381 },
			["Nilio|raden"] = { 0, 4, -17, 650 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 250 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 241 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 626 },
			["Drlovee|benediction"] = { 0, 3, -11, 84 },
			["Survivorzx|raden"] = { 3, 0, 5, 166 },
			["Bdx|raden"] = { 2, 0, 4, 558 },
			["Voiddotty|galakras"] = { 0, 2, -4, 666 },
			["Euspy|raden"] = { 0, 1, 0, 85 },
			["Livingsteak|galakras"] = { 0, 1, -3, 686 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 665 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 399 },
			["Atreyuz|galakras"] = { 16, 15, 5, 804 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 789 },
			["Slumpbucks|raden"] = { 10, 16, -46, 736 },
			["Thughero|raden"] = { 22, 3, 63, 345 },
			["Flayzr|raden"] = { 10, 9, 165, 843 },
			["Gogo|raden"] = { 5, 14, -54, 779 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 450 },
			["Reckula|raden"] = { 10, 9, -1, 843 },
			["Sheerwill|pagle"] = { 5, 14, -69, 778 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 705 },
			["Putinga|pagle"] = { 9, 9, 35, 826 },
			["Gelonad|raden"] = { 9, 8, 98, 859 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 525 },
			["Pablosanchez|raden"] = { 9, 8, 62, 879 },
			["Guanyîn|raden"] = { 10, 6, -8, 558 },
			["Codiplay|pagle"] = { 8, 6, 10, 691 },
			["Saintarmor|pagle"] = { 8, 6, 47, 525 },
			["Teatable|raden"] = { 14, 0, 22, 732 },
			["Arator|nazgrim"] = { 3, 10, 58, 866 },
			["Drogon|immerseus"] = { 7, 6, 22, 849 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 559 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 848 },
			["Bdb|pagle"] = { 7, 4, 125, 565 },
			["Garnaby|pagle"] = { 3, 8, 31, 708 },
			["Honorbuddy|raden"] = { 11, 0, 18, 834 },
			["Møonxz|raden"] = { 3, 7, 13, 381 },
			["Shiski|raden"] = { 7, 3, 137, 563 },
			["Regd|nazgrim"] = { 2, 7, 40, 885 },
			["Stattic|arugal-au"] = { 8, 1, 41, 609 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 525 },
			["Fingerplay|galakras"] = { 2, 6, 24, 708 },
			["Whisper|raden"] = { 5, 3, 82, 885 },
			["Daddypompum|raden"] = { 3, 4, 55, 678 },
			["Møønzx|galakras"] = { 2, 5, -45, 166 },
			["Spongeboby|pagle"] = { 3, 4, -16, 678 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 499 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 495 },
			["Survivorzx|raden"] = { 6, 0, 15, 166 },
			["Bigf|arugal-au"] = { 5, 0, 70, 449 },
			["Maddlexie|pagle"] = { 2, 3, 7, 1081 },
			["Sashastorm|pagle"] = { 2, 3, 13, 1374 },
			["Savvy|immerseus"] = { 3, 2, 26, 984 },
			["Slumpfoo|raden"] = { 2, 3, -10, 1097 },
			["Clomar|nazgrim"] = { 1, 3, -17, 864 },
			["Nilio|raden"] = { 0, 4, -17, 650 },
			["Plumxo|raden"] = { 3, 1, 12, 765 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 250 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 241 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 626 },
			["Terentino|raden"] = { 3, 1, 49, 763 },
			["Drlovee|benediction"] = { 0, 3, -11, 84 },
			["Euspy|raden"] = { 2, 1, 41, 85 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 779 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 918 },
			["Radendznuts|raden"] = { 2, 1, -7, 976 },
			["Theweave|raden"] = { 3, 0, 20, 918 },
			["Bdx|raden"] = { 2, 0, 4, 558 },
			["Glinna|raden"] = { 1, 1, 9, 921 },
			["Heydrew|raden"] = { 0, 2, 0, 1065 },
			["Jung|immerseus"] = { 1, 1, 13, 1364 },
			["Protmain|raden"] = { 0, 2, -30, 1135 },
			["Scarykitty|raden"] = { 2, 0, 6, 1136 },
			["Voiddotty|galakras"] = { 0, 2, -4, 666 },
			["Livingsteak|galakras"] = { 0, 1, -3, 686 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 665 },
		},
	},
}

