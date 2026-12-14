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
	built = 1797206387,
	builtText = "2026-12-13 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dankenbrew|lei-shen"] = { 9, 3, 7, 37 },
			["Hewters|lei-shen"] = { 3, 6, 26, 37 },
			["Atreyuz|galakras"] = { 3, 0, 27, 37 },
			["Jizzyreincar|raden"] = { 0, 3, -15, 43 },
			["Statticmw|arugal-au"] = { 2, 1, 6, 37 },
			["Drogon|immerseus"] = { 0, 2, -11, 12 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 11 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 9, 3, 7, 37 },
			["Dankenbrew|lei-shen"] = { 9, 3, 7, 37 },
			["Hewters|lei-shen"] = { 3, 6, 26, 37 },
			["Hueland|raden"] = { 1, 3, -7, 115 },
			["Sheerwill|pagle"] = { 2, 2, 18, 129 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 154 },
			["Jizzyreincar|raden"] = { 0, 3, -15, 43 },
			["Statticmw|arugal-au"] = { 2, 1, 6, 37 },
			["Chotter|pagle"] = { 1, 1, 19, 70 },
			["Drogon|immerseus"] = { 0, 2, -11, 12 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 11 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 14, 3, 30, 37 },
			["Dankenbrew|lei-shen"] = { 14, 3, 30, 37 },
			["Hewters|lei-shen"] = { 7, 8, 88, 37 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 43 },
			["Hueland|raden"] = { 1, 3, -7, 115 },
			["Sheerwill|pagle"] = { 2, 2, 18, 129 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 213 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 154 },
			["Jackelinc|pagle"] = { 3, 0, 23, 213 },
			["Statticmw|arugal-au"] = { 2, 1, 6, 37 },
			["Chotter|pagle"] = { 1, 1, 19, 70 },
			["Drogon|immerseus"] = { 0, 2, -11, 12 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 11 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 197 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 14, 3, 30, 37 },
			["Dankenbrew|lei-shen"] = { 14, 3, 30, 37 },
			["Hewters|lei-shen"] = { 7, 8, 88, 37 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 43 },
			["Hueland|raden"] = { 1, 3, -7, 115 },
			["Sheerwill|pagle"] = { 2, 2, 18, 129 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 213 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 154 },
			["Jackelinc|pagle"] = { 3, 0, 23, 213 },
			["Statticmw|arugal-au"] = { 2, 1, 6, 37 },
			["Chotter|pagle"] = { 1, 1, 19, 70 },
			["Drogon|immerseus"] = { 0, 2, -11, 12 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 11 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 197 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 1093 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 1117 },
			["Hewters|lei-shen"] = { 13, 22, 199, 37 },
			["Gogo|raden"] = { 16, 16, 26, 1008 },
			["Zuragoo|pagle"] = { 15, 12, 106, 984 },
			["Bullshööt|galakras"] = { 14, 12, 7, 1046 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 1006 },
			["Statt|arugal-au"] = { 15, 7, 69, 1170 },
			["Phöoba|pagle"] = { 12, 8, 46, 1029 },
			["Dohrow|pagle"] = { 9, 10, -2, 1029 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 1112 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 912 },
			["Atreyuz|galakras"] = { 14, 3, 30, 37 },
			["Dankenbrew|lei-shen"] = { 14, 3, 30, 37 },
			["Marathonpro|pagle"] = { 11, 4, 206, 937 },
			["Shiski|raden"] = { 11, 4, 207, 1010 },
			["Dankorbs|pagle"] = { 7, 7, 24, 1188 },
			["Ivana|galakras"] = { 7, 7, -1, 1191 },
			["Rëyy|raden"] = { 5, 9, -69, 1117 },
			["Chotter|pagle"] = { 1, 12, -12, 70 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 1051 },
			["Imperïa|pagle"] = { 8, 2, 46, 1315 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 1117 },
			["Swlfty|raden"] = { 9, 1, 54, 1117 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1321 },
			["Darkferocity|pagle"] = { 6, 3, 87, 1129 },
			["Dominis|lei-shen"] = { 4, 5, 89, 989 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 911 },
			["Palalazy|pagle"] = { 5, 4, 35, 1029 },
			["Stattic|arugal-au"] = { 8, 1, 25, 1076 },
			["Fingrplay|raden"] = { 4, 4, 73, 1117 },
			["Jizzyreincar|raden"] = { 1, 7, -38, 43 },
			["Sheerwill|pagle"] = { 3, 5, 5, 129 },
			["Mikaylaa|raden"] = { 3, 4, -25, 1168 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 757 },
			["Cohenx|pagle"] = { 1, 4, -12, 1404 },
			["Jimcramer|raden"] = { 3, 2, 2, 984 },
			["Jujubeanz|raden"] = { 3, 2, 17, 1140 },
			["Protmain|raden"] = { 2, 3, -11, 1080 },
			["Statticw|arugal-au"] = { 4, 1, 11, 1136 },
			["Strikebike|pagle"] = { 3, 2, 46, 1307 },
			["Tytlefight|pagle"] = { 1, 4, -12, 1404 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 991 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 903 },
			["Anytips|pagle"] = { 2, 2, 1, 971 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 971 },
			["Cvs|raden"] = { 4, 0, 60, 1322 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 757 },
			["Gelonad|raden"] = { 1, 3, -29, 1177 },
			["Hairyarms|raden"] = { 4, 0, 41, 1353 },
			["Hueland|raden"] = { 1, 3, -7, 115 },
			["Maddlexie|pagle"] = { 1, 3, -13, 1297 },
			["Pablosanchez|raden"] = { 1, 3, -21, 1171 },
			["Pisch|arugal-au"] = { 3, 1, 38, 892 },
			["Spongeboby|pagle"] = { 3, 1, 24, 988 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 213 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 1297 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 154 },
			["Jackelinc|pagle"] = { 3, 0, 23, 213 },
			["Mistyxo|raden"] = { 3, 0, 25, 1154 },
			["Statticmw|arugal-au"] = { 2, 1, 6, 37 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 954 },
			["Bobertx|raden"] = { 2, 0, 2, 937 },
			["Drogon|immerseus"] = { 0, 2, -11, 12 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 1262 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 893 },
			["Lukew|pagle"] = { 2, 0, 28, 954 },
			["Møønzx|galakras"] = { 1, 1, -11, 757 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 873 },
			["Tharealnerds|pagle"] = { 0, 2, -13, 11 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 1109 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 197 },
			["Sabracadabra|raden"] = { 0, 1, 0, 1044 },
		},
	},
}

