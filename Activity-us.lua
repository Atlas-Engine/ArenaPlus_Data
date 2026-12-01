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
	built = 1796086792,
	builtText = "2026-11-30 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Euspy|raden"] = { 4, 0, 90, 9 },
			["Dabddaddy|raden"] = { 1, 0, 16, 44 },
			["Dankorbs|pagle"] = { 0, 1, -15, 53 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 49 },
			["Tamerak|raden"] = { 0, 1, -17, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Euspy|raden"] = { 4, 0, 90, 9 },
			["Dabddaddy|raden"] = { 1, 0, 16, 44 },
			["Dankorbs|pagle"] = { 0, 1, -15, 53 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 49 },
			["Tamerak|raden"] = { 0, 1, -17, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Euspy|raden"] = { 4, 0, 90, 9 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 229 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 228 },
			["Dabddaddy|raden"] = { 1, 0, 16, 44 },
			["Dankorbs|pagle"] = { 0, 1, -15, 53 },
			["Fabermors|pagle"] = { 0, 1, -5, 224 },
			["Lôukî|pagle"] = { 0, 1, -3, 278 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 49 },
			["Tamerak|raden"] = { 0, 1, -17, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 20, 4, 81, 584 },
			["Antartik|lei-shen"] = { 16, 0, 56, 593 },
			["Møønzx|galakras"] = { 4, 12, -81, 590 },
			["Gooseus|pagle"] = { 8, 2, 26, 603 },
			["Euspy|raden"] = { 4, 0, 90, 9 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 229 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 228 },
			["Dabddaddy|raden"] = { 1, 0, 16, 44 },
			["Dankorbs|pagle"] = { 0, 1, -15, 53 },
			["Fabermors|pagle"] = { 0, 1, -5, 224 },
			["Lôukî|pagle"] = { 0, 1, -3, 278 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 49 },
			["Tamerak|raden"] = { 0, 1, -17, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 584 },
			["Atreyuz|galakras"] = { 18, 26, -108, 1089 },
			["Dankenbrew|lei-shen"] = { 18, 26, -114, 1086 },
			["Äñtòñçhígûrh|raden"] = { 22, 21, -52, 970 },
			["Virtuoso|raden"] = { 22, 21, -52, 970 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 954 },
			["Pablosanchez|raden"] = { 15, 12, 56, 1075 },
			["Rëyy|raden"] = { 9, 13, -11, 1124 },
			["Guanyîn|raden"] = { 12, 7, 24, 1093 },
			["Radendznuts|raden"] = { 12, 7, 38, 1089 },
			["Ezfist|immerseus"] = { 6, 12, -70, 873 },
			["Electabuzz|raden"] = { 9, 8, 72, 1113 },
			["Gelonad|raden"] = { 10, 7, 185, 1075 },
			["Jimcramer|raden"] = { 9, 8, -45, 944 },
			["Møønzx|galakras"] = { 5, 12, -78, 590 },
			["Aleves|pagle"] = { 13, 3, 280, 1042 },
			["Antartik|lei-shen"] = { 16, 0, 56, 593 },
			["Fabermors|pagle"] = { 2, 14, -68, 224 },
			["Pisch|arugal-au"] = { 13, 3, 36, 864 },
			["Sifus|pagle"] = { 13, 3, 75, 764 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 1330 },
			["Fingrplay|raden"] = { 0, 14, 0, 1138 },
			["Ecafkcufhi|raden"] = { 6, 7, 19, 1193 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 1198 },
			["Roach|raden"] = { 6, 6, 26, 1259 },
			["Sandbunny|pagle"] = { 7, 5, 14, 1198 },
			["Ðmac|immerseus"] = { 5, 6, -6, 1086 },
			["Eixilddam|pagle"] = { 6, 5, 31, 1383 },
			["Fctry|raden"] = { 5, 6, -34, 1140 },
			["Firephantom|immerseus"] = { 0, 11, -33, 1034 },
			["Horniaf|pagle"] = { 5, 6, -16, 1096 },
			["Gooseus|pagle"] = { 8, 2, 26, 603 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 912 },
			["Teatable|raden"] = { 8, 2, -39, 1403 },
			["Tharealnerds|pagle"] = { 8, 2, 33, 228 },
			["Blinnker|pagle"] = { 5, 4, -4, 1422 },
			["Killstrike|immerseus"] = { 5, 4, 33, 1257 },
			["Tamerak|raden"] = { 5, 4, 3, 44 },
			["Jujubeanz|raden"] = { 3, 5, -9, 1388 },
			["Sponsor|raden"] = { 8, 0, 51, 1209 },
			["ßxß|raden"] = { 8, 0, 28, 1124 },
			["Youcutebb|raden"] = { 8, 0, 64, 1214 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 1256 },
			["Gigasimpx|pagle"] = { 0, 7, -58, 1409 },
			["Mossrt|raden"] = { 6, 0, 50, 1318 },
			["Nilio|raden"] = { 5, 1, 65, 1418 },
			["Sanachikito|pagle"] = { 5, 1, 76, 1304 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 1304 },
			["Hifukface|raden"] = { 0, 5, -41, 1409 },
			["Larvá|raden"] = { 5, 0, 19, 1124 },
			["Euspy|raden"] = { 4, 0, 90, 9 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1369 },
			["Annatorius|pagle"] = { 2, 1, 18, 1344 },
			["Blankisa|raden"] = { 2, 1, 1, 1316 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 1344 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 229 },
			["Fingerplay|raden"] = { 2, 1, -3, 1121 },
			["Jhazito|pagle"] = { 2, 1, 32, 1304 },
			["Miposhká|raden"] = { 3, 0, 7, 1124 },
			["Wongers|raden"] = { 1, 2, 0, 1304 },
			["Drgewch|raden"] = { 1, 1, 3, 1280 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 909 },
			["Qtx|raden"] = { 1, 1, 2, 1280 },
			["Sashastorm|pagle"] = { 0, 2, -2, 764 },
			["Artlight|nazgrim"] = { 0, 1, -16, 944 },
			["Blaine|raden"] = { 0, 1, 0, 996 },
			["Dabddaddy|raden"] = { 1, 0, 16, 44 },
			["Dankorbs|pagle"] = { 0, 1, -15, 53 },
			["Garnaby|pagle"] = { 0, 1, -1, 1304 },
			["Lôukî|pagle"] = { 0, 1, -3, 278 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 49 },
			["Mwgødx|raden"] = { 1, 0, 3, 1116 },
			["Reckula|raden"] = { 0, 1, -10, 1396 },
			["Scorchx|pagle"] = { 0, 1, -2, 1318 },
			["Slumplord|raden"] = { 0, 1, -9, 1352 },
			["Smokinweedle|raden"] = { 0, 1, -10, 1401 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 944 },
		},
	},
}

