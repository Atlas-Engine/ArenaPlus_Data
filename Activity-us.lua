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
	built = 1796680788,
	builtText = "2026-12-07 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Thughero|raden"] = { 4, 0, 16, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 3, 13, 174 },
			["Thughero|raden"] = { 4, 0, 16, 45 },
			["Jung|immerseus"] = { 1, 1, 13, 163 },
			["Møonxz|raden"] = { 1, 0, 10, 154 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 45 },
			["Møonxz|raden"] = { 1, 5, -7, 154 },
			["Sashastorm|pagle"] = { 2, 3, 13, 174 },
			["Survivorzx|raden"] = { 3, 0, 10, 182 },
			["Jung|immerseus"] = { 1, 1, 13, 163 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Thughero|raden"] = { 12, 0, 29, 45 },
			["Møonxz|raden"] = { 1, 5, -7, 154 },
			["Sashastorm|pagle"] = { 2, 3, 13, 174 },
			["Fatmanscoop|raden"] = { 3, 1, 7, 585 },
			["Survivorzx|raden"] = { 3, 0, 10, 182 },
			["Jung|immerseus"] = { 1, 1, 13, 163 },
			["Bigf|arugal-au"] = { 1, 0, 19, 713 },
			["Holidayhamii|pagle"] = { 0, 1, -1, 585 },
			["Mòónfirebeam|raden"] = { 1, 0, 14, 713 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 15, 8, -3, 798 },
			["Stealurgirl|raden"] = { 15, 8, -3, 786 },
			["Pablosanchez|raden"] = { 8, 8, 11, 1165 },
			["Atreyuz|galakras"] = { 9, 4, 36, 1180 },
			["Dankenbrew|lei-shen"] = { 9, 4, 36, 1125 },
			["Gelonad|raden"] = { 5, 8, 58, 1156 },
			["Møonxz|raden"] = { 5, 8, 10, 154 },
			["Mòónfirebeam|raden"] = { 5, 7, 1, 713 },
			["Thughero|raden"] = { 12, 0, 29, 45 },
			["Codiplay|pagle"] = { 4, 7, -6, 741 },
			["Prettigood|raden"] = { 9, 2, 48, 1130 },
			["Stattic|arugal-au"] = { 9, 2, 37, 1130 },
			["Statticmw|arugal-au"] = { 1, 10, -67, 863 },
			["Sashastorm|pagle"] = { 4, 6, 8, 174 },
			["Møønzx|galakras"] = { 8, 1, 1, 920 },
			["Statt|arugal-au"] = { 2, 7, -30, 945 },
			["Dankorbs|pagle"] = { 2, 6, -9, 1014 },
			["Guanyîn|raden"] = { 6, 2, 39, 948 },
			["Jujubeanz|raden"] = { 0, 8, -69, 864 },
			["Ohmsnothing|galakras"] = { 8, 0, 106, 1125 },
			["Radendznuts|raden"] = { 6, 2, 48, 945 },
			["Blunttraumah|immerseus"] = { 5, 2, 33, 1058 },
			["Syphonfiltèr|pagle"] = { 5, 2, 41, 1061 },
			["Tamerak|raden"] = { 1, 6, -50, 1149 },
			["Daddypompum|raden"] = { 4, 2, 77, 1063 },
			["Mmoöppmmægee|raden"] = { 3, 3, -20, 765 },
			["Spongeboby|pagle"] = { 4, 2, 8, 1062 },
			["Sponsor|raden"] = { 6, 0, 43, 988 },
			["Verdex|raden"] = { 3, 3, -2, 765 },
			["Youcutebb|raden"] = { 6, 0, 48, 988 },
			["Fatmanscoop|raden"] = { 4, 1, 21, 585 },
			["Holidayhamii|pagle"] = { 3, 2, 24, 585 },
			["Mikaylaa|raden"] = { 4, 1, 33, 1109 },
			["Slumplord|raden"] = { 1, 4, -26, 1167 },
			["Smokinweedle|raden"] = { 4, 1, 24, 723 },
			["Trapfiendx|raden"] = { 4, 1, 26, 1093 },
			["Apechamp|raden"] = { 1, 3, -16, 1139 },
			["Hifukface|raden"] = { 1, 3, -11, 1139 },
			["Cconsequence|raden"] = { 3, 0, 21, 1434 },
			["Fatguccimane|raden"] = { 0, 3, 0, 1094 },
			["Fingérplay|galakras"] = { 0, 3, -8, 945 },
			["Iemon|raden"] = { 0, 3, -16, 945 },
			["Jackelinc|pagle"] = { 3, 0, 12, 1310 },
			["Pinguisulina|galakras"] = { 3, 0, 18, 1369 },
			["Relzo|nazgrim"] = { 2, 1, 29, 1125 },
			["Rëyy|raden"] = { 3, 0, 33, 1207 },
			["Survivorzx|raden"] = { 3, 0, 10, 182 },
			["Wowamazingcc|raden"] = { 3, 0, 40, 1257 },
			["Crepes|pagle"] = { 1, 1, -8, 1423 },
			["Jung|immerseus"] = { 1, 1, 13, 163 },
			["Bagahbonesx|pagle"] = { 1, 0, 4, 1305 },
			["Bigf|arugal-au"] = { 1, 0, 19, 713 },
			["Gloryboi|pagle"] = { 1, 0, 17, 765 },
			["Hoboromantic|pagle"] = { 0, 1, 0, 1182 },
			["Jonal|lei-shen"] = { 1, 0, 9, 1344 },
			["Kiggzx|pagle"] = { 0, 1, -3, 1183 },
			["Lìt|pagle"] = { 0, 1, -8, 1078 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1421 },
			["Trapaholic|raden"] = { 0, 1, -2, 728 },
			["Zertraproze|immerseus"] = { 1, 0, 14, 765 },
		},
	},
}

