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
	built = 1796662793,
	builtText = "2026-12-07 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 3, 1, 7, 285 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 498 },
			["Stealurgirl|raden"] = { 15, 8, -3, 486 },
			["Codiplay|pagle"] = { 4, 7, -6, 441 },
			["Mòónfirebeam|raden"] = { 5, 6, 16, 413 },
			["Statt|arugal-au"] = { 2, 7, -30, 645 },
			["Dankorbs|pagle"] = { 2, 6, -9, 714 },
			["Guanyîn|raden"] = { 6, 2, 39, 649 },
			["Jujubeanz|raden"] = { 0, 8, -69, 564 },
			["Radendznuts|raden"] = { 6, 2, 48, 645 },
			["Statticmw|arugal-au"] = { 0, 8, -55, 563 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 465 },
			["Verdex|raden"] = { 3, 3, -2, 465 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 285 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 285 },
			["Møønzx|galakras"] = { 4, 1, -9, 620 },
			["Smokinweedle|raden"] = { 4, 1, 24, 423 },
			["Youcutebb|raden"] = { 5, 0, 41, 688 },
			["Sponsor|raden"] = { 4, 0, 27, 688 },
			["Fingérplay|galakras"] = { 0, 3, -8, 645 },
			["Iemon|raden"] = { 0, 3, -16, 645 },
			["Bigf|arugal-au"] = { 1, 0, 19, 413 },
			["Gloryboi|pagle"] = { 1, 0, 17, 465 },
			["Trapaholic|raden"] = { 0, 1, -2, 428 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 498 },
			["Stealurgirl|raden"] = { 15, 8, -3, 486 },
			["Pablosanchez|raden"] = { 8, 8, 11, 865 },
			["Atreyuz|galakras"] = { 9, 4, 36, 880 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 825 },
			["Gelonad|raden"] = { 5, 8, 58, 856 },
			["Møønzx|galakras"] = { 11, 2, 1, 620 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 413 },
			["Codiplay|pagle"] = { 4, 7, -6, 441 },
			["Møonxz|raden"] = { 4, 7, 1, 726 },
			["Prettigood|raden"] = { 9, 2, 48, 830 },
			["Stattic|arugal-au"] = { 9, 2, 37, 830 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 563 },
			["Sashastorm|pagle"] = { 2, 7, -13, 743 },
			["Statt|arugal-au"] = { 2, 7, -30, 645 },
			["Dankorbs|pagle"] = { 2, 6, -9, 714 },
			["Guanyîn|raden"] = { 6, 2, 39, 649 },
			["Jujubeanz|raden"] = { 0, 8, -69, 564 },
			["Jung|immerseus"] = { 4, 4, 64, 1225 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 825 },
			["Radendznuts|raden"] = { 6, 2, 48, 645 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 758 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 761 },
			["Tamerak|raden"] = { 1, 6, -50, 849 },
			["Daddypompum|raden"] = { 4, 2, 77, 763 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 465 },
			["Pinguisulina|galakras"] = { 5, 1, 25, 1069 },
			["Spongeboby|pagle"] = { 4, 2, 8, 762 },
			["Sponsor|raden"] = { 6, 0, 43, 688 },
			["Thughero|raden"] = { 6, 0, 16, 1185 },
			["Verdex|raden"] = { 3, 3, -2, 465 },
			["Youcutebb|raden"] = { 6, 0, 48, 688 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 285 },
			["Frasno|nazgrim"] = { 3, 2, 19, 1246 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 285 },
			["Mikaylaa|raden"] = { 4, 1, 33, 809 },
			["Savvy|immerseus"] = { 3, 2, 26, 1247 },
			["Slumplord|raden"] = { 1, 4, -26, 867 },
			["Smokinweedle|raden"] = { 4, 1, 24, 423 },
			["Trapfiendx|raden"] = { 4, 1, 26, 793 },
			["Apechamp|raden"] = { 1, 3, -16, 839 },
			["Hifukface|raden"] = { 1, 3, -11, 839 },
			["Cconsequence|raden"] = { 3, 0, 21, 1134 },
			["Cvs|raden"] = { 3, 0, 26, 1284 },
			["Fatguccimane|raden"] = { 0, 3, 0, 794 },
			["Fingérplay|galakras"] = { 0, 3, -8, 645 },
			["Iemon|raden"] = { 0, 3, -16, 645 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1010 },
			["Nikotina|galakras"] = { 1, 2, 0, 1156 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 1314 },
			["Relzo|nazgrim"] = { 2, 1, 29, 825 },
			["Rëyy|raden"] = { 3, 0, 33, 907 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 957 },
			["Crepes|pagle"] = { 1, 1, -8, 1123 },
			["Glitcho|immerseus"] = { 1, 1, -7, 1148 },
			["Heydrew|raden"] = { 2, 0, 18, 1265 },
			["Protmain|raden"] = { 2, 0, 4, 1236 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1005 },
			["Bigf|arugal-au"] = { 1, 0, 19, 413 },
			["Gloryboi|pagle"] = { 1, 0, 17, 465 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 882 },
			["Jonal|lei-shen"] = { 1, 0, 9, 1044 },
			["Kiggzx|pagle"] = { 0, 1, -3, 883 },
			["Lìt|pagle"] = { 0, 1, -8, 778 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1121 },
			["Trapaholic|raden"] = { 0, 1, -2, 428 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 465 },
		},
	},
}

