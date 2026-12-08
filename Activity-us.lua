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
	built = 1796698788,
	builtText = "2026-12-07 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Guanyîn|raden"] = { 3, 5, -38, 19 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 18 },
			["Theweave|raden"] = { 3, 0, 20, 18 },
			["Glinna|raden"] = { 1, 1, 9, 21 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guanyîn|raden"] = { 3, 5, -38, 19 },
			["Savvy|immerseus"] = { 3, 2, 26, 84 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 18 },
			["Radendznuts|raden"] = { 2, 1, -7, 76 },
			["Theweave|raden"] = { 3, 0, 20, 18 },
			["Whisper|raden"] = { 2, 1, 46, 165 },
			["Glinna|raden"] = { 1, 1, 9, 21 },
			["Heydrew|raden"] = { 0, 2, 0, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guanyîn|raden"] = { 3, 5, -38, 19 },
			["Maddlexie|pagle"] = { 2, 3, 7, 181 },
			["Savvy|immerseus"] = { 3, 2, 26, 84 },
			["Slumpfoo|raden"] = { 2, 3, -10, 197 },
			["Thughero|raden"] = { 4, 0, 16, 345 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 18 },
			["Radendznuts|raden"] = { 2, 1, -7, 76 },
			["Theweave|raden"] = { 3, 0, 20, 18 },
			["Whisper|raden"] = { 2, 1, 46, 165 },
			["Euspy|raden"] = { 2, 0, 41, 238 },
			["Glinna|raden"] = { 1, 1, 9, 21 },
			["Heydrew|raden"] = { 0, 2, 0, 165 },
			["Protmain|raden"] = { 0, 2, -30, 235 },
			["Scarykitty|raden"] = { 2, 0, 6, 236 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 345 },
			["Guanyîn|raden"] = { 3, 5, -38, 19 },
			["Møonxz|raden"] = { 1, 5, -7, 454 },
			["Maddlexie|pagle"] = { 2, 3, 7, 181 },
			["Sashastorm|pagle"] = { 2, 3, 13, 474 },
			["Savvy|immerseus"] = { 3, 2, 26, 84 },
			["Slumpfoo|raden"] = { 2, 3, -10, 197 },
			["Mmoöppmmægee|raden"] = { 3, 0, 25, 18 },
			["Radendznuts|raden"] = { 2, 1, -7, 76 },
			["Survivorzx|raden"] = { 3, 0, 10, 482 },
			["Theweave|raden"] = { 3, 0, 20, 18 },
			["Whisper|raden"] = { 2, 1, 46, 165 },
			["Euspy|raden"] = { 2, 0, 41, 238 },
			["Glinna|raden"] = { 1, 1, 9, 21 },
			["Heydrew|raden"] = { 0, 2, 0, 165 },
			["Jung|immerseus"] = { 1, 1, 13, 463 },
			["Protmain|raden"] = { 0, 2, -30, 235 },
			["Scarykitty|raden"] = { 2, 0, 6, 236 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 1098 },
			["Stealurgirl|raden"] = { 15, 8, -3, 1086 },
			["Guanyîn|raden"] = { 9, 7, 1, 19 },
			["Møonxz|raden"] = { 5, 8, 10, 454 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 1013 },
			["Thughero|raden"] = { 12, 0, 29, 345 },
			["Codiplay|pagle"] = { 4, 7, -6, 1041 },
			["Prettigood|raden"] = { 9, 2, 48, 1430 },
			["Radendznuts|raden"] = { 8, 3, 41, 76 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1430 },
			["Sashastorm|pagle"] = { 4, 6, 8, 474 },
			["Mmoöppmmægee|raden"] = { 6, 3, 5, 18 },
			["Statt|arugal-au"] = { 2, 7, -30, 1245 },
			["Dankorbs|pagle"] = { 2, 6, -9, 1314 },
			["Jujubeanz|raden"] = { 0, 8, -69, 1164 },
			["Statticmw|arugal-au"] = { 0, 8, -55, 1163 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 1358 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 1361 },
			["Daddypompum|raden"] = { 4, 2, 77, 1363 },
			["Spongeboby|pagle"] = { 4, 2, 8, 1362 },
			["Sponsor|raden"] = { 6, 0, 43, 1288 },
			["Verdex|raden"] = { 3, 3, -2, 1065 },
			["Youcutebb|raden"] = { 6, 0, 48, 1288 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 885 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 885 },
			["Maddlexie|pagle"] = { 2, 3, 7, 181 },
			["Møønzx|galakras"] = { 4, 1, -9, 1220 },
			["Savvy|immerseus"] = { 3, 2, 26, 84 },
			["Slumpfoo|raden"] = { 2, 3, -10, 197 },
			["Smokinweedle|raden"] = { 4, 1, 24, 1023 },
			["Trapfiendx|raden"] = { 4, 1, 26, 1393 },
			["Apechamp|raden"] = { 1, 3, -16, 1439 },
			["Hifukface|raden"] = { 1, 3, -11, 1439 },
			["Ohmsnothing|galakras"] = { 4, 0, 46, 1425 },
			["Fatguccimane|raden"] = { 0, 3, 0, 1394 },
			["Fingérplay|galakras"] = { 0, 3, -8, 1245 },
			["Iemon|raden"] = { 0, 3, -16, 1245 },
			["Mikaylaa|raden"] = { 3, 0, 36, 1409 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1425 },
			["Survivorzx|raden"] = { 3, 0, 10, 482 },
			["Theweave|raden"] = { 3, 0, 20, 18 },
			["Whisper|raden"] = { 2, 1, 46, 165 },
			["Dankenbrew|lei-shen"] = { 1, 1, 3, 1425 },
			["Euspy|raden"] = { 2, 0, 41, 238 },
			["Glinna|raden"] = { 1, 1, 9, 21 },
			["Heydrew|raden"] = { 0, 2, 0, 165 },
			["Jung|immerseus"] = { 1, 1, 13, 463 },
			["Protmain|raden"] = { 0, 2, -30, 235 },
			["Scarykitty|raden"] = { 2, 0, 6, 236 },
			["Bigf|arugal-au"] = { 1, 0, 19, 1013 },
			["Gloryboi|pagle"] = { 1, 0, 17, 1065 },
			["Lìt|pagle"] = { 0, 1, -8, 1378 },
			["Trapaholic|raden"] = { 0, 1, -2, 1028 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 1065 },
		},
	},
}

