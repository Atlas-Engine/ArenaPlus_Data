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
	built = 1796770788,
	builtText = "2026-12-08 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lepson|nazgrim"] = { 4, 3, -6, 17 },
			["Roaches|raden"] = { 3, 0, 7, 37 },
			["Gooseus|pagle"] = { 1, 1, 0, 49 },
			["Sashastorm|pagle"] = { 0, 2, -4, 60 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lepson|nazgrim"] = { 4, 3, -6, 17 },
			["Roaches|raden"] = { 3, 0, 7, 37 },
			["Gooseus|pagle"] = { 1, 1, 0, 49 },
			["Sashastorm|pagle"] = { 0, 2, -4, 60 },
			["Sheerwill|pagle"] = { 2, 0, 7, 80 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lepson|nazgrim"] = { 4, 3, -6, 17 },
			["Roaches|raden"] = { 3, 0, 7, 37 },
			["Gooseus|pagle"] = { 1, 1, 0, 49 },
			["Sashastorm|pagle"] = { 0, 2, -4, 60 },
			["Sheerwill|pagle"] = { 2, 0, 7, 80 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 7, 1, 25, 698 },
			["Thughero|raden"] = { 7, 1, 14, 645 },
			["Lepson|nazgrim"] = { 4, 3, -6, 17 },
			["Møønzx|galakras"] = { 2, 3, -28, 466 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 550 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 541 },
			["Drlovee|benediction"] = { 0, 3, -11, 384 },
			["Roaches|raden"] = { 3, 0, 7, 37 },
			["Survivorzx|raden"] = { 3, 0, 5, 466 },
			["Gooseus|pagle"] = { 1, 1, 0, 49 },
			["Møonxz|raden"] = { 2, 0, 28, 681 },
			["Sashastorm|pagle"] = { 0, 2, -4, 60 },
			["Sheerwill|pagle"] = { 2, 0, 7, 80 },
			["Euspy|raden"] = { 0, 1, 0, 385 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 698 },
			["Atreyuz|galakras"] = { 16, 15, 5, 1104 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 1089 },
			["Slumpbucks|raden"] = { 10, 16, -46, 1036 },
			["Sheerwill|pagle"] = { 7, 14, -62, 80 },
			["Flayzr|raden"] = { 10, 9, 165, 1143 },
			["Gogo|raden"] = { 5, 14, -54, 1079 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 750 },
			["Reckula|raden"] = { 10, 9, -1, 1143 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 1005 },
			["Putinga|pagle"] = { 9, 9, 35, 1126 },
			["Gelonad|raden"] = { 9, 8, 98, 1159 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 825 },
			["Pablosanchez|raden"] = { 9, 8, 62, 1179 },
			["Guanyîn|raden"] = { 10, 6, -8, 858 },
			["Codiplay|pagle"] = { 8, 6, 10, 991 },
			["Saintarmor|pagle"] = { 8, 6, 47, 825 },
			["Teatable|raden"] = { 14, 0, 22, 1032 },
			["Arator|nazgrim"] = { 3, 10, 58, 1166 },
			["Drogon|immerseus"] = { 7, 6, 22, 1149 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 859 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 1148 },
			["Thughero|raden"] = { 10, 3, 34, 645 },
			["Bdb|pagle"] = { 7, 4, 125, 865 },
			["Garnaby|pagle"] = { 3, 8, 31, 1008 },
			["Honorbuddy|raden"] = { 11, 0, 18, 1134 },
			["Shiski|raden"] = { 7, 3, 137, 863 },
			["Regd|nazgrim"] = { 2, 7, 40, 1185 },
			["Stattic|arugal-au"] = { 8, 1, 41, 909 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 825 },
			["Fingerplay|galakras"] = { 2, 6, 24, 1008 },
			["Whisper|raden"] = { 5, 3, 82, 1185 },
			["Daddypompum|raden"] = { 3, 4, 55, 978 },
			["Lepson|nazgrim"] = { 4, 3, -6, 17 },
			["Møønzx|galakras"] = { 2, 5, -45, 466 },
			["Spongeboby|pagle"] = { 3, 4, -16, 978 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 799 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 795 },
			["Bigf|arugal-au"] = { 5, 0, 70, 749 },
			["Maddlexie|pagle"] = { 2, 3, 7, 1381 },
			["Savvy|immerseus"] = { 3, 2, 26, 1284 },
			["Slumpfoo|raden"] = { 2, 3, -10, 1397 },
			["Clomar|nazgrim"] = { 1, 3, -17, 1164 },
			["Møonxz|raden"] = { 2, 2, 20, 681 },
			["Nilio|raden"] = { 0, 4, -17, 950 },
			["Plumxo|raden"] = { 3, 1, 12, 1065 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 550 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 541 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 926 },
			["Terentino|raden"] = { 3, 1, 49, 1063 },
			["Drlovee|benediction"] = { 0, 3, -11, 384 },
			["Euspy|raden"] = { 2, 1, 41, 385 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 1079 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 1218 },
			["Radendznuts|raden"] = { 2, 1, -7, 1276 },
			["Roaches|raden"] = { 3, 0, 7, 37 },
			["Survivorzx|raden"] = { 3, 0, 5, 466 },
			["Theweave|raden"] = { 3, 0, 20, 1218 },
			["Bdx|raden"] = { 2, 0, 4, 858 },
			["Glinna|raden"] = { 1, 1, 9, 1221 },
			["Gooseus|pagle"] = { 1, 1, 0, 49 },
			["Heydrew|raden"] = { 0, 2, 0, 1365 },
			["Protmain|raden"] = { 0, 2, -30, 1435 },
			["Sashastorm|pagle"] = { 0, 2, -4, 60 },
			["Scarykitty|raden"] = { 2, 0, 6, 1436 },
			["Voiddotty|galakras"] = { 0, 2, -4, 966 },
			["Livingsteak|galakras"] = { 0, 1, -3, 986 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 965 },
		},
	},
}

