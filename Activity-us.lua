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
	built = 1796684393,
	builtText = "2026-12-07 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Thughero|raden"] = { 4, 0, 16, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 105 },
			["Møonxz|raden"] = { 1, 5, -7, 214 },
			["Sashastorm|pagle"] = { 2, 3, 13, 234 },
			["Survivorzx|raden"] = { 3, 0, 10, 242 },
			["Jung|immerseus"] = { 1, 1, 13, 224 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 105 },
			["Møonxz|raden"] = { 1, 5, -7, 214 },
			["Sashastorm|pagle"] = { 2, 3, 13, 234 },
			["Fatmanscoop|raden"] = { 3, 1, 7, 645 },
			["Survivorzx|raden"] = { 3, 0, 10, 242 },
			["Jung|immerseus"] = { 1, 1, 13, 224 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 858 },
			["Stealurgirl|raden"] = { 15, 8, -3, 846 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1240 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 1185 },
			["Gelonad|raden"] = { 5, 8, 58, 1216 },
			["Møonxz|raden"] = { 5, 8, 10, 214 },
			["Pablosanchez|raden"] = { 5, 8, -8, 1225 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 773 },
			["Thughero|raden"] = { 12, 0, 29, 105 },
			["Codiplay|pagle"] = { 4, 7, -6, 801 },
			["Prettigood|raden"] = { 9, 2, 48, 1190 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1190 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 923 },
			["Sashastorm|pagle"] = { 4, 6, 8, 234 },
			["Møønzx|galakras"] = { 8, 1, 1, 980 },
			["Statt|arugal-au"] = { 2, 7, -30, 1005 },
			["Dankorbs|pagle"] = { 2, 6, -9, 1074 },
			["Guanyîn|raden"] = { 6, 2, 39, 1009 },
			["Jujubeanz|raden"] = { 0, 8, -69, 924 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 1185 },
			["Radendznuts|raden"] = { 6, 2, 48, 1005 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 1118 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 1121 },
			["Tamerak|raden"] = { 1, 6, -50, 1209 },
			["Daddypompum|raden"] = { 4, 2, 77, 1123 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 825 },
			["Spongeboby|pagle"] = { 4, 2, 8, 1122 },
			["Sponsor|raden"] = { 6, 0, 43, 1048 },
			["Verdex|raden"] = { 3, 3, -2, 825 },
			["Youcutebb|raden"] = { 6, 0, 48, 1048 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 645 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 645 },
			["Mikaylaa|raden"] = { 4, 1, 33, 1169 },
			["Slumplord|raden"] = { 1, 4, -26, 1227 },
			["Smokinweedle|raden"] = { 4, 1, 24, 783 },
			["Trapfiendx|raden"] = { 4, 1, 26, 1153 },
			["Apechamp|raden"] = { 1, 3, -16, 1199 },
			["Hifukface|raden"] = { 1, 3, -11, 1199 },
			["Fatguccimane|raden"] = { 0, 3, 0, 1154 },
			["Fingérplay|galakras"] = { 0, 3, -8, 1005 },
			["Iemon|raden"] = { 0, 3, -16, 1005 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1370 },
			["Pinguisulina|galakras"] = { 3, 0, 18, 1429 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1185 },
			["Rëyy|raden"] = { 3, 0, 33, 1267 },
			["Survivorzx|raden"] = { 3, 0, 10, 242 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1317 },
			["Jung|immerseus"] = { 1, 1, 13, 224 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1365 },
			["Bigf|arugal-au"] = { 1, 0, 19, 773 },
			["Gloryboi|pagle"] = { 1, 0, 17, 825 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1242 },
			["Jonal|lei-shen"] = { 1, 0, 9, 1404 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1243 },
			["Lìt|pagle"] = { 0, 1, -8, 1138 },
			["Trapaholic|raden"] = { 0, 1, -2, 788 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 825 },
		},
	},
}

