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
	built = 1796695188,
	builtText = "2026-12-07 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Savvy|immerseus"] = { 3, 2, 26, 24 },
			["Radendznuts|raden"] = { 2, 1, -7, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 2, 3, 7, 121 },
			["Savvy|immerseus"] = { 3, 2, 26, 24 },
			["Slumpfoo|raden"] = { 2, 3, -10, 137 },
			["Radendznuts|raden"] = { 2, 1, -7, 16 },
			["Whisper|raden"] = { 2, 1, 46, 105 },
			["Euspy|raden"] = { 2, 0, 41, 178 },
			["Heydrew|raden"] = { 0, 2, 0, 105 },
			["Protmain|raden"] = { 0, 2, -30, 175 },
			["Scarykitty|raden"] = { 2, 0, 6, 176 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 2, 3, 7, 121 },
			["Savvy|immerseus"] = { 3, 2, 26, 24 },
			["Slumpfoo|raden"] = { 2, 3, -10, 137 },
			["Thughero|raden"] = { 4, 0, 16, 285 },
			["Radendznuts|raden"] = { 2, 1, -7, 16 },
			["Whisper|raden"] = { 2, 1, 46, 105 },
			["Euspy|raden"] = { 2, 0, 41, 178 },
			["Heydrew|raden"] = { 0, 2, 0, 105 },
			["Protmain|raden"] = { 0, 2, -30, 175 },
			["Scarykitty|raden"] = { 2, 0, 6, 176 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 285 },
			["Møonxz|raden"] = { 1, 5, -7, 394 },
			["Maddlexie|pagle"] = { 2, 3, 7, 121 },
			["Sashastorm|pagle"] = { 2, 3, 13, 414 },
			["Savvy|immerseus"] = { 3, 2, 26, 24 },
			["Slumpfoo|raden"] = { 2, 3, -10, 137 },
			["Radendznuts|raden"] = { 2, 1, -7, 16 },
			["Survivorzx|raden"] = { 3, 0, 10, 422 },
			["Whisper|raden"] = { 2, 1, 46, 105 },
			["Euspy|raden"] = { 2, 0, 41, 178 },
			["Heydrew|raden"] = { 0, 2, 0, 105 },
			["Jung|immerseus"] = { 1, 1, 13, 403 },
			["Protmain|raden"] = { 0, 2, -30, 175 },
			["Scarykitty|raden"] = { 2, 0, 6, 176 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 1038 },
			["Stealurgirl|raden"] = { 15, 8, -3, 1026 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1420 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 1365 },
			["Gelonad|raden"] = { 5, 8, 58, 1396 },
			["Møonxz|raden"] = { 5, 8, 10, 394 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 953 },
			["Thughero|raden"] = { 12, 0, 29, 285 },
			["Codiplay|pagle"] = { 4, 7, -6, 981 },
			["Prettigood|raden"] = { 9, 2, 48, 1370 },
			["Radendznuts|raden"] = { 8, 3, 41, 16 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1370 },
			["Pablosanchez|raden"] = { 5, 5, 20, 1405 },
			["Sashastorm|pagle"] = { 4, 6, 8, 414 },
			["Statt|arugal-au"] = { 2, 7, -30, 1185 },
			["Dankorbs|pagle"] = { 2, 6, -9, 1254 },
			["Guanyîn|raden"] = { 6, 2, 39, 1188 },
			["Jujubeanz|raden"] = { 0, 8, -69, 1104 },
			["Statticmw|arugal-au"] = { 0, 8, -55, 1103 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 1298 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 1301 },
			["Daddypompum|raden"] = { 4, 2, 77, 1303 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 1005 },
			["Spongeboby|pagle"] = { 4, 2, 8, 1302 },
			["Sponsor|raden"] = { 6, 0, 43, 1228 },
			["Verdex|raden"] = { 3, 3, -2, 1005 },
			["Youcutebb|raden"] = { 6, 0, 48, 1228 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 825 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 825 },
			["Maddlexie|pagle"] = { 2, 3, 7, 121 },
			["Mikaylaa|raden"] = { 4, 1, 33, 1349 },
			["Møønzx|galakras"] = { 4, 1, -9, 1160 },
			["Savvy|immerseus"] = { 3, 2, 26, 24 },
			["Slumpfoo|raden"] = { 2, 3, -10, 137 },
			["Slumplord|raden"] = { 1, 4, -26, 1407 },
			["Smokinweedle|raden"] = { 4, 1, 24, 963 },
			["Trapfiendx|raden"] = { 4, 1, 26, 1333 },
			["Apechamp|raden"] = { 1, 3, -16, 1379 },
			["Hifukface|raden"] = { 1, 3, -11, 1379 },
			["Ohmsnothing|galakras"] = { 4, 0, 46, 1365 },
			["Tamerak|raden"] = { 0, 4, -35, 1389 },
			["Fatguccimane|raden"] = { 0, 3, 0, 1334 },
			["Fingérplay|galakras"] = { 0, 3, -8, 1185 },
			["Iemon|raden"] = { 0, 3, -16, 1185 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1365 },
			["Survivorzx|raden"] = { 3, 0, 10, 422 },
			["Whisper|raden"] = { 2, 1, 46, 105 },
			["Euspy|raden"] = { 2, 0, 41, 178 },
			["Heydrew|raden"] = { 0, 2, 0, 105 },
			["Jung|immerseus"] = { 1, 1, 13, 403 },
			["Protmain|raden"] = { 0, 2, -30, 175 },
			["Scarykitty|raden"] = { 2, 0, 6, 176 },
			["Bigf|arugal-au"] = { 1, 0, 19, 953 },
			["Gloryboi|pagle"] = { 1, 0, 17, 1005 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1422 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1423 },
			["Lìt|pagle"] = { 0, 1, -8, 1318 },
			["Trapaholic|raden"] = { 0, 1, -2, 968 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 1005 },
		},
	},
}

