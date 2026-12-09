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
	built = 1796774390,
	builtText = "2026-12-08 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 5, 3, -6, 48 },
			["Jung|immerseus"] = { 2, 3, 27, 46 },
			["Volcoom|pagle"] = { 2, 1, 8, 46 },
			["Arator|nazgrim"] = { 2, 0, 37, 53 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 5, 3, -6, 48 },
			["Lepson|nazgrim"] = { 4, 3, -6, 77 },
			["Jung|immerseus"] = { 2, 3, 27, 46 },
			["Roaches|raden"] = { 3, 0, 7, 97 },
			["Volcoom|pagle"] = { 2, 1, 8, 46 },
			["Arator|nazgrim"] = { 2, 0, 37, 53 },
			["Gooseus|pagle"] = { 1, 1, 0, 109 },
			["Sashastorm|pagle"] = { 0, 2, -4, 120 },
			["Sheerwill|pagle"] = { 2, 0, 7, 140 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 5, 3, -6, 48 },
			["Lepson|nazgrim"] = { 4, 3, -6, 77 },
			["Jung|immerseus"] = { 2, 3, 27, 46 },
			["Roaches|raden"] = { 3, 0, 7, 97 },
			["Volcoom|pagle"] = { 2, 1, 8, 46 },
			["Arator|nazgrim"] = { 2, 0, 37, 53 },
			["Gooseus|pagle"] = { 1, 1, 0, 109 },
			["Sashastorm|pagle"] = { 0, 2, -4, 120 },
			["Sheerwill|pagle"] = { 2, 0, 7, 140 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 7, 6, -34, 48 },
			["Thughero|raden"] = { 7, 1, 14, 705 },
			["Lepson|nazgrim"] = { 4, 3, -6, 77 },
			["Jung|immerseus"] = { 2, 3, 27, 46 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 610 },
			["Drlovee|benediction"] = { 0, 3, -11, 444 },
			["Roaches|raden"] = { 3, 0, 7, 97 },
			["Survivorzx|raden"] = { 3, 0, 5, 526 },
			["Volcoom|pagle"] = { 2, 1, 8, 46 },
			["Arator|nazgrim"] = { 2, 0, 37, 53 },
			["Gooseus|pagle"] = { 1, 1, 0, 109 },
			["Sashastorm|pagle"] = { 0, 2, -4, 120 },
			["Sheerwill|pagle"] = { 2, 0, 7, 140 },
			["Euspy|raden"] = { 0, 1, 0, 445 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 601 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 17, 17, 52, 759 },
			["Atreyuz|galakras"] = { 16, 15, 5, 1164 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 1149 },
			["Slumpbucks|raden"] = { 10, 16, -46, 1096 },
			["Sheerwill|pagle"] = { 7, 14, -62, 140 },
			["Flayzr|raden"] = { 10, 9, 165, 1203 },
			["Gogo|raden"] = { 5, 14, -54, 1139 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 810 },
			["Reckula|raden"] = { 10, 9, -1, 1203 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 1065 },
			["Putinga|pagle"] = { 9, 9, 35, 1186 },
			["Gelonad|raden"] = { 9, 8, 98, 1219 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 885 },
			["Pablosanchez|raden"] = { 9, 8, 62, 1239 },
			["Guanyîn|raden"] = { 10, 6, -8, 918 },
			["Arator|nazgrim"] = { 5, 10, 95, 53 },
			["Møønzx|galakras"] = { 7, 8, -51, 48 },
			["Codiplay|pagle"] = { 8, 6, 10, 1051 },
			["Saintarmor|pagle"] = { 8, 6, 47, 885 },
			["Teatable|raden"] = { 14, 0, 22, 1092 },
			["Drogon|immerseus"] = { 7, 6, 22, 1209 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 919 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 1208 },
			["Thughero|raden"] = { 10, 3, 34, 705 },
			["Bdb|pagle"] = { 7, 4, 125, 925 },
			["Garnaby|pagle"] = { 3, 8, 31, 1068 },
			["Honorbuddy|raden"] = { 11, 0, 18, 1194 },
			["Shiski|raden"] = { 7, 3, 137, 923 },
			["Regd|nazgrim"] = { 2, 7, 40, 1245 },
			["Stattic|arugal-au"] = { 8, 1, 41, 969 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 885 },
			["Fingerplay|galakras"] = { 2, 6, 24, 1068 },
			["Whisper|raden"] = { 5, 3, 82, 1245 },
			["Daddypompum|raden"] = { 3, 4, 55, 1038 },
			["Lepson|nazgrim"] = { 4, 3, -6, 77 },
			["Spongeboby|pagle"] = { 3, 4, -16, 1038 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 859 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 855 },
			["Bigf|arugal-au"] = { 5, 0, 70, 809 },
			["Jung|immerseus"] = { 2, 3, 27, 46 },
			["Savvy|immerseus"] = { 3, 2, 26, 1344 },
			["Clomar|nazgrim"] = { 1, 3, -17, 1224 },
			["Møonxz|raden"] = { 2, 2, 20, 741 },
			["Nilio|raden"] = { 0, 4, -17, 1010 },
			["Plumxo|raden"] = { 3, 1, 12, 1125 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 610 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 601 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 986 },
			["Terentino|raden"] = { 3, 1, 49, 1123 },
			["Drlovee|benediction"] = { 0, 3, -11, 444 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 1139 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 1278 },
			["Radendznuts|raden"] = { 2, 1, -7, 1336 },
			["Roaches|raden"] = { 3, 0, 7, 97 },
			["Survivorzx|raden"] = { 3, 0, 5, 526 },
			["Theweave|raden"] = { 3, 0, 20, 1278 },
			["Volcoom|pagle"] = { 2, 1, 8, 46 },
			["Bdx|raden"] = { 2, 0, 4, 918 },
			["Glinna|raden"] = { 1, 1, 9, 1281 },
			["Gooseus|pagle"] = { 1, 1, 0, 109 },
			["Heydrew|raden"] = { 0, 2, 0, 1425 },
			["Sashastorm|pagle"] = { 0, 2, -4, 120 },
			["Voiddotty|galakras"] = { 0, 2, -4, 1026 },
			["Euspy|raden"] = { 0, 1, 0, 445 },
			["Livingsteak|galakras"] = { 0, 1, -3, 1046 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 1025 },
		},
	},
}

