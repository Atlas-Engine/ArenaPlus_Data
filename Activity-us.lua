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
	built = 1796075990,
	builtText = "2026-11-30 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 49 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 48 },
			["Fabermors|pagle"] = { 0, 1, -5, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 49 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 48 },
			["Fabermors|pagle"] = { 0, 1, -5, 44 },
			["Lôukî|pagle"] = { 0, 1, -3, 98 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 49 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 48 },
			["Fabermors|pagle"] = { 0, 1, -5, 44 },
			["Lôukî|pagle"] = { 0, 1, -3, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 21, 4, 86, 404 },
			["Møønzx|galakras"] = { 5, 12, -78, 410 },
			["Antartik|lei-shen"] = { 16, 0, 56, 413 },
			["Gooseus|pagle"] = { 8, 2, 26, 423 },
			["Pisch|arugal-au"] = { 4, 2, -9, 684 },
			["Sifus|pagle"] = { 4, 2, 3, 584 },
			["Ezfist|immerseus"] = { 0, 4, -34, 693 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 49 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 48 },
			["Sashastorm|pagle"] = { 0, 2, -2, 584 },
			["Fabermors|pagle"] = { 0, 1, -5, 44 },
			["Lôukî|pagle"] = { 0, 1, -3, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 404 },
			["Atreyuz|galakras"] = { 22, 26, -96, 909 },
			["Dankenbrew|lei-shen"] = { 22, 26, -102, 906 },
			["Äñtòñçhígûrh|raden"] = { 24, 21, -30, 790 },
			["Virtuoso|raden"] = { 24, 21, -30, 790 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 774 },
			["Pablosanchez|raden"] = { 15, 12, 56, 895 },
			["Rëyy|raden"] = { 9, 13, -11, 944 },
			["Guanyîn|raden"] = { 12, 7, 24, 913 },
			["Radendznuts|raden"] = { 12, 7, 38, 909 },
			["Ezfist|immerseus"] = { 6, 12, -70, 693 },
			["Electabuzz|raden"] = { 9, 8, 72, 933 },
			["Gelonad|raden"] = { 10, 7, 185, 895 },
			["Jimcramer|raden"] = { 9, 8, -45, 764 },
			["Møønzx|galakras"] = { 5, 12, -78, 410 },
			["Aleves|pagle"] = { 13, 3, 280, 862 },
			["Antartik|lei-shen"] = { 16, 0, 56, 413 },
			["Fabermors|pagle"] = { 2, 14, -68, 44 },
			["Pisch|arugal-au"] = { 13, 3, 36, 684 },
			["Sifus|pagle"] = { 13, 3, 75, 584 },
			["Vipyrs|pagle"] = { 7, 9, 56, 1363 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 1150 },
			["Fingrplay|raden"] = { 0, 14, 0, 958 },
			["Ecafkcufhi|raden"] = { 6, 7, 19, 1012 },
			["Teatable|raden"] = { 10, 3, -58, 1223 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 1018 },
			["Roach|raden"] = { 6, 6, 26, 1078 },
			["Sandbunny|pagle"] = { 7, 5, 14, 1018 },
			["Ðmac|immerseus"] = { 5, 6, -6, 906 },
			["Eixilddam|pagle"] = { 6, 5, 31, 1203 },
			["Fctry|raden"] = { 5, 6, -34, 960 },
			["Firephantom|immerseus"] = { 0, 11, -33, 854 },
			["Horniaf|pagle"] = { 5, 6, -16, 916 },
			["Isabellee|raden"] = { 5, 6, -4, 1385 },
			["Reckula|raden"] = { 7, 4, 13, 1216 },
			["Gooseus|pagle"] = { 8, 2, 26, 423 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 732 },
			["Tharealnerds|pagle"] = { 8, 2, 33, 48 },
			["Washeduptko|raden"] = { 7, 3, 20, 1364 },
			["Blinnker|pagle"] = { 5, 4, -4, 1242 },
			["Killstrike|immerseus"] = { 5, 4, 33, 1077 },
			["Jujubeanz|raden"] = { 3, 5, -9, 1208 },
			["Sponsor|raden"] = { 8, 0, 51, 1029 },
			["ßxß|raden"] = { 8, 0, 28, 944 },
			["Tamerak|raden"] = { 5, 3, 20, 1169 },
			["Youcutebb|raden"] = { 8, 0, 64, 1034 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 1076 },
			["Gigasimpx|pagle"] = { 0, 7, -58, 1229 },
			["Hifukface|raden"] = { 0, 7, -53, 1229 },
			["Mossrt|raden"] = { 6, 0, 50, 1138 },
			["Nilio|raden"] = { 5, 1, 65, 1238 },
			["Sanachikito|pagle"] = { 5, 1, 76, 1124 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 1124 },
			["Gkazz|lei-shen"] = { 1, 4, -19, 1262 },
			["Haileyy|raden"] = { 2, 3, 8, 1361 },
			["Larvá|raden"] = { 5, 0, 19, 944 },
			["Annikà|nazgrim"] = { 4, 0, 41, 1339 },
			["Dankenstein|lei-shen"] = { 4, 0, 31, 1354 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1189 },
			["Annatorius|pagle"] = { 2, 1, 18, 1164 },
			["Blankisa|raden"] = { 2, 1, 1, 1136 },
			["Chickanuggs|pagle"] = { 0, 3, -11, 1304 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 1164 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 49 },
			["Fingerplay|raden"] = { 2, 1, -3, 941 },
			["Hunting|raden"] = { 0, 3, 0, 1304 },
			["Jhazito|pagle"] = { 2, 1, 32, 1124 },
			["Miposhká|raden"] = { 3, 0, 7, 944 },
			["Supermongo|pagle"] = { 0, 3, -10, 1304 },
			["Wongers|raden"] = { 1, 2, 0, 1124 },
			["Anastasiahh|raden"] = { 0, 2, -6, 1348 },
			["Azteum|raden"] = { 1, 1, 18, 1304 },
			["Drgewch|raden"] = { 1, 1, 3, 1100 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 729 },
			["Qtx|raden"] = { 1, 1, 2, 1100 },
			["Sashastorm|pagle"] = { 0, 2, -2, 584 },
			["Anastasiah|raden"] = { 0, 1, 0, 1304 },
			["Artlight|nazgrim"] = { 0, 1, -16, 764 },
			["Blaine|raden"] = { 0, 1, 0, 816 },
			["Garnaby|pagle"] = { 0, 1, -1, 1124 },
			["Lôukî|pagle"] = { 0, 1, -3, 98 },
			["Mwgødx|raden"] = { 1, 0, 3, 936 },
			["Scorchx|pagle"] = { 0, 1, -2, 1138 },
			["Slumplord|raden"] = { 0, 1, -9, 1172 },
			["Smokinweedle|raden"] = { 0, 1, -10, 1221 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 764 },
		},
	},
}

