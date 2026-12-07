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
	built = 1796655593,
	builtText = "2026-12-07 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 3, 1, 7, 165 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Codiplay|pagle"] = { 4, 7, -6, 321 },
			["Mòónfirebeam|raden"] = { 5, 6, 16, 293 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 345 },
			["Verdex|raden"] = { 3, 3, -2, 345 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 165 },
			["Smokinweedle|raden"] = { 4, 1, 24, 303 },
			["Bigf|arugal-au"] = { 1, 0, 19, 293 },
			["Gloryboi|pagle"] = { 1, 0, 17, 345 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 165 },
			["Trapaholic|raden"] = { 0, 1, -2, 308 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 378 },
			["Stealurgirl|raden"] = { 15, 8, -3, 366 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 293 },
			["Codiplay|pagle"] = { 4, 7, -6, 321 },
			["Prettigood|raden"] = { 9, 2, 48, 710 },
			["Stattic|arugal-au"] = { 9, 2, 37, 710 },
			["Statt|arugal-au"] = { 2, 7, -30, 525 },
			["Dankorbs|pagle"] = { 2, 6, -9, 594 },
			["Guanyîn|raden"] = { 6, 2, 39, 529 },
			["Jujubeanz|raden"] = { 0, 8, -69, 444 },
			["Radendznuts|raden"] = { 6, 2, 48, 525 },
			["Statticmw|arugal-au"] = { 0, 8, -55, 443 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 638 },
			["Møonxz|raden"] = { 4, 3, 17, 606 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 641 },
			["Daddypompum|raden"] = { 4, 2, 77, 643 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 345 },
			["Spongeboby|pagle"] = { 4, 2, 8, 642 },
			["Sponsor|raden"] = { 6, 0, 43, 568 },
			["Verdex|raden"] = { 3, 3, -2, 345 },
			["Youcutebb|raden"] = { 6, 0, 48, 568 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 165 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 165 },
			["Møønzx|galakras"] = { 4, 1, -9, 500 },
			["Sashastorm|pagle"] = { 2, 3, -5, 623 },
			["Smokinweedle|raden"] = { 4, 1, 24, 303 },
			["Trapfiendx|raden"] = { 4, 1, 26, 673 },
			["Apechamp|raden"] = { 1, 3, -16, 719 },
			["Hifukface|raden"] = { 1, 3, -11, 719 },
			["Ohmsnothing|galakras"] = { 4, 0, 46, 705 },
			["Fatguccimane|raden"] = { 0, 3, 0, 674 },
			["Fingérplay|galakras"] = { 0, 3, -8, 525 },
			["Iemon|raden"] = { 0, 3, -16, 525 },
			["Mikaylaa|raden"] = { 3, 0, 36, 689 },
			["Relzo|nazgrim"] = { 2, 1, 29, 705 },
			["Dankenbrew|lei-shen"] = { 1, 1, 3, 705 },
			["Bigf|arugal-au"] = { 1, 0, 19, 293 },
			["Gloryboi|pagle"] = { 1, 0, 17, 345 },
			["Lìt|pagle"] = { 0, 1, -8, 658 },
			["Trapaholic|raden"] = { 0, 1, -2, 308 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 378 },
			["Stealurgirl|raden"] = { 15, 8, -3, 366 },
			["Pablosanchez|raden"] = { 8, 8, 11, 745 },
			["Atreyuz|galakras"] = { 9, 4, 36, 760 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 705 },
			["Gelonad|raden"] = { 5, 8, 58, 736 },
			["Møønzx|galakras"] = { 11, 2, 1, 500 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 293 },
			["Codiplay|pagle"] = { 4, 7, -6, 321 },
			["Møonxz|raden"] = { 4, 7, 1, 606 },
			["Prettigood|raden"] = { 9, 2, 48, 710 },
			["Stattic|arugal-au"] = { 9, 2, 37, 710 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 443 },
			["Sashastorm|pagle"] = { 2, 7, -13, 623 },
			["Statt|arugal-au"] = { 2, 7, -30, 525 },
			["Dankorbs|pagle"] = { 2, 6, -9, 594 },
			["Guanyîn|raden"] = { 6, 2, 39, 529 },
			["Jujubeanz|raden"] = { 0, 8, -69, 444 },
			["Jung|immerseus"] = { 4, 4, 64, 1105 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 705 },
			["Radendznuts|raden"] = { 6, 2, 48, 525 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 638 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 641 },
			["Tamerak|raden"] = { 1, 6, -50, 729 },
			["Daddypompum|raden"] = { 4, 2, 77, 643 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 345 },
			["Pinguisulina|galakras"] = { 5, 1, 25, 949 },
			["Protmain|raden"] = { 6, 0, 8, 1116 },
			["Spongeboby|pagle"] = { 4, 2, 8, 642 },
			["Sponsor|raden"] = { 6, 0, 43, 568 },
			["Thughero|raden"] = { 6, 0, 16, 1065 },
			["Verdex|raden"] = { 3, 3, -2, 345 },
			["Youcutebb|raden"] = { 6, 0, 48, 568 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 165 },
			["Frasno|nazgrim"] = { 3, 2, 19, 1126 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 165 },
			["Mikaylaa|raden"] = { 4, 1, 33, 689 },
			["Savvy|immerseus"] = { 3, 2, 26, 1127 },
			["Slumplord|raden"] = { 1, 4, -26, 747 },
			["Smokinweedle|raden"] = { 4, 1, 24, 303 },
			["Trapfiendx|raden"] = { 4, 1, 26, 673 },
			["Apechamp|raden"] = { 1, 3, -16, 719 },
			["Hifukface|raden"] = { 1, 3, -11, 719 },
			["Cconsequence|raden"] = { 3, 0, 21, 1014 },
			["Cvs|raden"] = { 3, 0, 26, 1164 },
			["Fatguccimane|raden"] = { 0, 3, 0, 674 },
			["Fingérplay|galakras"] = { 0, 3, -8, 525 },
			["Iemon|raden"] = { 0, 3, -16, 525 },
			["Jackelinc|pagle"] = { 3, 0, 12, 890 },
			["Nikotina|galakras"] = { 1, 2, 0, 1036 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 1194 },
			["Relzo|nazgrim"] = { 2, 1, 29, 705 },
			["Rëyy|raden"] = { 3, 0, 33, 787 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 837 },
			["Crepes|pagle"] = { 1, 1, -8, 1003 },
			["Glitcho|immerseus"] = { 1, 1, -7, 1028 },
			["Heydrew|raden"] = { 2, 0, 18, 1145 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 885 },
			["Bigf|arugal-au"] = { 1, 0, 19, 293 },
			["Gloryboi|pagle"] = { 1, 0, 17, 345 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 762 },
			["Jonal|lei-shen"] = { 1, 0, 9, 924 },
			["Kiggzx|pagle"] = { 0, 1, -3, 763 },
			["Lìt|pagle"] = { 0, 1, -8, 658 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1001 },
			["Trapaholic|raden"] = { 0, 1, -2, 308 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 345 },
		},
	},
}

