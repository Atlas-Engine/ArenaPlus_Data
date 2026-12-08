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
	built = 1796687990,
	builtText = "2026-12-07 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Slumpfoo|raden"] = { 2, 3, -10, 17 },
			["Euspy|raden"] = { 2, 0, 41, 58 },
			["Protmain|raden"] = { 0, 2, -30, 55 },
			["Scarykitty|raden"] = { 2, 0, 6, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Slumpfoo|raden"] = { 2, 3, -10, 17 },
			["Thughero|raden"] = { 4, 0, 16, 165 },
			["Euspy|raden"] = { 2, 0, 41, 58 },
			["Protmain|raden"] = { 0, 2, -30, 55 },
			["Scarykitty|raden"] = { 2, 0, 6, 56 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 165 },
			["Møonxz|raden"] = { 1, 5, -7, 274 },
			["Sashastorm|pagle"] = { 2, 3, 13, 294 },
			["Slumpfoo|raden"] = { 2, 3, -10, 17 },
			["Survivorzx|raden"] = { 3, 0, 10, 302 },
			["Euspy|raden"] = { 2, 0, 41, 58 },
			["Jung|immerseus"] = { 1, 1, 13, 284 },
			["Protmain|raden"] = { 0, 2, -30, 55 },
			["Scarykitty|raden"] = { 2, 0, 6, 56 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 165 },
			["Møonxz|raden"] = { 1, 5, -7, 274 },
			["Sashastorm|pagle"] = { 2, 3, 13, 294 },
			["Slumpfoo|raden"] = { 2, 3, -10, 17 },
			["Fatmanscoop|raden"] = { 3, 1, 7, 705 },
			["Survivorzx|raden"] = { 3, 0, 10, 302 },
			["Euspy|raden"] = { 2, 0, 41, 58 },
			["Jung|immerseus"] = { 1, 1, 13, 284 },
			["Protmain|raden"] = { 0, 2, -30, 55 },
			["Scarykitty|raden"] = { 2, 0, 6, 56 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 918 },
			["Stealurgirl|raden"] = { 15, 8, -3, 906 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1300 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 1245 },
			["Gelonad|raden"] = { 5, 8, 58, 1276 },
			["Møonxz|raden"] = { 5, 8, 10, 274 },
			["Pablosanchez|raden"] = { 5, 8, -8, 1285 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 833 },
			["Thughero|raden"] = { 12, 0, 29, 165 },
			["Codiplay|pagle"] = { 4, 7, -6, 861 },
			["Prettigood|raden"] = { 9, 2, 48, 1250 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1250 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 983 },
			["Sashastorm|pagle"] = { 4, 6, 8, 294 },
			["Møønzx|galakras"] = { 8, 1, 1, 1040 },
			["Statt|arugal-au"] = { 2, 7, -30, 1065 },
			["Dankorbs|pagle"] = { 2, 6, -9, 1134 },
			["Guanyîn|raden"] = { 6, 2, 39, 1068 },
			["Jujubeanz|raden"] = { 0, 8, -69, 984 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 1245 },
			["Radendznuts|raden"] = { 6, 2, 48, 1065 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 1178 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 1181 },
			["Tamerak|raden"] = { 1, 6, -50, 1269 },
			["Daddypompum|raden"] = { 4, 2, 77, 1183 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 885 },
			["Spongeboby|pagle"] = { 4, 2, 8, 1182 },
			["Sponsor|raden"] = { 6, 0, 43, 1108 },
			["Verdex|raden"] = { 3, 3, -2, 885 },
			["Youcutebb|raden"] = { 6, 0, 48, 1108 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 705 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 705 },
			["Mikaylaa|raden"] = { 4, 1, 33, 1229 },
			["Slumpfoo|raden"] = { 2, 3, -10, 17 },
			["Slumplord|raden"] = { 1, 4, -26, 1287 },
			["Smokinweedle|raden"] = { 4, 1, 24, 843 },
			["Trapfiendx|raden"] = { 4, 1, 26, 1213 },
			["Apechamp|raden"] = { 1, 3, -16, 1259 },
			["Hifukface|raden"] = { 1, 3, -11, 1259 },
			["Fatguccimane|raden"] = { 0, 3, 0, 1214 },
			["Fingérplay|galakras"] = { 0, 3, -8, 1065 },
			["Iemon|raden"] = { 0, 3, -16, 1065 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1430 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1245 },
			["Rëyy|raden"] = { 3, 0, 33, 1327 },
			["Survivorzx|raden"] = { 3, 0, 10, 302 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1377 },
			["Euspy|raden"] = { 2, 0, 41, 58 },
			["Jung|immerseus"] = { 1, 1, 13, 284 },
			["Protmain|raden"] = { 0, 2, -30, 55 },
			["Scarykitty|raden"] = { 2, 0, 6, 56 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1425 },
			["Bigf|arugal-au"] = { 1, 0, 19, 833 },
			["Gloryboi|pagle"] = { 1, 0, 17, 885 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1302 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1303 },
			["Lìt|pagle"] = { 0, 1, -8, 1198 },
			["Trapaholic|raden"] = { 0, 1, -2, 848 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 885 },
		},
	},
}

