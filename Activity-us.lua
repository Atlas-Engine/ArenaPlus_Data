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
	built = 1796767186,
	builtText = "2026-12-08 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Sheerwill|pagle"] = { 2, 0, 7, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sheerwill|pagle"] = { 2, 0, 7, 20 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Drlovee|benediction"] = { 0, 3, -11, 324 },
			["Sheerwill|pagle"] = { 2, 0, 7, 20 },
			["Euspy|raden"] = { 0, 1, 0, 325 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 7, 1, 25, 638 },
			["Thughero|raden"] = { 7, 1, 14, 585 },
			["Møønzx|galakras"] = { 2, 5, -45, 406 },
			["Møonxz|raden"] = { 2, 2, 20, 621 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 490 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 481 },
			["Drlovee|benediction"] = { 0, 3, -11, 324 },
			["Survivorzx|raden"] = { 3, 0, 5, 406 },
			["Bigf|arugal-au"] = { 2, 0, 25, 689 },
			["Sheerwill|pagle"] = { 2, 0, 7, 20 },
			["Euspy|raden"] = { 0, 1, 0, 325 },
			["Mòónfirebeam|raden"] = { 1, 0, 5, 690 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 638 },
			["Atreyuz|galakras"] = { 16, 15, 5, 1044 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 1029 },
			["Slumpbucks|raden"] = { 10, 16, -46, 976 },
			["Sheerwill|pagle"] = { 7, 14, -62, 20 },
			["Flayzr|raden"] = { 10, 9, 165, 1083 },
			["Gogo|raden"] = { 5, 14, -54, 1019 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 690 },
			["Reckula|raden"] = { 10, 9, -1, 1083 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 945 },
			["Putinga|pagle"] = { 9, 9, 35, 1066 },
			["Gelonad|raden"] = { 9, 8, 98, 1099 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 765 },
			["Pablosanchez|raden"] = { 9, 8, 62, 1119 },
			["Guanyîn|raden"] = { 10, 6, -8, 798 },
			["Codiplay|pagle"] = { 8, 6, 10, 931 },
			["Saintarmor|pagle"] = { 8, 6, 47, 765 },
			["Teatable|raden"] = { 14, 0, 22, 972 },
			["Arator|nazgrim"] = { 3, 10, 58, 1106 },
			["Drogon|immerseus"] = { 7, 6, 22, 1089 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 799 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 1088 },
			["Thughero|raden"] = { 10, 3, 34, 585 },
			["Bdb|pagle"] = { 7, 4, 125, 805 },
			["Garnaby|pagle"] = { 3, 8, 31, 948 },
			["Honorbuddy|raden"] = { 11, 0, 18, 1074 },
			["Shiski|raden"] = { 7, 3, 137, 802 },
			["Regd|nazgrim"] = { 2, 7, 40, 1125 },
			["Stattic|arugal-au"] = { 8, 1, 41, 849 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 765 },
			["Fingerplay|galakras"] = { 2, 6, 24, 948 },
			["Whisper|raden"] = { 5, 3, 82, 1125 },
			["Daddypompum|raden"] = { 3, 4, 55, 918 },
			["Møønzx|galakras"] = { 2, 5, -45, 406 },
			["Spongeboby|pagle"] = { 3, 4, -16, 918 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 739 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 735 },
			["Bigf|arugal-au"] = { 5, 0, 70, 689 },
			["Maddlexie|pagle"] = { 2, 3, 7, 1321 },
			["Savvy|immerseus"] = { 3, 2, 26, 1224 },
			["Slumpfoo|raden"] = { 2, 3, -10, 1337 },
			["Clomar|nazgrim"] = { 1, 3, -17, 1104 },
			["Møonxz|raden"] = { 2, 2, 20, 621 },
			["Nilio|raden"] = { 0, 4, -17, 890 },
			["Plumxo|raden"] = { 3, 1, 12, 1005 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 490 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 481 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 866 },
			["Terentino|raden"] = { 3, 1, 49, 1003 },
			["Drlovee|benediction"] = { 0, 3, -11, 324 },
			["Euspy|raden"] = { 2, 1, 41, 325 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 1019 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 1158 },
			["Radendznuts|raden"] = { 2, 1, -7, 1216 },
			["Survivorzx|raden"] = { 3, 0, 5, 406 },
			["Theweave|raden"] = { 3, 0, 20, 1158 },
			["Bdx|raden"] = { 2, 0, 4, 798 },
			["Glinna|raden"] = { 1, 1, 9, 1161 },
			["Heydrew|raden"] = { 0, 2, 0, 1305 },
			["Protmain|raden"] = { 0, 2, -30, 1375 },
			["Scarykitty|raden"] = { 2, 0, 6, 1376 },
			["Voiddotty|galakras"] = { 0, 2, -4, 906 },
			["Livingsteak|galakras"] = { 0, 1, -3, 926 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 905 },
		},
	},
}

