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
	built = 1796777988,
	builtText = "2026-12-08 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 18, 5, 186, 11 },
			["Arator|nazgrim"] = { 16, 5, 173, 12 },
			["Daburghcuz|pagle"] = { 4, 2, -16, 8 },
			["Killstrike|immerseus"] = { 4, 2, 8, 10 },
			["Survivorzx|raden"] = { 2, 1, -2, 46 },
			["Ohmsnothing|galakras"] = { 1, 1, 16, 34 },
			["Sashastorm|pagle"] = { 0, 1, -4, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Arator|nazgrim"] = { 18, 5, 210, 12 },
			["Regd|nazgrim"] = { 18, 5, 186, 11 },
			["Møønzx|galakras"] = { 5, 3, -6, 108 },
			["Lepson|nazgrim"] = { 4, 3, -6, 137 },
			["Daburghcuz|pagle"] = { 4, 2, -16, 8 },
			["Killstrike|immerseus"] = { 4, 2, 8, 10 },
			["Jung|immerseus"] = { 2, 3, 27, 106 },
			["Roaches|raden"] = { 3, 0, 7, 157 },
			["Sashastorm|pagle"] = { 0, 3, -8, 46 },
			["Survivorzx|raden"] = { 2, 1, -2, 46 },
			["Volcoom|pagle"] = { 2, 1, 8, 106 },
			["Gooseus|pagle"] = { 1, 1, 0, 169 },
			["Ohmsnothing|galakras"] = { 1, 1, 16, 34 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Arator|nazgrim"] = { 18, 5, 210, 12 },
			["Regd|nazgrim"] = { 18, 5, 186, 11 },
			["Møønzx|galakras"] = { 5, 3, -6, 108 },
			["Lepson|nazgrim"] = { 4, 3, -6, 137 },
			["Daburghcuz|pagle"] = { 4, 2, -16, 8 },
			["Killstrike|immerseus"] = { 4, 2, 8, 10 },
			["Jung|immerseus"] = { 2, 3, 27, 106 },
			["Roaches|raden"] = { 3, 0, 7, 157 },
			["Sashastorm|pagle"] = { 0, 3, -8, 46 },
			["Survivorzx|raden"] = { 2, 1, -2, 46 },
			["Volcoom|pagle"] = { 2, 1, 8, 106 },
			["Gooseus|pagle"] = { 1, 1, 0, 169 },
			["Ohmsnothing|galakras"] = { 1, 1, 16, 34 },
			["Sheerwill|pagle"] = { 2, 0, 7, 200 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Arator|nazgrim"] = { 18, 5, 210, 12 },
			["Regd|nazgrim"] = { 18, 5, 186, 11 },
			["Møønzx|galakras"] = { 7, 6, -34, 108 },
			["Lepson|nazgrim"] = { 4, 3, -6, 137 },
			["Daburghcuz|pagle"] = { 4, 2, -16, 8 },
			["Killstrike|immerseus"] = { 4, 2, 8, 10 },
			["Survivorzx|raden"] = { 5, 1, 3, 46 },
			["Jung|immerseus"] = { 2, 3, 27, 106 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 670 },
			["Drlovee|benediction"] = { 0, 3, -11, 504 },
			["Roaches|raden"] = { 3, 0, 7, 157 },
			["Sashastorm|pagle"] = { 0, 3, -8, 46 },
			["Volcoom|pagle"] = { 2, 1, 8, 106 },
			["Gooseus|pagle"] = { 1, 1, 0, 169 },
			["Ohmsnothing|galakras"] = { 1, 1, 16, 34 },
			["Sheerwill|pagle"] = { 2, 0, 7, 200 },
			["Euspy|raden"] = { 0, 1, 0, 505 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 661 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Arator|nazgrim"] = { 21, 15, 268, 12 },
			["Nebuboom|nazgrim"] = { 17, 17, 52, 818 },
			["Regd|nazgrim"] = { 20, 12, 226, 11 },
			["Atreyuz|galakras"] = { 16, 15, 5, 1224 },
			["Dankenbrew|lei-shen"] = { 16, 15, 5, 1209 },
			["Slumpbucks|raden"] = { 10, 16, -46, 1156 },
			["Sheerwill|pagle"] = { 7, 14, -62, 200 },
			["Flayzr|raden"] = { 10, 9, 165, 1263 },
			["Gogo|raden"] = { 5, 14, -54, 1199 },
			["Mòónfirebeam|raden"] = { 13, 6, 43, 870 },
			["Reckula|raden"] = { 10, 9, -1, 1263 },
			["Iloveyouxx|raden"] = { 9, 9, 56, 1125 },
			["Putinga|pagle"] = { 9, 9, 35, 1246 },
			["Gelonad|raden"] = { 9, 8, 98, 1279 },
			["Lunchmeat|nazgrim"] = { 8, 9, 32, 945 },
			["Pablosanchez|raden"] = { 9, 8, 62, 1299 },
			["Guanyîn|raden"] = { 10, 6, -8, 978 },
			["Møønzx|galakras"] = { 7, 8, -51, 108 },
			["Codiplay|pagle"] = { 8, 6, 10, 1111 },
			["Saintarmor|pagle"] = { 8, 6, 47, 945 },
			["Teatable|raden"] = { 14, 0, 22, 1152 },
			["Drogon|immerseus"] = { 7, 6, 22, 1269 },
			["Raijinkumax|pagle"] = { 8, 5, 33, 979 },
			["Tharealnerds|pagle"] = { 7, 6, 24, 1268 },
			["Bdb|pagle"] = { 7, 4, 125, 985 },
			["Garnaby|pagle"] = { 3, 8, 31, 1128 },
			["Honorbuddy|raden"] = { 11, 0, 18, 1254 },
			["Shiski|raden"] = { 7, 3, 137, 983 },
			["Stattic|arugal-au"] = { 8, 1, 41, 1029 },
			["Ynweaver|nazgrim"] = { 8, 1, 61, 945 },
			["Fingerplay|galakras"] = { 2, 6, 24, 1128 },
			["Daddypompum|raden"] = { 3, 4, 55, 1098 },
			["Lepson|nazgrim"] = { 4, 3, -6, 137 },
			["Spongeboby|pagle"] = { 3, 4, -16, 1098 },
			["Chiokeme|arugal-au"] = { 0, 6, -85, 919 },
			["Daburghcuz|pagle"] = { 4, 2, -16, 8 },
			["Killstrike|immerseus"] = { 4, 2, 8, 10 },
			["Nebupeach|nazgrim"] = { 0, 6, -62, 915 },
			["Survivorzx|raden"] = { 5, 1, 3, 46 },
			["Bigf|arugal-au"] = { 5, 0, 70, 869 },
			["Jung|immerseus"] = { 2, 3, 27, 106 },
			["Savvy|immerseus"] = { 3, 2, 26, 1404 },
			["Whisper|raden"] = { 3, 2, 36, 1305 },
			["Clomar|nazgrim"] = { 1, 3, -17, 1284 },
			["Møonxz|raden"] = { 2, 2, 20, 801 },
			["Nilio|raden"] = { 0, 4, -17, 1070 },
			["Plumxo|raden"] = { 3, 1, 12, 1185 },
			["Poizøønzx|galakras"] = { 4, 0, 4, 670 },
			["Skeletonzx|galakras"] = { 3, 1, -3, 661 },
			["Statticmw|arugal-au"] = { 3, 1, 19, 1046 },
			["Terentino|raden"] = { 3, 1, 49, 1183 },
			["Drlovee|benediction"] = { 0, 3, -11, 504 },
			["Fíngerplay|galakras"] = { 1, 2, 2, 1199 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 1338 },
			["Radendznuts|raden"] = { 2, 1, -7, 1396 },
			["Roaches|raden"] = { 3, 0, 7, 157 },
			["Sashastorm|pagle"] = { 0, 3, -8, 46 },
			["Theweave|raden"] = { 3, 0, 20, 1338 },
			["Volcoom|pagle"] = { 2, 1, 8, 106 },
			["Bdx|raden"] = { 2, 0, 4, 978 },
			["Glinna|raden"] = { 1, 1, 9, 1341 },
			["Gooseus|pagle"] = { 1, 1, 0, 169 },
			["Ohmsnothing|galakras"] = { 1, 1, 16, 34 },
			["Voiddotty|galakras"] = { 0, 2, -4, 1086 },
			["Euspy|raden"] = { 0, 1, 0, 505 },
			["Livingsteak|galakras"] = { 0, 1, -3, 1106 },
			["Statticdr|arugal-au"] = { 0, 1, -11, 1085 },
		},
	},
}

