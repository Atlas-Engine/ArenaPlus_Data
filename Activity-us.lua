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
	built = 1796072406,
	builtText = "2026-11-30 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lôukî|pagle"] = { 0, 1, -3, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lôukî|pagle"] = { 0, 1, -3, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 20, 4, 81, 344 },
			["Møønzx|galakras"] = { 4, 12, -81, 350 },
			["Antartik|lei-shen"] = { 2, 0, 7, 354 },
			["Lôukî|pagle"] = { 0, 1, -3, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 29, 19, 183, 344 },
			["Nebuboom|nazgrim"] = { 8, 15, -40, 714 },
			["Ezfist|immerseus"] = { 6, 12, -70, 633 },
			["Møønzx|galakras"] = { 5, 12, -78, 350 },
			["Antartik|lei-shen"] = { 16, 0, 56, 354 },
			["Pisch|arugal-au"] = { 13, 3, 36, 624 },
			["Sifus|pagle"] = { 13, 3, 75, 524 },
			["Gooseus|pagle"] = { 8, 2, 26, 363 },
			["Fabermors|pagle"] = { 1, 1, -2, 704 },
			["Jimcramer|raden"] = { 2, 0, 20, 704 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 670 },
			["Sashastorm|pagle"] = { 0, 2, -2, 524 },
			["Statticmw|arugal-au"] = { 2, 0, 23, 672 },
			["Artlight|nazgrim"] = { 0, 1, -16, 704 },
			["Lôukî|pagle"] = { 0, 1, -3, 38 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 704 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 344 },
			["Atreyuz|galakras"] = { 22, 26, -96, 849 },
			["Dankenbrew|lei-shen"] = { 22, 26, -102, 846 },
			["Äñtòñçhígûrh|raden"] = { 24, 21, -30, 730 },
			["Virtuoso|raden"] = { 24, 21, -30, 730 },
			["Pablosanchez|raden"] = { 22, 19, 83, 835 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 714 },
			["Gelonad|raden"] = { 17, 14, 335, 836 },
			["Rëyy|raden"] = { 9, 13, -11, 884 },
			["Guanyîn|raden"] = { 12, 7, 24, 853 },
			["Radendznuts|raden"] = { 12, 7, 38, 849 },
			["Ezfist|immerseus"] = { 6, 12, -70, 633 },
			["Electabuzz|raden"] = { 9, 8, 72, 874 },
			["Jimcramer|raden"] = { 9, 8, -45, 704 },
			["Møønzx|galakras"] = { 5, 12, -78, 350 },
			["Aleves|pagle"] = { 13, 3, 280, 802 },
			["Antartik|lei-shen"] = { 16, 0, 56, 354 },
			["Pisch|arugal-au"] = { 13, 3, 36, 624 },
			["Sifus|pagle"] = { 13, 3, 75, 524 },
			["Vipyrs|pagle"] = { 7, 9, 56, 1303 },
			["Fabermors|pagle"] = { 2, 13, -63, 704 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 1090 },
			["Fingrplay|raden"] = { 0, 14, 0, 898 },
			["Ecafkcufhi|raden"] = { 6, 7, 19, 953 },
			["Teatable|raden"] = { 10, 3, -58, 1163 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 959 },
			["Roach|raden"] = { 6, 6, 26, 1019 },
			["Sandbunny|pagle"] = { 7, 5, 14, 959 },
			["Ðmac|immerseus"] = { 5, 6, -6, 846 },
			["Eixilddam|pagle"] = { 6, 5, 31, 1143 },
			["Fctry|raden"] = { 5, 6, -34, 900 },
			["Firephantom|immerseus"] = { 0, 11, -33, 794 },
			["Horniaf|pagle"] = { 5, 6, -16, 856 },
			["Isabellee|raden"] = { 5, 6, -4, 1325 },
			["Reckula|raden"] = { 7, 4, 13, 1157 },
			["Gooseus|pagle"] = { 8, 2, 26, 363 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 672 },
			["Washeduptko|raden"] = { 7, 3, 20, 1305 },
			["Blinnker|pagle"] = { 5, 4, -4, 1182 },
			["Killstrike|immerseus"] = { 5, 4, 33, 1017 },
			["Jujubeanz|raden"] = { 3, 5, -9, 1148 },
			["Sponsor|raden"] = { 8, 0, 51, 970 },
			["ßxß|raden"] = { 8, 0, 28, 884 },
			["Tamerak|raden"] = { 5, 3, 20, 1110 },
			["Youcutebb|raden"] = { 8, 0, 64, 974 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 1016 },
			["Gigasimpx|pagle"] = { 0, 7, -58, 1169 },
			["Hifukface|raden"] = { 0, 7, -53, 1169 },
			["Tharealnerds|pagle"] = { 5, 2, 19, 939 },
			["Mossrt|raden"] = { 6, 0, 50, 1078 },
			["Nilio|raden"] = { 5, 1, 65, 1178 },
			["Sanachikito|pagle"] = { 5, 1, 76, 1064 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 1064 },
			["Gkazz|lei-shen"] = { 1, 4, -19, 1202 },
			["Haileyy|raden"] = { 2, 3, 8, 1301 },
			["Hueland|raden"] = { 2, 3, -6, 1386 },
			["Larvá|raden"] = { 5, 0, 19, 884 },
			["Sheerwill|pagle"] = { 2, 3, -13, 1386 },
			["Annikà|nazgrim"] = { 4, 0, 41, 1279 },
			["Blankisa|raden"] = { 2, 2, -11, 1076 },
			["Dankenstein|lei-shen"] = { 4, 0, 31, 1294 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1129 },
			["Annatorius|pagle"] = { 2, 1, 18, 1104 },
			["Chickanuggs|pagle"] = { 0, 3, -11, 1244 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 1104 },
			["Fingerplay|raden"] = { 2, 1, -3, 881 },
			["Hunting|raden"] = { 0, 3, 0, 1244 },
			["Jhazito|pagle"] = { 2, 1, 32, 1064 },
			["Miposhká|raden"] = { 3, 0, 7, 884 },
			["Supermongo|pagle"] = { 0, 3, -10, 1244 },
			["Wongers|raden"] = { 1, 2, 0, 1064 },
			["Anastasiahh|raden"] = { 0, 2, -6, 1288 },
			["Azteum|raden"] = { 1, 1, 18, 1244 },
			["Drgewch|raden"] = { 1, 1, 3, 1040 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 670 },
			["Palyy|raden"] = { 1, 1, 21, 1395 },
			["Qtx|raden"] = { 1, 1, 2, 1040 },
			["Sashastorm|pagle"] = { 0, 2, -2, 524 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 1385 },
			["Anastasiah|raden"] = { 0, 1, 0, 1244 },
			["Artlight|nazgrim"] = { 0, 1, -16, 704 },
			["Blaine|raden"] = { 0, 1, 0, 756 },
			["Garnaby|pagle"] = { 0, 1, -1, 1064 },
			["Lôukî|pagle"] = { 0, 1, -3, 38 },
			["Mwgødx|raden"] = { 1, 0, 3, 876 },
			["Scorchx|pagle"] = { 0, 1, -2, 1078 },
			["Slumplord|raden"] = { 0, 1, -9, 1112 },
			["Smokinweedle|raden"] = { 0, 1, -10, 1161 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 704 },
		},
	},
}

