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
	built = 1796673592,
	builtText = "2026-12-07 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 3, 13, 54 },
			["Jung|immerseus"] = { 1, 1, 13, 44 },
			["Møonxz|raden"] = { 1, 0, 10, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Thughero|raden"] = { 8, 0, 13, 105 },
			["Møonxz|raden"] = { 1, 5, -7, 34 },
			["Sashastorm|pagle"] = { 2, 3, 13, 54 },
			["Survivorzx|raden"] = { 3, 0, 10, 62 },
			["Jung|immerseus"] = { 1, 1, 13, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 8, 0, 13, 105 },
			["Møonxz|raden"] = { 1, 5, -7, 34 },
			["Sashastorm|pagle"] = { 2, 3, 13, 54 },
			["Survivorzx|raden"] = { 3, 0, 10, 62 },
			["Jung|immerseus"] = { 1, 1, 13, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 11, 3, 30, 678 },
			["Stealurgirl|raden"] = { 11, 3, 30, 666 },
			["Codiplay|pagle"] = { 4, 7, -6, 621 },
			["Mòónfirebeam|raden"] = { 5, 6, 16, 593 },
			["Thughero|raden"] = { 8, 0, 13, 105 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 645 },
			["Møonxz|raden"] = { 1, 5, -7, 34 },
			["Verdex|raden"] = { 3, 3, -2, 645 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 465 },
			["Sashastorm|pagle"] = { 2, 3, 13, 54 },
			["Smokinweedle|raden"] = { 4, 1, 24, 603 },
			["Survivorzx|raden"] = { 3, 0, 10, 62 },
			["Jung|immerseus"] = { 1, 1, 13, 44 },
			["Bigf|arugal-au"] = { 1, 0, 19, 593 },
			["Gloryboi|pagle"] = { 1, 0, 17, 645 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 465 },
			["Trapaholic|raden"] = { 0, 1, -2, 608 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 678 },
			["Stealurgirl|raden"] = { 15, 8, -3, 666 },
			["Pablosanchez|raden"] = { 8, 8, 11, 1045 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1060 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 1005 },
			["Gelonad|raden"] = { 5, 8, 58, 1036 },
			["Møonxz|raden"] = { 5, 8, 10, 34 },
			["Møønzx|galakras"] = { 11, 2, 1, 800 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 593 },
			["Codiplay|pagle"] = { 4, 7, -6, 621 },
			["Prettigood|raden"] = { 9, 2, 48, 1010 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1010 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 743 },
			["Jung|immerseus"] = { 5, 5, 77, 44 },
			["Sashastorm|pagle"] = { 4, 6, 8, 54 },
			["Thughero|raden"] = { 10, 0, 19, 105 },
			["Statt|arugal-au"] = { 2, 7, -30, 825 },
			["Dankorbs|pagle"] = { 2, 6, -9, 894 },
			["Guanyîn|raden"] = { 6, 2, 39, 829 },
			["Jujubeanz|raden"] = { 0, 8, -69, 744 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 1005 },
			["Radendznuts|raden"] = { 6, 2, 48, 825 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 938 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 941 },
			["Tamerak|raden"] = { 1, 6, -50, 1029 },
			["Daddypompum|raden"] = { 4, 2, 77, 943 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 645 },
			["Pinguisulina|galakras"] = { 5, 1, 25, 1249 },
			["Spongeboby|pagle"] = { 4, 2, 8, 942 },
			["Sponsor|raden"] = { 6, 0, 43, 868 },
			["Verdex|raden"] = { 3, 3, -2, 645 },
			["Youcutebb|raden"] = { 6, 0, 48, 868 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 465 },
			["Frasno|nazgrim"] = { 3, 2, 19, 1426 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 465 },
			["Mikaylaa|raden"] = { 4, 1, 33, 989 },
			["Savvy|immerseus"] = { 3, 2, 26, 1427 },
			["Slumplord|raden"] = { 1, 4, -26, 1047 },
			["Smokinweedle|raden"] = { 4, 1, 24, 603 },
			["Trapfiendx|raden"] = { 4, 1, 26, 973 },
			["Apechamp|raden"] = { 1, 3, -16, 1019 },
			["Hifukface|raden"] = { 1, 3, -11, 1019 },
			["Cconsequence|raden"] = { 3, 0, 21, 1314 },
			["Fatguccimane|raden"] = { 0, 3, 0, 974 },
			["Fingérplay|galakras"] = { 0, 3, -8, 825 },
			["Iemon|raden"] = { 0, 3, -16, 825 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1190 },
			["Nikotina|galakras"] = { 1, 2, 0, 1336 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1005 },
			["Rëyy|raden"] = { 3, 0, 33, 1087 },
			["Survivorzx|raden"] = { 3, 0, 10, 62 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1137 },
			["Crepes|pagle"] = { 1, 1, -8, 1303 },
			["Glitcho|immerseus"] = { 1, 1, -7, 1328 },
			["Protmain|raden"] = { 2, 0, 4, 1416 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1185 },
			["Bigf|arugal-au"] = { 1, 0, 19, 593 },
			["Gloryboi|pagle"] = { 1, 0, 17, 645 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1062 },
			["Jonal|lei-shen"] = { 1, 0, 9, 1224 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1063 },
			["Lìt|pagle"] = { 0, 1, -8, 958 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1301 },
			["Trapaholic|raden"] = { 0, 1, -2, 608 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 645 },
		},
	},
}

