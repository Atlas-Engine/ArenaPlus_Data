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
	built = 1796759991,
	builtText = "2026-12-08 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 2, 3, -28, 286 },
			["Drlovee|benediction"] = { 0, 3, -11, 204 },
			["Survivorzx|raden"] = { 3, 0, 5, 286 },
			["Euspy|raden"] = { 0, 1, 0, 205 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 645 },
			["Saintarmor|pagle"] = { 8, 6, 47, 645 },
			["Thughero|raden"] = { 10, 3, 34, 465 },
			["Guanyîn|raden"] = { 7, 1, 30, 678 },
			["Nebuboom|nazgrim"] = { 7, 1, 25, 519 },
			["Raijinkumax|pagle"] = { 7, 1, 46, 679 },
			["Møønzx|galakras"] = { 2, 5, -45, 286 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 619 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 615 },
			["Bigf|arugal-au"] = { 5, 0, 70, 569 },
			["Mòónfirebeam|raden"] = { 5, 0, 44, 570 },
			["Møonxz|raden"] = { 2, 2, 20, 501 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 370 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 361 },
			["Ynweaver|nazgrim"] = { 4, 0, 40, 645 },
			["Drlovee|benediction"] = { 0, 3, -11, 204 },
			["Survivorzx|raden"] = { 3, 0, 5, 286 },
			["Bdb|pagle"] = { 1, 1, 18, 685 },
			["Bdx|raden"] = { 2, 0, 4, 678 },
			["Shiski|raden"] = { 1, 1, 20, 683 },
			["Euspy|raden"] = { 0, 1, 0, 205 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 519 },
			["Atreyuz|galakras"] = { 16, 15, 5, 924 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 909 },
			["Slumpbucks|raden"] = { 10, 16, -46, 856 },
			["Flayzr|raden"] = { 10, 9, 165, 963 },
			["Gogo|raden"] = { 5, 14, -54, 899 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 570 },
			["Reckula|raden"] = { 10, 9, -1, 963 },
			["Sheerwill|pagle"] = { 5, 14, -69, 898 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 825 },
			["Putinga|pagle"] = { 9, 9, 35, 946 },
			["Gelonad|raden"] = { 9, 8, 98, 979 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 645 },
			["Pablosanchez|raden"] = { 9, 8, 62, 999 },
			["Thughero|raden"] = { 14, 3, 50, 465 },
			["Guanyîn|raden"] = { 10, 6, -8, 678 },
			["Codiplay|pagle"] = { 8, 6, 10, 811 },
			["Saintarmor|pagle"] = { 8, 6, 47, 645 },
			["Teatable|raden"] = { 14, 0, 22, 852 },
			["Arator|nazgrim"] = { 3, 10, 58, 986 },
			["Drogon|immerseus"] = { 7, 6, 22, 969 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 679 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 968 },
			["Bdb|pagle"] = { 7, 4, 125, 685 },
			["Garnaby|pagle"] = { 3, 8, 31, 828 },
			["Honorbuddy|raden"] = { 11, 0, 18, 954 },
			["Shiski|raden"] = { 7, 3, 137, 683 },
			["Regd|nazgrim"] = { 2, 7, 40, 1005 },
			["Stattic|arugal-au"] = { 8, 1, 41, 729 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 645 },
			["Fingerplay|galakras"] = { 2, 6, 24, 828 },
			["Whisper|raden"] = { 5, 3, 82, 1005 },
			["Daddypompum|raden"] = { 3, 4, 55, 798 },
			["Møønzx|galakras"] = { 2, 5, -45, 286 },
			["Spongeboby|pagle"] = { 3, 4, -16, 798 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 619 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 615 },
			["Bigf|arugal-au"] = { 5, 0, 70, 569 },
			["Maddlexie|pagle"] = { 2, 3, 7, 1201 },
			["Savvy|immerseus"] = { 3, 2, 26, 1104 },
			["Slumpfoo|raden"] = { 2, 3, -10, 1217 },
			["Clomar|nazgrim"] = { 1, 3, -17, 984 },
			["Møonxz|raden"] = { 2, 2, 20, 501 },
			["Nilio|raden"] = { 0, 4, -17, 770 },
			["Plumxo|raden"] = { 3, 1, 12, 885 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 370 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 361 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 746 },
			["Terentino|raden"] = { 3, 1, 49, 883 },
			["Drlovee|benediction"] = { 0, 3, -11, 204 },
			["Euspy|raden"] = { 2, 1, 41, 205 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 899 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 1038 },
			["Radendznuts|raden"] = { 2, 1, -7, 1096 },
			["Survivorzx|raden"] = { 3, 0, 5, 286 },
			["Theweave|raden"] = { 3, 0, 20, 1038 },
			["Bdx|raden"] = { 2, 0, 4, 678 },
			["Glinna|raden"] = { 1, 1, 9, 1041 },
			["Heydrew|raden"] = { 0, 2, 0, 1185 },
			["Protmain|raden"] = { 0, 2, -30, 1255 },
			["Scarykitty|raden"] = { 2, 0, 6, 1256 },
			["Voiddotty|galakras"] = { 0, 2, -4, 786 },
			["Livingsteak|galakras"] = { 0, 1, -3, 806 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 785 },
		},
	},
}

