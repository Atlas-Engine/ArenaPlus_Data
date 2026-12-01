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
	built = 1796090396,
	builtText = "2026-11-30 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dabddaddy|raden"] = { 0, 5, -29, 52 },
			["Plumxo|raden"] = { 2, 0, 20, 34 },
			["Terentino|raden"] = { 2, 0, 36, 17 },
			["Electabuzz|raden"] = { 1, 0, 8, 12 },
			["Hifvckface|raden"] = { 1, 0, 7, 54 },
			["Imperïa|pagle"] = { 1, 0, 10, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dabddaddy|raden"] = { 1, 5, -13, 52 },
			["Euspy|raden"] = { 4, 0, 90, 69 },
			["Plumxo|raden"] = { 2, 0, 20, 34 },
			["Terentino|raden"] = { 2, 0, 36, 17 },
			["Dankorbs|pagle"] = { 0, 1, -15, 113 },
			["Electabuzz|raden"] = { 1, 0, 8, 12 },
			["Hifvckface|raden"] = { 1, 0, 7, 54 },
			["Imperïa|pagle"] = { 1, 0, 10, 38 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 109 },
			["Tamerak|raden"] = { 0, 1, -17, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dabddaddy|raden"] = { 1, 5, -13, 52 },
			["Euspy|raden"] = { 4, 0, 90, 69 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 289 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 289 },
			["Plumxo|raden"] = { 2, 0, 20, 34 },
			["Terentino|raden"] = { 2, 0, 36, 17 },
			["Dankorbs|pagle"] = { 0, 1, -15, 113 },
			["Electabuzz|raden"] = { 1, 0, 8, 12 },
			["Fabermors|pagle"] = { 0, 1, -5, 284 },
			["Hifvckface|raden"] = { 1, 0, 7, 54 },
			["Imperïa|pagle"] = { 1, 0, 10, 38 },
			["Lôukî|pagle"] = { 0, 1, -3, 338 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 109 },
			["Tamerak|raden"] = { 0, 1, -17, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 20, 4, 81, 644 },
			["Antartik|lei-shen"] = { 16, 0, 56, 653 },
			["Møønzx|galakras"] = { 4, 12, -81, 650 },
			["Gooseus|pagle"] = { 8, 2, 26, 663 },
			["Dabddaddy|raden"] = { 1, 5, -13, 52 },
			["Euspy|raden"] = { 4, 0, 90, 69 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 289 },
			["Tharealnerds|pagle"] = { 3, 0, 14, 289 },
			["Plumxo|raden"] = { 2, 0, 20, 34 },
			["Terentino|raden"] = { 2, 0, 36, 17 },
			["Dankorbs|pagle"] = { 0, 1, -15, 113 },
			["Electabuzz|raden"] = { 1, 0, 8, 12 },
			["Fabermors|pagle"] = { 0, 1, -5, 284 },
			["Hifvckface|raden"] = { 1, 0, 7, 54 },
			["Imperïa|pagle"] = { 1, 0, 10, 38 },
			["Lôukî|pagle"] = { 0, 1, -3, 338 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 109 },
			["Tamerak|raden"] = { 0, 1, -17, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Thughero|raden"] = { 32, 25, 241, 644 },
			["Atreyuz|galakras"] = { 18, 26, -108, 1149 },
			["Dankenbrew|lei-shen"] = { 18, 26, -114, 1146 },
			["Äñtòñçhígûrh|raden"] = { 22, 21, -52, 1030 },
			["Virtuoso|raden"] = { 22, 21, -52, 1030 },
			["Nebuboom|nazgrim"] = { 11, 21, -78, 1014 },
			["Pablosanchez|raden"] = { 15, 12, 56, 1135 },
			["Rëyy|raden"] = { 9, 13, -11, 1184 },
			["Guanyîn|raden"] = { 12, 7, 24, 1153 },
			["Radendznuts|raden"] = { 12, 7, 38, 1149 },
			["Electabuzz|raden"] = { 10, 8, 80, 12 },
			["Ezfist|immerseus"] = { 6, 12, -70, 933 },
			["Gelonad|raden"] = { 10, 7, 185, 1136 },
			["Jimcramer|raden"] = { 9, 8, -45, 1004 },
			["Møønzx|galakras"] = { 5, 12, -78, 650 },
			["Aleves|pagle"] = { 13, 3, 280, 1102 },
			["Antartik|lei-shen"] = { 16, 0, 56, 653 },
			["Fabermors|pagle"] = { 2, 14, -68, 284 },
			["Pisch|arugal-au"] = { 13, 3, 36, 924 },
			["Sifus|pagle"] = { 13, 3, 75, 824 },
			["Aronuti|lei-shen"] = { 3, 11, -32, 1390 },
			["Fingrplay|raden"] = { 0, 14, 0, 1198 },
			["Bluntsntits|pagle"] = { 7, 5, 26, 1259 },
			["Ecafkcufhi|raden"] = { 6, 6, 26, 1253 },
			["Roach|raden"] = { 6, 6, 26, 1319 },
			["Sandbunny|pagle"] = { 7, 5, 14, 1258 },
			["Ðmac|immerseus"] = { 5, 6, -6, 1146 },
			["Fctry|raden"] = { 5, 6, -34, 1200 },
			["Firephantom|immerseus"] = { 0, 11, -33, 1094 },
			["Horniaf|pagle"] = { 5, 6, -16, 1156 },
			["Gooseus|pagle"] = { 8, 2, 26, 663 },
			["Statticmw|arugal-au"] = { 7, 3, 51, 972 },
			["Tharealnerds|pagle"] = { 8, 2, 33, 289 },
			["Killstrike|immerseus"] = { 5, 4, 33, 1317 },
			["Tamerak|raden"] = { 5, 4, 3, 104 },
			["Sponsor|raden"] = { 8, 0, 51, 1269 },
			["ßxß|raden"] = { 8, 0, 28, 1184 },
			["Youcutebb|raden"] = { 8, 0, 64, 1274 },
			["Daburghcuz|pagle"] = { 3, 4, -24, 1316 },
			["Dabddaddy|raden"] = { 1, 5, -13, 52 },
			["Mossrt|raden"] = { 6, 0, 50, 1378 },
			["Sanachikito|pagle"] = { 5, 1, 76, 1364 },
			["Destructorr|lei-shen"] = { 2, 3, 6, 1364 },
			["Larvá|raden"] = { 5, 0, 19, 1184 },
			["Euspy|raden"] = { 4, 0, 90, 69 },
			["Zmoke|lei-shen"] = { 0, 4, -23, 1429 },
			["Annatorius|pagle"] = { 2, 1, 18, 1404 },
			["Blankisa|raden"] = { 2, 1, 1, 1376 },
			["Coxãoduro|pagle"] = { 2, 1, 10, 1404 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 289 },
			["Fingerplay|raden"] = { 2, 1, -3, 1181 },
			["Jhazito|pagle"] = { 2, 1, 32, 1364 },
			["Miposhká|raden"] = { 3, 0, 7, 1184 },
			["Wongers|raden"] = { 1, 2, 0, 1364 },
			["Drgewch|raden"] = { 1, 1, 3, 1340 },
			["Nebupeach|nazgrim"] = { 2, 0, 20, 969 },
			["Plumxo|raden"] = { 2, 0, 20, 34 },
			["Qtx|raden"] = { 1, 1, 2, 1340 },
			["Sashastorm|pagle"] = { 0, 2, -2, 824 },
			["Terentino|raden"] = { 2, 0, 36, 17 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1004 },
			["Blaine|raden"] = { 0, 1, 0, 1056 },
			["Dankorbs|pagle"] = { 0, 1, -15, 113 },
			["Garnaby|pagle"] = { 0, 1, -1, 1364 },
			["Hifvckface|raden"] = { 1, 0, 7, 54 },
			["Imperïa|pagle"] = { 1, 0, 10, 38 },
			["Lôukî|pagle"] = { 0, 1, -3, 338 },
			["Mòónfirebeam|raden"] = { 1, 0, 12, 109 },
			["Mwgødx|raden"] = { 1, 0, 3, 1176 },
			["Scorchx|pagle"] = { 0, 1, -2, 1378 },
			["Slumplord|raden"] = { 0, 1, -9, 1412 },
			["Soyinfelíz|raden"] = { 1, 0, 2, 1004 },
		},
	},
}

