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
	built = 1796065195,
	builtText = "2026-11-30 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 20, 4, 81, 224 },
			["Antartik|lei-shen"] = { 16, 0, 56, 233 },
			["Møønzx|galakras"] = { 4, 12, -81, 230 },
			["Gooseus|pagle"] = { 8, 2, 26, 243 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 29, 19, 183, 224 },
			["Nebuboom|nazgrim"] = { 8, 15, -40, 594 },
			["Ezfist|immerseus"] = { 6, 12, -70, 513 },
			["Møønzx|galakras"] = { 5, 12, -78, 230 },
			["Antartik|lei-shen"] = { 16, 0, 56, 233 },
			["Pisch|arugal-au"] = { 13, 3, 36, 504 },
			["Sifus|pagle"] = { 13, 3, 75, 404 },
			["Aleves|pagle"] = { 11, 3, 232, 682 },
			["Gooseus|pagle"] = { 8, 2, 26, 243 },
			["Firephantom|immerseus"] = { 0, 9, -26, 674 },
			["Gelonad|raden"] = { 4, 5, 70, 716 },
			["Pablosanchez|raden"] = { 4, 5, 14, 715 },
			["Fabermors|pagle"] = { 1, 1, -2, 584 },
			["Jimcramer|raden"] = { 2, 0, 20, 584 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 549 },
			["Sashastorm|pagle"] = { 0, 2, -2, 404 },
			["Statticmw|arugal-au"] = { 2, 0, 23, 552 },
			["Äñtòñçhígûrh|raden"] = { 1, 0, 8, 610 },
			["Artlight|nazgrim"] = { 0, 1, -16, 584 },
			["Blaine|raden"] = { 0, 1, 0, 636 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 584 },
			["Virtuoso|raden"] = { 1, 0, 8, 610 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 224 },
			["Atreyuz|galakras"] = { 22, 26, -96, 729 },
			["Dankenbrew|lei-shen"] = { 22, 26, -102, 726 },
			["Äñtòñçhígûrh|raden"] = { 24, 21, -30, 610 },
			["Virtuoso|raden"] = { 24, 21, -30, 610 },
			["Pablosanchez|raden"] = { 22, 19, 83, 715 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 594 },
			["Gelonad|raden"] = { 17, 14, 335, 716 },
			["Rëyy|raden"] = { 9, 13, -11, 764 },
			["Guanyîn|raden"] = { 12, 7, 24, 733 },
			["Radendznuts|raden"] = { 12, 7, 38, 729 },
			["Ezfist|immerseus"] = { 6, 12, -70, 513 },
			["Electabuzz|raden"] = { 9, 8, 72, 753 },
			["Jimcramer|raden"] = { 9, 8, -45, 584 },
			["Møønzx|galakras"] = { 5, 12, -78, 230 },
			["Aleves|pagle"] = { 13, 3, 280, 682 },
			["Antartik|lei-shen"] = { 16, 0, 56, 233 },
			["Pisch|arugal-au"] = { 13, 3, 36, 504 },
			["Sifus|pagle"] = { 13, 3, 75, 404 },
			["Vipyrs|pagle"] = { 7, 9, 56, 1183 },
			["Fabermors|pagle"] = { 2, 13, -63, 584 },
			["Horniaf|pagle"] = { 8, 7, -7, 736 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 970 },
			["Fingrplay|raden"] = { 0, 14, 0, 778 },
			["Ecafkcufhi|raden"] = { 6, 7, 19, 833 },
			["Teatable|raden"] = { 10, 3, -58, 1043 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 838 },
			["Roach|raden"] = { 6, 6, 26, 899 },
			["Sandbunny|pagle"] = { 7, 5, 14, 838 },
			["Tamerak|raden"] = { 7, 5, -10, 989 },
			["Ðmac|immerseus"] = { 5, 6, -6, 726 },
			["Eixilddam|pagle"] = { 6, 5, 31, 1023 },
			["Fctry|raden"] = { 5, 6, -34, 780 },
			["Firephantom|immerseus"] = { 0, 11, -33, 674 },
			["Isabellee|raden"] = { 5, 6, -4, 1205 },
			["Reckula|raden"] = { 7, 4, 13, 1036 },
			["Gooseus|pagle"] = { 8, 2, 26, 243 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 552 },
			["Washeduptko|raden"] = { 7, 3, 20, 1184 },
			["Blinnker|pagle"] = { 5, 4, -4, 1062 },
			["Killstrike|immerseus"] = { 5, 4, 33, 897 },
			["Jujubeanz|raden"] = { 3, 5, -9, 1028 },
			["Sponsor|raden"] = { 8, 0, 51, 849 },
			["ßxß|raden"] = { 8, 0, 28, 764 },
			["Youcutebb|raden"] = { 8, 0, 64, 854 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 896 },
			["Gigasimpx|pagle"] = { 0, 7, -58, 1049 },
			["Hifukface|raden"] = { 0, 7, -53, 1049 },
			["Tharealnerds|pagle"] = { 5, 2, 19, 819 },
			["Mossrt|raden"] = { 6, 0, 50, 958 },
			["Nilio|raden"] = { 5, 1, 65, 1058 },
			["Sanachikito|pagle"] = { 5, 1, 76, 944 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 944 },
			["Gkazz|lei-shen"] = { 1, 4, -19, 1082 },
			["Haileyy|raden"] = { 2, 3, 8, 1181 },
			["Hueland|raden"] = { 2, 3, -6, 1266 },
			["Larvá|raden"] = { 5, 0, 19, 764 },
			["Sheerwill|pagle"] = { 2, 3, -13, 1266 },
			["Annikà|nazgrim"] = { 4, 0, 41, 1159 },
			["Bamboi|pagle"] = { 3, 1, 13, 1379 },
			["Blankisa|raden"] = { 2, 2, -11, 956 },
			["Dankenstein|lei-shen"] = { 4, 0, 31, 1174 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1009 },
			["Annatorius|pagle"] = { 2, 1, 18, 984 },
			["Chickanuggs|pagle"] = { 0, 3, -11, 1124 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 984 },
			["Fingerplay|raden"] = { 2, 1, -3, 761 },
			["Hunting|raden"] = { 0, 3, 0, 1124 },
			["Jhazito|pagle"] = { 2, 1, 32, 944 },
			["Miposhká|raden"] = { 3, 0, 7, 764 },
			["Supermongo|pagle"] = { 0, 3, -10, 1124 },
			["Wongers|raden"] = { 1, 2, 0, 944 },
			["Anastasiahh|raden"] = { 0, 2, -6, 1168 },
			["Ascension|raden"] = { 2, 0, 19, 1348 },
			["Azteum|raden"] = { 1, 1, 18, 1124 },
			["Chotter|pagle"] = { 0, 2, -8, 1425 },
			["Drgewch|raden"] = { 1, 1, 3, 920 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 549 },
			["Palyy|raden"] = { 1, 1, 21, 1275 },
			["Qtx|raden"] = { 1, 1, 2, 920 },
			["Sashastorm|pagle"] = { 0, 2, -2, 404 },
			["Shieldzx|lei-shen"] = { 0, 2, -20, 1388 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 1265 },
			["Anastasiah|raden"] = { 0, 1, 0, 1124 },
			["Artlight|nazgrim"] = { 0, 1, -16, 584 },
			["Blaine|raden"] = { 0, 1, 0, 636 },
			["Garnaby|pagle"] = { 0, 1, -1, 944 },
			["Mwgødx|raden"] = { 1, 0, 3, 756 },
			["Scorchx|pagle"] = { 0, 1, -2, 958 },
			["Slumplord|raden"] = { 0, 1, -9, 992 },
			["Smokinweedle|raden"] = { 0, 1, -10, 1041 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 584 },
		},
	},
}

