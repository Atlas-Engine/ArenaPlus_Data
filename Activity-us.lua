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
	built = 1796083195,
	builtText = "2026-11-30 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 169 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 168 },
			["Fabermors|pagle"] = { 0, 1, -5, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 169 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 168 },
			["Fabermors|pagle"] = { 0, 1, -5, 164 },
			["Lôukî|pagle"] = { 0, 1, -3, 218 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 21, 4, 86, 524 },
			["Møønzx|galakras"] = { 5, 12, -78, 530 },
			["Antartik|lei-shen"] = { 16, 0, 56, 533 },
			["Gooseus|pagle"] = { 8, 2, 26, 543 },
			["Sifus|pagle"] = { 4, 2, 3, 704 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 169 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 168 },
			["Sashastorm|pagle"] = { 0, 2, -2, 704 },
			["Fabermors|pagle"] = { 0, 1, -5, 164 },
			["Lôukî|pagle"] = { 0, 1, -3, 218 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 524 },
			["Äñtòñçhígûrh|raden"] = { 24, 21, -30, 910 },
			["Virtuoso|raden"] = { 24, 21, -30, 910 },
			["Atreyuz|galakras"] = { 18, 26, -108, 1029 },
			["Dankenbrew|lei-shen"] = { 18, 26, -114, 1026 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 894 },
			["Pablosanchez|raden"] = { 15, 12, 56, 1015 },
			["Rëyy|raden"] = { 9, 13, -11, 1064 },
			["Guanyîn|raden"] = { 12, 7, 24, 1033 },
			["Radendznuts|raden"] = { 12, 7, 38, 1029 },
			["Ezfist|immerseus"] = { 6, 12, -70, 813 },
			["Electabuzz|raden"] = { 9, 8, 72, 1053 },
			["Gelonad|raden"] = { 10, 7, 185, 1016 },
			["Jimcramer|raden"] = { 9, 8, -45, 884 },
			["Møønzx|galakras"] = { 5, 12, -78, 530 },
			["Aleves|pagle"] = { 13, 3, 280, 982 },
			["Antartik|lei-shen"] = { 16, 0, 56, 533 },
			["Fabermors|pagle"] = { 2, 14, -68, 164 },
			["Pisch|arugal-au"] = { 13, 3, 36, 804 },
			["Sifus|pagle"] = { 13, 3, 75, 704 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 1270 },
			["Fingrplay|raden"] = { 0, 14, 0, 1078 },
			["Ecafkcufhi|raden"] = { 6, 7, 19, 1133 },
			["Teatable|raden"] = { 10, 3, -58, 1343 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 1138 },
			["Roach|raden"] = { 6, 6, 26, 1199 },
			["Sandbunny|pagle"] = { 7, 5, 14, 1138 },
			["Ðmac|immerseus"] = { 5, 6, -6, 1026 },
			["Eixilddam|pagle"] = { 6, 5, 31, 1323 },
			["Fctry|raden"] = { 5, 6, -34, 1080 },
			["Firephantom|immerseus"] = { 0, 11, -33, 974 },
			["Horniaf|pagle"] = { 5, 6, -16, 1036 },
			["Gooseus|pagle"] = { 8, 2, 26, 543 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 852 },
			["Tharealnerds|pagle"] = { 8, 2, 33, 168 },
			["Blinnker|pagle"] = { 5, 4, -4, 1362 },
			["Killstrike|immerseus"] = { 5, 4, 33, 1197 },
			["Jujubeanz|raden"] = { 3, 5, -9, 1328 },
			["Sponsor|raden"] = { 8, 0, 51, 1149 },
			["ßxß|raden"] = { 8, 0, 28, 1064 },
			["Tamerak|raden"] = { 5, 3, 20, 1289 },
			["Youcutebb|raden"] = { 8, 0, 64, 1154 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 1196 },
			["Gigasimpx|pagle"] = { 0, 7, -58, 1349 },
			["Hifukface|raden"] = { 0, 7, -53, 1349 },
			["Mossrt|raden"] = { 6, 0, 50, 1258 },
			["Nilio|raden"] = { 5, 1, 65, 1358 },
			["Sanachikito|pagle"] = { 5, 1, 76, 1244 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 1244 },
			["Gkazz|lei-shen"] = { 1, 4, -19, 1382 },
			["Larvá|raden"] = { 5, 0, 19, 1064 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1309 },
			["Annatorius|pagle"] = { 2, 1, 18, 1284 },
			["Blankisa|raden"] = { 2, 1, 1, 1256 },
			["Chickanuggs|pagle"] = { 0, 3, -11, 1424 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 1284 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 169 },
			["Fingerplay|raden"] = { 2, 1, -3, 1061 },
			["Hunting|raden"] = { 0, 3, 0, 1424 },
			["Jhazito|pagle"] = { 2, 1, 32, 1244 },
			["Miposhká|raden"] = { 3, 0, 7, 1064 },
			["Supermongo|pagle"] = { 0, 3, -10, 1424 },
			["Wongers|raden"] = { 1, 2, 0, 1244 },
			["Azteum|raden"] = { 1, 1, 18, 1424 },
			["Drgewch|raden"] = { 1, 1, 3, 1220 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 849 },
			["Qtx|raden"] = { 1, 1, 2, 1220 },
			["Sashastorm|pagle"] = { 0, 2, -2, 704 },
			["Anastasiah|raden"] = { 0, 1, 0, 1424 },
			["Artlight|nazgrim"] = { 0, 1, -16, 884 },
			["Blaine|raden"] = { 0, 1, 0, 936 },
			["Garnaby|pagle"] = { 0, 1, -1, 1244 },
			["Lôukî|pagle"] = { 0, 1, -3, 218 },
			["Mwgødx|raden"] = { 1, 0, 3, 1056 },
			["Reckula|raden"] = { 0, 1, -10, 1336 },
			["Scorchx|pagle"] = { 0, 1, -2, 1258 },
			["Slumplord|raden"] = { 0, 1, -9, 1292 },
			["Smokinweedle|raden"] = { 0, 1, -10, 1341 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 884 },
		},
	},
}

