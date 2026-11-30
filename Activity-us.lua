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
	built = 1796068788,
	builtText = "2026-11-30 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 20, 4, 81, 284 },
			["Antartik|lei-shen"] = { 16, 0, 56, 293 },
			["Møønzx|galakras"] = { 4, 12, -81, 290 },
			["Gooseus|pagle"] = { 8, 2, 26, 303 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 29, 19, 183, 284 },
			["Nebuboom|nazgrim"] = { 8, 15, -40, 654 },
			["Ezfist|immerseus"] = { 6, 12, -70, 573 },
			["Møønzx|galakras"] = { 5, 12, -78, 290 },
			["Antartik|lei-shen"] = { 16, 0, 56, 293 },
			["Pisch|arugal-au"] = { 13, 3, 36, 564 },
			["Sifus|pagle"] = { 13, 3, 75, 464 },
			["Gooseus|pagle"] = { 8, 2, 26, 303 },
			["Fabermors|pagle"] = { 1, 1, -2, 644 },
			["Jimcramer|raden"] = { 2, 0, 20, 644 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 609 },
			["Sashastorm|pagle"] = { 0, 2, -2, 464 },
			["Statticmw|arugal-au"] = { 2, 0, 23, 612 },
			["Äñtòñçhígûrh|raden"] = { 1, 0, 8, 670 },
			["Artlight|nazgrim"] = { 0, 1, -16, 644 },
			["Blaine|raden"] = { 0, 1, 0, 696 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 644 },
			["Virtuoso|raden"] = { 1, 0, 8, 670 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 284 },
			["Atreyuz|galakras"] = { 22, 26, -96, 789 },
			["Dankenbrew|lei-shen"] = { 22, 26, -102, 786 },
			["Äñtòñçhígûrh|raden"] = { 24, 21, -30, 670 },
			["Virtuoso|raden"] = { 24, 21, -30, 670 },
			["Pablosanchez|raden"] = { 22, 19, 83, 775 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 654 },
			["Gelonad|raden"] = { 17, 14, 335, 775 },
			["Rëyy|raden"] = { 9, 13, -11, 824 },
			["Guanyîn|raden"] = { 12, 7, 24, 793 },
			["Radendznuts|raden"] = { 12, 7, 38, 789 },
			["Ezfist|immerseus"] = { 6, 12, -70, 573 },
			["Electabuzz|raden"] = { 9, 8, 72, 813 },
			["Jimcramer|raden"] = { 9, 8, -45, 644 },
			["Møønzx|galakras"] = { 5, 12, -78, 290 },
			["Aleves|pagle"] = { 13, 3, 280, 742 },
			["Antartik|lei-shen"] = { 16, 0, 56, 293 },
			["Pisch|arugal-au"] = { 13, 3, 36, 564 },
			["Sifus|pagle"] = { 13, 3, 75, 464 },
			["Vipyrs|pagle"] = { 7, 9, 56, 1243 },
			["Fabermors|pagle"] = { 2, 13, -63, 644 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 1029 },
			["Fingrplay|raden"] = { 0, 14, 0, 838 },
			["Ecafkcufhi|raden"] = { 6, 7, 19, 892 },
			["Teatable|raden"] = { 10, 3, -58, 1103 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 898 },
			["Roach|raden"] = { 6, 6, 26, 958 },
			["Sandbunny|pagle"] = { 7, 5, 14, 898 },
			["Tamerak|raden"] = { 7, 5, -10, 1049 },
			["Ðmac|immerseus"] = { 5, 6, -6, 786 },
			["Eixilddam|pagle"] = { 6, 5, 31, 1083 },
			["Fctry|raden"] = { 5, 6, -34, 840 },
			["Firephantom|immerseus"] = { 0, 11, -33, 733 },
			["Horniaf|pagle"] = { 5, 6, -16, 796 },
			["Isabellee|raden"] = { 5, 6, -4, 1265 },
			["Reckula|raden"] = { 7, 4, 13, 1096 },
			["Gooseus|pagle"] = { 8, 2, 26, 303 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 612 },
			["Washeduptko|raden"] = { 7, 3, 20, 1244 },
			["Blinnker|pagle"] = { 5, 4, -4, 1122 },
			["Killstrike|immerseus"] = { 5, 4, 33, 957 },
			["Jujubeanz|raden"] = { 3, 5, -9, 1088 },
			["Sponsor|raden"] = { 8, 0, 51, 909 },
			["ßxß|raden"] = { 8, 0, 28, 824 },
			["Youcutebb|raden"] = { 8, 0, 64, 914 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 956 },
			["Gigasimpx|pagle"] = { 0, 7, -58, 1109 },
			["Hifukface|raden"] = { 0, 7, -53, 1108 },
			["Tharealnerds|pagle"] = { 5, 2, 19, 879 },
			["Mossrt|raden"] = { 6, 0, 50, 1018 },
			["Nilio|raden"] = { 5, 1, 65, 1118 },
			["Sanachikito|pagle"] = { 5, 1, 76, 1004 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 1004 },
			["Gkazz|lei-shen"] = { 1, 4, -19, 1142 },
			["Haileyy|raden"] = { 2, 3, 8, 1241 },
			["Hueland|raden"] = { 2, 3, -6, 1326 },
			["Larvá|raden"] = { 5, 0, 19, 824 },
			["Sheerwill|pagle"] = { 2, 3, -13, 1326 },
			["Annikà|nazgrim"] = { 4, 0, 41, 1219 },
			["Bamboi|pagle"] = { 3, 1, 13, 1439 },
			["Blankisa|raden"] = { 2, 2, -11, 1016 },
			["Dankenstein|lei-shen"] = { 4, 0, 31, 1234 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1069 },
			["Annatorius|pagle"] = { 2, 1, 18, 1044 },
			["Chickanuggs|pagle"] = { 0, 3, -11, 1184 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 1044 },
			["Fingerplay|raden"] = { 2, 1, -3, 821 },
			["Hunting|raden"] = { 0, 3, 0, 1184 },
			["Jhazito|pagle"] = { 2, 1, 32, 1004 },
			["Miposhká|raden"] = { 3, 0, 7, 824 },
			["Supermongo|pagle"] = { 0, 3, -10, 1184 },
			["Wongers|raden"] = { 1, 2, 0, 1004 },
			["Anastasiahh|raden"] = { 0, 2, -6, 1228 },
			["Ascension|raden"] = { 2, 0, 19, 1408 },
			["Azteum|raden"] = { 1, 1, 18, 1184 },
			["Drgewch|raden"] = { 1, 1, 3, 980 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 609 },
			["Palyy|raden"] = { 1, 1, 21, 1335 },
			["Qtx|raden"] = { 1, 1, 2, 980 },
			["Sashastorm|pagle"] = { 0, 2, -2, 464 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 1325 },
			["Anastasiah|raden"] = { 0, 1, 0, 1184 },
			["Artlight|nazgrim"] = { 0, 1, -16, 644 },
			["Blaine|raden"] = { 0, 1, 0, 696 },
			["Garnaby|pagle"] = { 0, 1, -1, 1004 },
			["Mwgødx|raden"] = { 1, 0, 3, 816 },
			["Scorchx|pagle"] = { 0, 1, -2, 1018 },
			["Slumplord|raden"] = { 0, 1, -9, 1052 },
			["Smokinweedle|raden"] = { 0, 1, -10, 1101 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 644 },
		},
	},
}

