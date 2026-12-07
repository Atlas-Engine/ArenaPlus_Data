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
	built = 1796666392,
	builtText = "2026-12-07 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 3, 1, 7, 345 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 558 },
			["Stealurgirl|raden"] = { 15, 8, -3, 546 },
			["Codiplay|pagle"] = { 4, 7, -6, 501 },
			["Mòónfirebeam|raden"] = { 5, 6, 16, 473 },
			["Statt|arugal-au"] = { 2, 7, -30, 705 },
			["Guanyîn|raden"] = { 6, 2, 39, 709 },
			["Jujubeanz|raden"] = { 0, 8, -69, 624 },
			["Radendznuts|raden"] = { 6, 2, 48, 705 },
			["Statticmw|arugal-au"] = { 0, 8, -55, 623 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 525 },
			["Verdex|raden"] = { 3, 3, -2, 525 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 345 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 345 },
			["Møønzx|galakras"] = { 4, 1, -9, 680 },
			["Smokinweedle|raden"] = { 4, 1, 24, 483 },
			["Fingérplay|galakras"] = { 0, 3, -8, 705 },
			["Iemon|raden"] = { 0, 3, -16, 705 },
			["Bigf|arugal-au"] = { 1, 0, 19, 473 },
			["Gloryboi|pagle"] = { 1, 0, 17, 525 },
			["Trapaholic|raden"] = { 0, 1, -2, 488 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 558 },
			["Stealurgirl|raden"] = { 15, 8, -3, 546 },
			["Pablosanchez|raden"] = { 8, 8, 11, 925 },
			["Atreyuz|galakras"] = { 9, 4, 36, 940 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 885 },
			["Gelonad|raden"] = { 5, 8, 58, 916 },
			["Møønzx|galakras"] = { 11, 2, 1, 680 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 473 },
			["Codiplay|pagle"] = { 4, 7, -6, 501 },
			["Møonxz|raden"] = { 4, 7, 1, 786 },
			["Prettigood|raden"] = { 9, 2, 48, 890 },
			["Stattic|arugal-au"] = { 9, 2, 37, 890 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 623 },
			["Sashastorm|pagle"] = { 2, 7, -13, 803 },
			["Statt|arugal-au"] = { 2, 7, -30, 705 },
			["Dankorbs|pagle"] = { 2, 6, -9, 774 },
			["Guanyîn|raden"] = { 6, 2, 39, 709 },
			["Jujubeanz|raden"] = { 0, 8, -69, 624 },
			["Jung|immerseus"] = { 4, 4, 64, 1285 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 885 },
			["Radendznuts|raden"] = { 6, 2, 48, 705 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 818 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 821 },
			["Tamerak|raden"] = { 1, 6, -50, 909 },
			["Daddypompum|raden"] = { 4, 2, 77, 823 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 525 },
			["Pinguisulina|galakras"] = { 5, 1, 25, 1129 },
			["Spongeboby|pagle"] = { 4, 2, 8, 822 },
			["Sponsor|raden"] = { 6, 0, 43, 748 },
			["Thughero|raden"] = { 6, 0, 16, 1245 },
			["Verdex|raden"] = { 3, 3, -2, 525 },
			["Youcutebb|raden"] = { 6, 0, 48, 748 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 345 },
			["Frasno|nazgrim"] = { 3, 2, 19, 1306 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 345 },
			["Mikaylaa|raden"] = { 4, 1, 33, 869 },
			["Savvy|immerseus"] = { 3, 2, 26, 1307 },
			["Slumplord|raden"] = { 1, 4, -26, 927 },
			["Smokinweedle|raden"] = { 4, 1, 24, 483 },
			["Trapfiendx|raden"] = { 4, 1, 26, 853 },
			["Apechamp|raden"] = { 1, 3, -16, 899 },
			["Hifukface|raden"] = { 1, 3, -11, 899 },
			["Cconsequence|raden"] = { 3, 0, 21, 1194 },
			["Cvs|raden"] = { 3, 0, 26, 1344 },
			["Fatguccimane|raden"] = { 0, 3, 0, 854 },
			["Fingérplay|galakras"] = { 0, 3, -8, 705 },
			["Iemon|raden"] = { 0, 3, -16, 705 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1070 },
			["Nikotina|galakras"] = { 1, 2, 0, 1216 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 1374 },
			["Relzo|nazgrim"] = { 2, 1, 29, 885 },
			["Rëyy|raden"] = { 3, 0, 33, 967 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1017 },
			["Crepes|pagle"] = { 1, 1, -8, 1183 },
			["Glitcho|immerseus"] = { 1, 1, -7, 1208 },
			["Heydrew|raden"] = { 2, 0, 18, 1325 },
			["Protmain|raden"] = { 2, 0, 4, 1296 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1065 },
			["Bigf|arugal-au"] = { 1, 0, 19, 473 },
			["Gloryboi|pagle"] = { 1, 0, 17, 525 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 942 },
			["Jonal|lei-shen"] = { 1, 0, 9, 1104 },
			["Kiggzx|pagle"] = { 0, 1, -3, 943 },
			["Lìt|pagle"] = { 0, 1, -8, 838 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1181 },
			["Trapaholic|raden"] = { 0, 1, -2, 488 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 525 },
		},
	},
}

