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
	built = 1796669989,
	builtText = "2026-12-07 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Thughero|raden"] = { 8, 0, 13, 45 },
			["Møonxz|raden"] = { 0, 5, -17, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Thughero|raden"] = { 8, 0, 13, 45 },
			["Møonxz|raden"] = { 0, 5, -17, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 8, 0, 13, 45 },
			["Møonxz|raden"] = { 0, 5, -17, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 11, 3, 30, 618 },
			["Stealurgirl|raden"] = { 11, 3, 30, 606 },
			["Codiplay|pagle"] = { 4, 7, -6, 561 },
			["Mòónfirebeam|raden"] = { 5, 6, 16, 533 },
			["Jujubeanz|raden"] = { 0, 8, -69, 684 },
			["Statticmw|arugal-au"] = { 0, 8, -55, 683 },
			["Thughero|raden"] = { 8, 0, 13, 45 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 585 },
			["Verdex|raden"] = { 3, 3, -2, 585 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 405 },
			["Møonxz|raden"] = { 0, 5, -17, 45 },
			["Smokinweedle|raden"] = { 4, 1, 24, 543 },
			["Bigf|arugal-au"] = { 1, 0, 19, 533 },
			["Gloryboi|pagle"] = { 1, 0, 17, 585 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 405 },
			["Trapaholic|raden"] = { 0, 1, -2, 548 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 618 },
			["Stealurgirl|raden"] = { 15, 8, -3, 606 },
			["Pablosanchez|raden"] = { 8, 8, 11, 985 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1000 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 945 },
			["Gelonad|raden"] = { 5, 8, 58, 976 },
			["Møønzx|galakras"] = { 11, 2, 1, 740 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 533 },
			["Møonxz|raden"] = { 4, 8, 0, 45 },
			["Codiplay|pagle"] = { 4, 7, -6, 561 },
			["Prettigood|raden"] = { 9, 2, 48, 950 },
			["Stattic|arugal-au"] = { 9, 2, 37, 950 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 683 },
			["Thughero|raden"] = { 10, 0, 19, 45 },
			["Statt|arugal-au"] = { 2, 7, -30, 765 },
			["Dankorbs|pagle"] = { 2, 6, -9, 834 },
			["Guanyîn|raden"] = { 6, 2, 39, 768 },
			["Jujubeanz|raden"] = { 0, 8, -69, 684 },
			["Jung|immerseus"] = { 4, 4, 64, 1345 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 945 },
			["Radendznuts|raden"] = { 6, 2, 48, 765 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 878 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 881 },
			["Tamerak|raden"] = { 1, 6, -50, 969 },
			["Daddypompum|raden"] = { 4, 2, 77, 883 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 585 },
			["Pinguisulina|galakras"] = { 5, 1, 25, 1189 },
			["Spongeboby|pagle"] = { 4, 2, 8, 882 },
			["Sponsor|raden"] = { 6, 0, 43, 808 },
			["Verdex|raden"] = { 3, 3, -2, 585 },
			["Youcutebb|raden"] = { 6, 0, 48, 808 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 405 },
			["Frasno|nazgrim"] = { 3, 2, 19, 1366 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 405 },
			["Mikaylaa|raden"] = { 4, 1, 33, 929 },
			["Sashastorm|pagle"] = { 2, 3, -5, 863 },
			["Savvy|immerseus"] = { 3, 2, 26, 1367 },
			["Slumplord|raden"] = { 1, 4, -26, 987 },
			["Smokinweedle|raden"] = { 4, 1, 24, 543 },
			["Trapfiendx|raden"] = { 4, 1, 26, 913 },
			["Apechamp|raden"] = { 1, 3, -16, 959 },
			["Hifukface|raden"] = { 1, 3, -11, 959 },
			["Cconsequence|raden"] = { 3, 0, 21, 1254 },
			["Cvs|raden"] = { 3, 0, 26, 1404 },
			["Fatguccimane|raden"] = { 0, 3, 0, 914 },
			["Fingérplay|galakras"] = { 0, 3, -8, 765 },
			["Iemon|raden"] = { 0, 3, -16, 765 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1130 },
			["Nikotina|galakras"] = { 1, 2, 0, 1276 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 1434 },
			["Relzo|nazgrim"] = { 2, 1, 29, 945 },
			["Rëyy|raden"] = { 3, 0, 33, 1027 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1077 },
			["Crepes|pagle"] = { 1, 1, -8, 1243 },
			["Glitcho|immerseus"] = { 1, 1, -7, 1267 },
			["Heydrew|raden"] = { 2, 0, 18, 1385 },
			["Protmain|raden"] = { 2, 0, 4, 1356 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1125 },
			["Bigf|arugal-au"] = { 1, 0, 19, 533 },
			["Gloryboi|pagle"] = { 1, 0, 17, 585 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1002 },
			["Jonal|lei-shen"] = { 1, 0, 9, 1164 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1003 },
			["Lìt|pagle"] = { 0, 1, -8, 898 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1241 },
			["Trapaholic|raden"] = { 0, 1, -2, 548 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 585 },
		},
	},
}

