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
	built = 1796079593,
	builtText = "2026-11-30 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 109 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 108 },
			["Fabermors|pagle"] = { 0, 1, -5, 104 },
			["Lôukî|pagle"] = { 0, 1, -3, 158 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 109 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 108 },
			["Fabermors|pagle"] = { 0, 1, -5, 104 },
			["Lôukî|pagle"] = { 0, 1, -3, 158 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 21, 4, 86, 464 },
			["Møønzx|galakras"] = { 5, 12, -78, 470 },
			["Antartik|lei-shen"] = { 16, 0, 56, 473 },
			["Gooseus|pagle"] = { 8, 2, 26, 483 },
			["Sifus|pagle"] = { 4, 2, 3, 644 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 109 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 108 },
			["Sashastorm|pagle"] = { 0, 2, -2, 644 },
			["Fabermors|pagle"] = { 0, 1, -5, 104 },
			["Lôukî|pagle"] = { 0, 1, -3, 158 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 464 },
			["Atreyuz|galakras"] = { 20, 26, -104, 969 },
			["Dankenbrew|lei-shen"] = { 20, 26, -110, 966 },
			["Äñtòñçhígûrh|raden"] = { 24, 21, -30, 850 },
			["Virtuoso|raden"] = { 24, 21, -30, 850 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 834 },
			["Pablosanchez|raden"] = { 15, 12, 56, 955 },
			["Rëyy|raden"] = { 9, 13, -11, 1004 },
			["Guanyîn|raden"] = { 12, 7, 24, 973 },
			["Radendznuts|raden"] = { 12, 7, 38, 969 },
			["Ezfist|immerseus"] = { 6, 12, -70, 753 },
			["Electabuzz|raden"] = { 9, 8, 72, 993 },
			["Gelonad|raden"] = { 10, 7, 185, 955 },
			["Jimcramer|raden"] = { 9, 8, -45, 824 },
			["Møønzx|galakras"] = { 5, 12, -78, 470 },
			["Aleves|pagle"] = { 13, 3, 280, 922 },
			["Antartik|lei-shen"] = { 16, 0, 56, 473 },
			["Fabermors|pagle"] = { 2, 14, -68, 104 },
			["Pisch|arugal-au"] = { 13, 3, 36, 744 },
			["Sifus|pagle"] = { 13, 3, 75, 644 },
			["Vipyrs|pagle"] = { 7, 9, 56, 1423 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 1210 },
			["Fingrplay|raden"] = { 0, 14, 0, 1018 },
			["Ecafkcufhi|raden"] = { 6, 7, 19, 1073 },
			["Teatable|raden"] = { 10, 3, -58, 1283 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 1078 },
			["Roach|raden"] = { 6, 6, 26, 1139 },
			["Sandbunny|pagle"] = { 7, 5, 14, 1078 },
			["Ðmac|immerseus"] = { 5, 6, -6, 966 },
			["Eixilddam|pagle"] = { 6, 5, 31, 1263 },
			["Fctry|raden"] = { 5, 6, -34, 1020 },
			["Firephantom|immerseus"] = { 0, 11, -33, 914 },
			["Horniaf|pagle"] = { 5, 6, -16, 976 },
			["Gooseus|pagle"] = { 8, 2, 26, 483 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 792 },
			["Tharealnerds|pagle"] = { 8, 2, 33, 108 },
			["Washeduptko|raden"] = { 7, 3, 20, 1424 },
			["Blinnker|pagle"] = { 5, 4, -4, 1302 },
			["Killstrike|immerseus"] = { 5, 4, 33, 1137 },
			["Jujubeanz|raden"] = { 3, 5, -9, 1268 },
			["Sponsor|raden"] = { 8, 0, 51, 1089 },
			["ßxß|raden"] = { 8, 0, 28, 1004 },
			["Tamerak|raden"] = { 5, 3, 20, 1229 },
			["Youcutebb|raden"] = { 8, 0, 64, 1094 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 1136 },
			["Gigasimpx|pagle"] = { 0, 7, -58, 1289 },
			["Hifukface|raden"] = { 0, 7, -53, 1289 },
			["Mossrt|raden"] = { 6, 0, 50, 1198 },
			["Nilio|raden"] = { 5, 1, 65, 1298 },
			["Sanachikito|pagle"] = { 5, 1, 76, 1184 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 1184 },
			["Gkazz|lei-shen"] = { 1, 4, -19, 1322 },
			["Haileyy|raden"] = { 2, 3, 8, 1421 },
			["Larvá|raden"] = { 5, 0, 19, 1004 },
			["Annikà|nazgrim"] = { 4, 0, 41, 1399 },
			["Dankenstein|lei-shen"] = { 4, 0, 31, 1414 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1249 },
			["Annatorius|pagle"] = { 2, 1, 18, 1224 },
			["Blankisa|raden"] = { 2, 1, 1, 1196 },
			["Chickanuggs|pagle"] = { 0, 3, -11, 1364 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 1224 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 109 },
			["Fingerplay|raden"] = { 2, 1, -3, 1001 },
			["Hunting|raden"] = { 0, 3, 0, 1364 },
			["Jhazito|pagle"] = { 2, 1, 32, 1184 },
			["Miposhká|raden"] = { 3, 0, 7, 1004 },
			["Supermongo|pagle"] = { 0, 3, -10, 1364 },
			["Wongers|raden"] = { 1, 2, 0, 1184 },
			["Anastasiahh|raden"] = { 0, 2, -6, 1408 },
			["Azteum|raden"] = { 1, 1, 18, 1364 },
			["Drgewch|raden"] = { 1, 1, 3, 1160 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 789 },
			["Qtx|raden"] = { 1, 1, 2, 1160 },
			["Sashastorm|pagle"] = { 0, 2, -2, 644 },
			["Anastasiah|raden"] = { 0, 1, 0, 1364 },
			["Artlight|nazgrim"] = { 0, 1, -16, 824 },
			["Blaine|raden"] = { 0, 1, 0, 876 },
			["Garnaby|pagle"] = { 0, 1, -1, 1184 },
			["Lôukî|pagle"] = { 0, 1, -3, 158 },
			["Mwgødx|raden"] = { 1, 0, 3, 996 },
			["Reckula|raden"] = { 0, 1, -10, 1276 },
			["Scorchx|pagle"] = { 0, 1, -2, 1198 },
			["Slumplord|raden"] = { 0, 1, -9, 1232 },
			["Smokinweedle|raden"] = { 0, 1, -10, 1281 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 824 },
		},
	},
}

