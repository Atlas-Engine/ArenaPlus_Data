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
	built = 1796691589,
	builtText = "2026-12-07 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Whisper|raden"] = { 2, 1, 46, 45 },
			["Heydrew|raden"] = { 0, 2, 0, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 2, 3, 7, 61 },
			["Slumpfoo|raden"] = { 2, 3, -10, 77 },
			["Whisper|raden"] = { 2, 1, 46, 45 },
			["Euspy|raden"] = { 2, 0, 41, 118 },
			["Heydrew|raden"] = { 0, 2, 0, 45 },
			["Protmain|raden"] = { 0, 2, -30, 115 },
			["Scarykitty|raden"] = { 2, 0, 6, 116 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 2, 3, 7, 61 },
			["Sashastorm|pagle"] = { 2, 3, 13, 354 },
			["Slumpfoo|raden"] = { 2, 3, -10, 77 },
			["Thughero|raden"] = { 4, 0, 16, 225 },
			["Whisper|raden"] = { 2, 1, 46, 45 },
			["Euspy|raden"] = { 2, 0, 41, 118 },
			["Heydrew|raden"] = { 0, 2, 0, 45 },
			["Jung|immerseus"] = { 1, 1, 13, 343 },
			["Protmain|raden"] = { 0, 2, -30, 115 },
			["Scarykitty|raden"] = { 2, 0, 6, 116 },
			["Møonxz|raden"] = { 1, 0, 10, 334 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 225 },
			["Møonxz|raden"] = { 1, 5, -7, 334 },
			["Maddlexie|pagle"] = { 2, 3, 7, 61 },
			["Sashastorm|pagle"] = { 2, 3, 13, 354 },
			["Slumpfoo|raden"] = { 2, 3, -10, 77 },
			["Survivorzx|raden"] = { 3, 0, 10, 362 },
			["Whisper|raden"] = { 2, 1, 46, 45 },
			["Euspy|raden"] = { 2, 0, 41, 118 },
			["Heydrew|raden"] = { 0, 2, 0, 45 },
			["Jung|immerseus"] = { 1, 1, 13, 343 },
			["Protmain|raden"] = { 0, 2, -30, 115 },
			["Scarykitty|raden"] = { 2, 0, 6, 116 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 978 },
			["Stealurgirl|raden"] = { 15, 8, -3, 966 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1360 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 1305 },
			["Gelonad|raden"] = { 5, 8, 58, 1336 },
			["Møonxz|raden"] = { 5, 8, 10, 334 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 893 },
			["Thughero|raden"] = { 12, 0, 29, 225 },
			["Codiplay|pagle"] = { 4, 7, -6, 921 },
			["Prettigood|raden"] = { 9, 2, 48, 1310 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1310 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 1043 },
			["Pablosanchez|raden"] = { 5, 5, 20, 1345 },
			["Sashastorm|pagle"] = { 4, 6, 8, 354 },
			["Statt|arugal-au"] = { 2, 7, -30, 1125 },
			["Dankorbs|pagle"] = { 2, 6, -9, 1194 },
			["Guanyîn|raden"] = { 6, 2, 39, 1128 },
			["Jujubeanz|raden"] = { 0, 8, -69, 1044 },
			["Radendznuts|raden"] = { 6, 2, 48, 1125 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 1238 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 1241 },
			["Daddypompum|raden"] = { 4, 2, 77, 1243 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 945 },
			["Møønzx|galakras"] = { 5, 1, -7, 1100 },
			["Spongeboby|pagle"] = { 4, 2, 8, 1242 },
			["Sponsor|raden"] = { 6, 0, 43, 1168 },
			["Verdex|raden"] = { 3, 3, -2, 945 },
			["Youcutebb|raden"] = { 6, 0, 48, 1168 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 765 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 765 },
			["Maddlexie|pagle"] = { 2, 3, 7, 61 },
			["Mikaylaa|raden"] = { 4, 1, 33, 1289 },
			["Ohmsnothing|galakras"] = { 5, 0, 60, 1305 },
			["Slumpfoo|raden"] = { 2, 3, -10, 77 },
			["Slumplord|raden"] = { 1, 4, -26, 1347 },
			["Smokinweedle|raden"] = { 4, 1, 24, 903 },
			["Trapfiendx|raden"] = { 4, 1, 26, 1273 },
			["Apechamp|raden"] = { 1, 3, -16, 1319 },
			["Hifukface|raden"] = { 1, 3, -11, 1319 },
			["Tamerak|raden"] = { 0, 4, -35, 1329 },
			["Fatguccimane|raden"] = { 0, 3, 0, 1274 },
			["Fingérplay|galakras"] = { 0, 3, -8, 1125 },
			["Iemon|raden"] = { 0, 3, -16, 1125 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1305 },
			["Rëyy|raden"] = { 3, 0, 33, 1387 },
			["Survivorzx|raden"] = { 3, 0, 10, 362 },
			["Whisper|raden"] = { 2, 1, 46, 45 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1437 },
			["Euspy|raden"] = { 2, 0, 41, 118 },
			["Heydrew|raden"] = { 0, 2, 0, 45 },
			["Jung|immerseus"] = { 1, 1, 13, 343 },
			["Protmain|raden"] = { 0, 2, -30, 115 },
			["Scarykitty|raden"] = { 2, 0, 6, 116 },
			["Bigf|arugal-au"] = { 1, 0, 19, 893 },
			["Gloryboi|pagle"] = { 1, 0, 17, 945 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1362 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1363 },
			["Lìt|pagle"] = { 0, 1, -8, 1258 },
			["Trapaholic|raden"] = { 0, 1, -2, 908 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 945 },
		},
	},
}

