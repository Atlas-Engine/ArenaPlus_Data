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
	built = 1796659191,
	builtText = "2026-12-07 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fatmanscoop|raden"] = { 3, 1, 7, 225 },
			["Bigf|arugal-au"] = { 1, 0, 19, 353 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 225 },
			["Mòónfirebeam|raden"] = { 1, 0, 14, 353 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 438 },
			["Stealurgirl|raden"] = { 15, 8, -3, 426 },
			["Codiplay|pagle"] = { 4, 7, -6, 381 },
			["Mòónfirebeam|raden"] = { 5, 6, 16, 353 },
			["Statt|arugal-au"] = { 2, 7, -30, 585 },
			["Dankorbs|pagle"] = { 2, 6, -9, 654 },
			["Guanyîn|raden"] = { 6, 2, 39, 589 },
			["Jujubeanz|raden"] = { 0, 8, -69, 504 },
			["Radendznuts|raden"] = { 6, 2, 48, 585 },
			["Statticmw|arugal-au"] = { 0, 8, -55, 503 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 698 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 701 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 405 },
			["Spongeboby|pagle"] = { 4, 2, 8, 702 },
			["Verdex|raden"] = { 3, 3, -2, 405 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 225 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 225 },
			["Møonxz|raden"] = { 3, 2, 17, 666 },
			["Møønzx|galakras"] = { 4, 1, -9, 560 },
			["Sashastorm|pagle"] = { 2, 3, -5, 683 },
			["Smokinweedle|raden"] = { 4, 1, 24, 363 },
			["Sponsor|raden"] = { 5, 0, 36, 628 },
			["Youcutebb|raden"] = { 5, 0, 41, 628 },
			["Fingérplay|galakras"] = { 0, 3, -8, 585 },
			["Iemon|raden"] = { 0, 3, -16, 585 },
			["Daddypompum|raden"] = { 2, 0, 43, 703 },
			["Bigf|arugal-au"] = { 1, 0, 19, 353 },
			["Gloryboi|pagle"] = { 1, 0, 17, 405 },
			["Lìt|pagle"] = { 0, 1, -8, 718 },
			["Trapaholic|raden"] = { 0, 1, -2, 368 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 438 },
			["Stealurgirl|raden"] = { 15, 8, -3, 426 },
			["Pablosanchez|raden"] = { 8, 8, 11, 805 },
			["Atreyuz|galakras"] = { 9, 4, 36, 820 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 765 },
			["Gelonad|raden"] = { 5, 8, 58, 796 },
			["Møønzx|galakras"] = { 11, 2, 1, 560 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 353 },
			["Codiplay|pagle"] = { 4, 7, -6, 381 },
			["Møonxz|raden"] = { 4, 7, 1, 666 },
			["Prettigood|raden"] = { 9, 2, 48, 770 },
			["Stattic|arugal-au"] = { 9, 2, 37, 770 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 503 },
			["Sashastorm|pagle"] = { 2, 7, -13, 683 },
			["Statt|arugal-au"] = { 2, 7, -30, 585 },
			["Dankorbs|pagle"] = { 2, 6, -9, 654 },
			["Guanyîn|raden"] = { 6, 2, 39, 589 },
			["Jujubeanz|raden"] = { 0, 8, -69, 504 },
			["Jung|immerseus"] = { 4, 4, 64, 1165 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 765 },
			["Radendznuts|raden"] = { 6, 2, 48, 585 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 698 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 701 },
			["Tamerak|raden"] = { 1, 6, -50, 789 },
			["Daddypompum|raden"] = { 4, 2, 77, 703 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 405 },
			["Pinguisulina|galakras"] = { 5, 1, 25, 1009 },
			["Protmain|raden"] = { 6, 0, 8, 1176 },
			["Spongeboby|pagle"] = { 4, 2, 8, 702 },
			["Sponsor|raden"] = { 6, 0, 43, 628 },
			["Thughero|raden"] = { 6, 0, 16, 1125 },
			["Verdex|raden"] = { 3, 3, -2, 405 },
			["Youcutebb|raden"] = { 6, 0, 48, 628 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 225 },
			["Frasno|nazgrim"] = { 3, 2, 19, 1186 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 225 },
			["Mikaylaa|raden"] = { 4, 1, 33, 749 },
			["Savvy|immerseus"] = { 3, 2, 26, 1187 },
			["Slumplord|raden"] = { 1, 4, -26, 807 },
			["Smokinweedle|raden"] = { 4, 1, 24, 363 },
			["Trapfiendx|raden"] = { 4, 1, 26, 733 },
			["Apechamp|raden"] = { 1, 3, -16, 779 },
			["Hifukface|raden"] = { 1, 3, -11, 779 },
			["Cconsequence|raden"] = { 3, 0, 21, 1074 },
			["Cvs|raden"] = { 3, 0, 26, 1224 },
			["Fatguccimane|raden"] = { 0, 3, 0, 734 },
			["Fingérplay|galakras"] = { 0, 3, -8, 585 },
			["Iemon|raden"] = { 0, 3, -16, 585 },
			["Jackelinc|pagle"] = { 3, 0, 12, 950 },
			["Nikotina|galakras"] = { 1, 2, 0, 1096 },
			["Poizøønzx|galakras"] = { 3, 0, 9, 1254 },
			["Relzo|nazgrim"] = { 2, 1, 29, 765 },
			["Rëyy|raden"] = { 3, 0, 33, 847 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 897 },
			["Crepes|pagle"] = { 1, 1, -8, 1063 },
			["Glitcho|immerseus"] = { 1, 1, -7, 1087 },
			["Heydrew|raden"] = { 2, 0, 18, 1205 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 945 },
			["Bigf|arugal-au"] = { 1, 0, 19, 353 },
			["Gloryboi|pagle"] = { 1, 0, 17, 405 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 822 },
			["Jonal|lei-shen"] = { 1, 0, 9, 984 },
			["Kiggzx|pagle"] = { 0, 1, -3, 823 },
			["Lìt|pagle"] = { 0, 1, -8, 718 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1061 },
			["Trapaholic|raden"] = { 0, 1, -2, 368 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 405 },
		},
	},
}

