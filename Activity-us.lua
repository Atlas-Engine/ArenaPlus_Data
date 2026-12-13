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
	built = 1797202789,
	builtText = "2026-12-13 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 6, 3, -20, 35 },
			["Hueland|raden"] = { 1, 3, -7, 55 },
			["Chotter|pagle"] = { 1, 1, 19, 10 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 11, 3, 3, 35 },
			["Hewters|lei-shen"] = { 4, 2, 62, 157 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 131 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 122 },
			["Hueland|raden"] = { 1, 3, -7, 55 },
			["Sheerwill|pagle"] = { 2, 2, 18, 69 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 153 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 95 },
			["Jackelinc|pagle"] = { 3, 0, 23, 153 },
			["Chotter|pagle"] = { 1, 1, 19, 10 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 137 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 11, 3, 3, 35 },
			["Hewters|lei-shen"] = { 4, 2, 62, 157 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 131 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 122 },
			["Hueland|raden"] = { 1, 3, -7, 55 },
			["Sheerwill|pagle"] = { 2, 2, 18, 69 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 153 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 95 },
			["Jackelinc|pagle"] = { 3, 0, 23, 153 },
			["Chotter|pagle"] = { 1, 1, 19, 10 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 137 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 11, 3, 3, 35 },
			["Hewters|lei-shen"] = { 4, 2, 62, 157 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 131 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 122 },
			["Fatmanscoop|raden"] = { 3, 1, 17, 697 },
			["Hueland|raden"] = { 1, 3, -7, 55 },
			["Sheerwill|pagle"] = { 2, 2, 18, 69 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 153 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 95 },
			["Jackelinc|pagle"] = { 3, 0, 23, 153 },
			["Lunchmeat|nazgrim"] = { 0, 3, -44, 697 },
			["Chotter|pagle"] = { 1, 1, 19, 10 },
			["Møønzx|galakras"] = { 1, 1, -11, 697 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 137 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 16, 24, -22, 1033 },
			["Nebuboom|nazgrim"] = { 17, 21, 70, 1057 },
			["Gogo|raden"] = { 16, 16, 26, 948 },
			["Zuragoo|pagle"] = { 15, 12, 106, 924 },
			["Bullshööt|galakras"] = { 14, 12, 7, 986 },
			["Hewters|lei-shen"] = { 10, 16, 173, 157 },
			["Paulmanafort|pagle"] = { 13, 12, -2, 946 },
			["Statt|arugal-au"] = { 15, 7, 69, 1110 },
			["Phöoba|pagle"] = { 12, 8, 46, 969 },
			["Dohrow|pagle"] = { 9, 10, -2, 969 },
			["Wowamazingcc|raden"] = { 7, 12, -33, 1052 },
			["Chiokeme|arugal-au"] = { 14, 4, 29, 852 },
			["Marathonpro|pagle"] = { 11, 4, 206, 877 },
			["Shiski|raden"] = { 11, 4, 207, 950 },
			["Atreyuz|galakras"] = { 11, 3, 3, 35 },
			["Dankorbs|pagle"] = { 7, 7, 24, 1128 },
			["Ivana|galakras"] = { 7, 7, -1, 1131 },
			["Rëyy|raden"] = { 5, 9, -69, 1057 },
			["Chotter|pagle"] = { 1, 12, -12, 10 },
			["Gaylordzz|benediction"] = { 2, 9, -46, 991 },
			["Imperïa|pagle"] = { 8, 2, 46, 1255 },
			["Oneeightsèvn|pagle"] = { 6, 4, 39, 1057 },
			["Swlfty|raden"] = { 9, 1, 54, 1057 },
			["Vseraphim|immerseus"] = { 8, 2, 46, 1261 },
			["Darkferocity|pagle"] = { 6, 3, 87, 1069 },
			["Dominis|lei-shen"] = { 4, 5, 89, 929 },
			["Nebupeach|nazgrim"] = { 3, 6, -45, 852 },
			["Palalazy|pagle"] = { 5, 4, 35, 969 },
			["Stattic|arugal-au"] = { 8, 1, 25, 1016 },
			["Fingrplay|raden"] = { 4, 4, 73, 1057 },
			["Sheerwill|pagle"] = { 3, 5, 5, 69 },
			["Strikebike|pagle"] = { 4, 4, 67, 1247 },
			["Mikaylaa|raden"] = { 3, 4, -25, 1108 },
			["Pablosanchez|raden"] = { 1, 6, -55, 1111 },
			["Fatmanscoop|raden"] = { 5, 1, 26, 697 },
			["Lunchmeat|nazgrim"] = { 2, 4, -33, 697 },
			["Cohenx|pagle"] = { 1, 4, -12, 1344 },
			["Dankenbrew|lei-shen"] = { 5, 0, 23, 131 },
			["Jimcramer|raden"] = { 3, 2, 2, 924 },
			["Jizzyreincar|raden"] = { 1, 4, -23, 122 },
			["Jujubeanz|raden"] = { 3, 2, 17, 1080 },
			["Protmain|raden"] = { 2, 3, -11, 1020 },
			["Statticw|arugal-au"] = { 4, 1, 11, 1076 },
			["Tytlefight|pagle"] = { 1, 4, -12, 1344 },
			["Xntrixxs|arugal-au"] = { 1, 4, -77, 931 },
			["Absolutzero|nazgrim"] = { 1, 3, -18, 843 },
			["Anytips|pagle"] = { 2, 2, 1, 911 },
			["Bigpipegivèr|pagle"] = { 2, 2, 5, 911 },
			["Cvs|raden"] = { 4, 0, 60, 1262 },
			["Gelonad|raden"] = { 1, 3, -29, 1117 },
			["Hairyarms|raden"] = { 4, 0, 41, 1293 },
			["Hueland|raden"] = { 1, 3, -7, 55 },
			["Maddlexie|pagle"] = { 1, 3, -13, 1237 },
			["Pisch|arugal-au"] = { 3, 1, 38, 832 },
			["Spongeboby|pagle"] = { 3, 1, 24, 928 },
			["Cybrooke|lei-shen"] = { 3, 0, 59, 153 },
			["Holidayhamii|pagle"] = { 0, 3, -18, 1237 },
			["Ironheart|lei-shen"] = { 1, 2, 9, 95 },
			["Jackelinc|pagle"] = { 3, 0, 23, 153 },
			["Mistafistuh|pagle"] = { 1, 2, 7, 1386 },
			["Mistyxo|raden"] = { 3, 0, 25, 1094 },
			["Bichsluvsosa|pagle"] = { 2, 0, 32, 894 },
			["Bobertx|raden"] = { 2, 0, 2, 877 },
			["Fíngerplay|galakras"] = { 1, 1, 13, 1202 },
			["Gymsharkbadi|arugal-au"] = { 1, 1, -2, 833 },
			["Hifukface|raden"] = { 2, 0, 18, 1423 },
			["Lukew|pagle"] = { 2, 0, 28, 894 },
			["Møønzx|galakras"] = { 1, 1, -11, 697 },
			["Questopresto|nazgrim"] = { 1, 1, 7, 813 },
			["Darkavengerr|pagle"] = { 0, 1, 0, 1049 },
			["Giftedhunter|lei-shen"] = { 1, 0, 14, 137 },
			["Sabracadabra|raden"] = { 0, 1, 0, 984 },
		},
	},
}

