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
	built = 1796763591,
	builtText = "2026-12-08 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Drlovee|benediction"] = { 0, 3, -11, 264 },
			["Møønzx|galakras"] = { 0, 3, -32, 346 },
			["Survivorzx|raden"] = { 3, 0, 5, 346 },
			["Euspy|raden"] = { 0, 1, 0, 265 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 705 },
			["Saintarmor|pagle"] = { 8, 6, 47, 705 },
			["Thughero|raden"] = { 10, 3, 34, 525 },
			["Nebuboom|nazgrim"] = { 7, 1, 25, 579 },
			["Møønzx|galakras"] = { 2, 5, -45, 346 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 679 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 675 },
			["Bigf|arugal-au"] = { 5, 0, 70, 629 },
			["Mòónfirebeam|raden"] = { 5, 0, 44, 630 },
			["Møonxz|raden"] = { 2, 2, 20, 561 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 430 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 421 },
			["Ynweaver|nazgrim"] = { 4, 0, 40, 705 },
			["Drlovee|benediction"] = { 0, 3, -11, 264 },
			["Survivorzx|raden"] = { 3, 0, 5, 346 },
			["Euspy|raden"] = { 0, 1, 0, 265 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 579 },
			["Atreyuz|galakras"] = { 16, 15, 5, 984 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 969 },
			["Slumpbucks|raden"] = { 10, 16, -46, 916 },
			["Flayzr|raden"] = { 10, 9, 165, 1023 },
			["Gogo|raden"] = { 5, 14, -54, 959 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 630 },
			["Reckula|raden"] = { 10, 9, -1, 1023 },
			["Sheerwill|pagle"] = { 5, 14, -69, 958 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 885 },
			["Putinga|pagle"] = { 9, 9, 35, 1006 },
			["Gelonad|raden"] = { 9, 8, 98, 1039 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 705 },
			["Pablosanchez|raden"] = { 9, 8, 62, 1059 },
			["Thughero|raden"] = { 14, 3, 50, 525 },
			["Guanyîn|raden"] = { 10, 6, -8, 738 },
			["Codiplay|pagle"] = { 8, 6, 10, 871 },
			["Saintarmor|pagle"] = { 8, 6, 47, 705 },
			["Teatable|raden"] = { 14, 0, 22, 912 },
			["Arator|nazgrim"] = { 3, 10, 58, 1046 },
			["Drogon|immerseus"] = { 7, 6, 22, 1029 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 739 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 1028 },
			["Bdb|pagle"] = { 7, 4, 125, 745 },
			["Garnaby|pagle"] = { 3, 8, 31, 888 },
			["Honorbuddy|raden"] = { 11, 0, 18, 1014 },
			["Shiski|raden"] = { 7, 3, 137, 743 },
			["Regd|nazgrim"] = { 2, 7, 40, 1065 },
			["Stattic|arugal-au"] = { 8, 1, 41, 789 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 705 },
			["Fingerplay|galakras"] = { 2, 6, 24, 888 },
			["Whisper|raden"] = { 5, 3, 82, 1065 },
			["Daddypompum|raden"] = { 3, 4, 55, 858 },
			["Møønzx|galakras"] = { 2, 5, -45, 346 },
			["Spongeboby|pagle"] = { 3, 4, -16, 858 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 679 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 675 },
			["Bigf|arugal-au"] = { 5, 0, 70, 629 },
			["Maddlexie|pagle"] = { 2, 3, 7, 1261 },
			["Savvy|immerseus"] = { 3, 2, 26, 1164 },
			["Slumpfoo|raden"] = { 2, 3, -10, 1277 },
			["Clomar|nazgrim"] = { 1, 3, -17, 1044 },
			["Møonxz|raden"] = { 2, 2, 20, 561 },
			["Nilio|raden"] = { 0, 4, -17, 830 },
			["Plumxo|raden"] = { 3, 1, 12, 945 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 430 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 421 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 806 },
			["Terentino|raden"] = { 3, 1, 49, 943 },
			["Drlovee|benediction"] = { 0, 3, -11, 264 },
			["Euspy|raden"] = { 2, 1, 41, 265 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 959 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 1098 },
			["Radendznuts|raden"] = { 2, 1, -7, 1156 },
			["Survivorzx|raden"] = { 3, 0, 5, 346 },
			["Theweave|raden"] = { 3, 0, 20, 1098 },
			["Bdx|raden"] = { 2, 0, 4, 738 },
			["Glinna|raden"] = { 1, 1, 9, 1101 },
			["Heydrew|raden"] = { 0, 2, 0, 1245 },
			["Protmain|raden"] = { 0, 2, -30, 1315 },
			["Scarykitty|raden"] = { 2, 0, 6, 1316 },
			["Voiddotty|galakras"] = { 0, 2, -4, 846 },
			["Livingsteak|galakras"] = { 0, 1, -3, 866 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 845 },
		},
	},
}

