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
	built = 1796677188,
	builtText = "2026-12-07 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Thughero|raden"] = { 8, 0, 13, 165 },
			["Møonxz|raden"] = { 1, 5, -7, 94 },
			["Sashastorm|pagle"] = { 2, 3, 13, 114 },
			["Survivorzx|raden"] = { 3, 0, 10, 122 },
			["Jung|immerseus"] = { 1, 1, 13, 103 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 8, 0, 13, 165 },
			["Møonxz|raden"] = { 1, 5, -7, 94 },
			["Sashastorm|pagle"] = { 2, 3, 13, 114 },
			["Survivorzx|raden"] = { 3, 0, 10, 122 },
			["Jung|immerseus"] = { 1, 1, 13, 103 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Codiplay|pagle"] = { 4, 7, -6, 681 },
			["Mòónfirebeam|raden"] = { 5, 6, 16, 653 },
			["Thughero|raden"] = { 8, 0, 13, 165 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 705 },
			["Møonxz|raden"] = { 1, 5, -7, 94 },
			["Verdex|raden"] = { 3, 3, -2, 705 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 525 },
			["Sashastorm|pagle"] = { 2, 3, 13, 114 },
			["Smokinweedle|raden"] = { 4, 1, 24, 663 },
			["Survivorzx|raden"] = { 3, 0, 10, 122 },
			["Jung|immerseus"] = { 1, 1, 13, 103 },
			["Bigf|arugal-au"] = { 1, 0, 19, 653 },
			["Gloryboi|pagle"] = { 1, 0, 17, 705 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 525 },
			["Trapaholic|raden"] = { 0, 1, -2, 668 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 738 },
			["Stealurgirl|raden"] = { 15, 8, -3, 726 },
			["Pablosanchez|raden"] = { 8, 8, 11, 1105 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1120 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 1065 },
			["Gelonad|raden"] = { 5, 8, 58, 1096 },
			["Møonxz|raden"] = { 5, 8, 10, 94 },
			["Møønzx|galakras"] = { 11, 2, 1, 860 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 653 },
			["Codiplay|pagle"] = { 4, 7, -6, 681 },
			["Prettigood|raden"] = { 9, 2, 48, 1070 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1070 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 803 },
			["Sashastorm|pagle"] = { 4, 6, 8, 114 },
			["Thughero|raden"] = { 10, 0, 19, 165 },
			["Statt|arugal-au"] = { 2, 7, -30, 885 },
			["Dankorbs|pagle"] = { 2, 6, -9, 954 },
			["Guanyîn|raden"] = { 6, 2, 39, 888 },
			["Jujubeanz|raden"] = { 0, 8, -69, 804 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 1065 },
			["Radendznuts|raden"] = { 6, 2, 48, 885 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 998 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 1001 },
			["Tamerak|raden"] = { 1, 6, -50, 1089 },
			["Daddypompum|raden"] = { 4, 2, 77, 1003 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 705 },
			["Pinguisulina|galakras"] = { 5, 1, 25, 1309 },
			["Spongeboby|pagle"] = { 4, 2, 8, 1002 },
			["Sponsor|raden"] = { 6, 0, 43, 928 },
			["Verdex|raden"] = { 3, 3, -2, 705 },
			["Youcutebb|raden"] = { 6, 0, 48, 928 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 525 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 525 },
			["Mikaylaa|raden"] = { 4, 1, 33, 1049 },
			["Slumplord|raden"] = { 1, 4, -26, 1107 },
			["Smokinweedle|raden"] = { 4, 1, 24, 663 },
			["Trapfiendx|raden"] = { 4, 1, 26, 1033 },
			["Apechamp|raden"] = { 1, 3, -16, 1079 },
			["Hifukface|raden"] = { 1, 3, -11, 1079 },
			["Cconsequence|raden"] = { 3, 0, 21, 1374 },
			["Fatguccimane|raden"] = { 0, 3, 0, 1034 },
			["Fingérplay|galakras"] = { 0, 3, -8, 885 },
			["Iemon|raden"] = { 0, 3, -16, 885 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1250 },
			["Nikotina|galakras"] = { 1, 2, 0, 1396 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1065 },
			["Rëyy|raden"] = { 3, 0, 33, 1147 },
			["Survivorzx|raden"] = { 3, 0, 10, 122 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1197 },
			["Crepes|pagle"] = { 1, 1, -8, 1363 },
			["Glitcho|immerseus"] = { 1, 1, -7, 1387 },
			["Jung|immerseus"] = { 1, 1, 13, 103 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1245 },
			["Bigf|arugal-au"] = { 1, 0, 19, 653 },
			["Gloryboi|pagle"] = { 1, 0, 17, 705 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1122 },
			["Jonal|lei-shen"] = { 1, 0, 9, 1284 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1123 },
			["Lìt|pagle"] = { 0, 1, -8, 1018 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1361 },
			["Trapaholic|raden"] = { 0, 1, -2, 668 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 705 },
		},
	},
}

