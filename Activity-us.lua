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
	built = 1797209989,
	builtText = "2026-12-13 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Statticmw|arugal-au"] = { 2, 3, -6, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 9, 3, 7, 97 },
			["Dankenbrew|lei-shen"] = { 9, 3, 7, 97 },
			["Hewters|lei-shen"] = { 3, 6, 26, 97 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 35 },
			["Hueland|raden"] = { 1, 3, -7, 175 },
			["Jizzyreincar|raden"] = { 0, 3, -15, 103 },
			["Chotter|pagle"] = { 1, 1, 19, 130 },
			["Drogon|immerseus"] = { 0, 2, -11, 72 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 71 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 14, 3, 30, 97 },
			["Dankenbrew|lei-shen"] = { 14, 3, 30, 97 },
			["Hewters|lei-shen"] = { 7, 8, 88, 97 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 103 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 35 },
			["Hueland|raden"] = { 1, 3, -7, 175 },
			["Sheerwill|pagle"] = { 2, 2, 18, 189 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 273 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 215 },
			["Jackelinc|pagle"] = { 3, 0, 23, 273 },
			["Chotter|pagle"] = { 1, 1, 19, 130 },
			["Drogon|immerseus"] = { 0, 2, -11, 72 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 71 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 257 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 14, 3, 30, 97 },
			["Dankenbrew|lei-shen"] = { 14, 3, 30, 97 },
			["Hewters|lei-shen"] = { 7, 8, 88, 97 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 103 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 35 },
			["Hueland|raden"] = { 1, 3, -7, 175 },
			["Sheerwill|pagle"] = { 2, 2, 18, 189 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 273 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 215 },
			["Jackelinc|pagle"] = { 3, 0, 23, 273 },
			["Chotter|pagle"] = { 1, 1, 19, 130 },
			["Drogon|immerseus"] = { 0, 2, -11, 72 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 71 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 257 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 1153 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 1177 },
			["Hewters|lei-shen"] = { 13, 22, 199, 97 },
			["Gogo|raden"] = { 16, 16, 26, 1068 },
			["Zuragoo|pagle"] = { 15, 12, 106, 1044 },
			["Bullshööt|galakras"] = { 14, 12, 7, 1106 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 1066 },
			["Statt|arugal-au"] = { 15, 7, 69, 1230 },
			["Phöoba|pagle"] = { 12, 8, 46, 1089 },
			["Dohrow|pagle"] = { 9, 10, -2, 1089 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 1172 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 972 },
			["Atreyuz|galakras"] = { 14, 3, 30, 97 },
			["Dankenbrew|lei-shen"] = { 14, 3, 30, 97 },
			["Marathonpro|pagle"] = { 11, 4, 206, 997 },
			["Shiski|raden"] = { 11, 4, 207, 1070 },
			["Dankorbs|pagle"] = { 7, 7, 24, 1248 },
			["Ivana|galakras"] = { 7, 7, -1, 1251 },
			["Rëyy|raden"] = { 5, 9, -69, 1177 },
			["Chotter|pagle"] = { 1, 12, -12, 130 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 1111 },
			["Imperïa|pagle"] = { 8, 2, 46, 1375 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 1177 },
			["Swlfty|raden"] = { 9, 1, 54, 1177 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1381 },
			["Darkferocity|pagle"] = { 6, 3, 87, 1189 },
			["Dominis|lei-shen"] = { 4, 5, 89, 1049 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 972 },
			["Palalazy|pagle"] = { 5, 4, 35, 1089 },
			["Stattic|arugal-au"] = { 8, 1, 25, 1136 },
			["Fingrplay|raden"] = { 4, 4, 73, 1177 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 103 },
			["Sheerwill|pagle"] = { 3, 5, 5, 189 },
			["Statticmw|arugal-au"] = { 4, 4, 0, 35 },
			["Mikaylaa|raden"] = { 3, 4, -25, 1228 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 817 },
			["Jimcramer|raden"] = { 3, 2, 2, 1044 },
			["Jujubeanz|raden"] = { 3, 2, 17, 1200 },
			["Protmain|raden"] = { 2, 3, -11, 1140 },
			["Statticw|arugal-au"] = { 4, 1, 11, 1196 },
			["Strikebike|pagle"] = { 3, 2, 46, 1367 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 1051 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 963 },
			["Anytips|pagle"] = { 2, 2, 1, 1031 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 1031 },
			["Cvs|raden"] = { 4, 0, 60, 1382 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 817 },
			["Gelonad|raden"] = { 1, 3, -29, 1237 },
			["Hairyarms|raden"] = { 4, 0, 41, 1413 },
			["Hueland|raden"] = { 1, 3, -7, 175 },
			["Maddlexie|pagle"] = { 1, 3, -13, 1357 },
			["Pablosanchez|raden"] = { 1, 3, -21, 1231 },
			["Pisch|arugal-au"] = { 3, 1, 38, 952 },
			["Spongeboby|pagle"] = { 3, 1, 24, 1048 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 273 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 1357 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 215 },
			["Jackelinc|pagle"] = { 3, 0, 23, 273 },
			["Mistyxo|raden"] = { 3, 0, 25, 1214 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 1014 },
			["Bobertx|raden"] = { 2, 0, 2, 997 },
			["Drogon|immerseus"] = { 0, 2, -11, 72 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 1322 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 953 },
			["Lukew|pagle"] = { 2, 0, 28, 1014 },
			["Møønzx|galakras"] = { 1, 1, -11, 817 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 933 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 71 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 1169 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 257 },
			["Sabracadabra|raden"] = { 0, 1, 0, 1104 },
		},
	},
}

