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
	built = 1797015591,
	builtText = "2026-12-11 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 11, 34, 556 },
			["Musician|raden"] = { 8, 11, -64, 560 },
			["Stealurgirl|raden"] = { 8, 11, -64, 560 },
			["Lunchmeat|nazgrim"] = { 3, 10, -31, 406 },
			["Stattic|arugal-au"] = { 7, 4, 23, 561 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 406 },
			["Atiko|galakras"] = { 9, 1, 58, 636 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 672 },
			["Reckology|raden"] = { 6, 3, 13, 672 },
			["Atreyuz|galakras"] = { 4, 4, 5, 703 },
			["Dankenbrew|lei-shen"] = { 4, 4, 5, 715 },
			["Guanyîn|raden"] = { 6, 2, 32, 646 },
			["Raijinkumax|pagle"] = { 6, 2, 40, 645 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 612 },
			["Reckington|raden"] = { 4, 2, -35, 580 },
			["Xntrixxz|arugal-au"] = { 4, 2, -35, 579 },
			["Afekz|immerseus"] = { 1, 2, 6, 707 },
			["Nilio|raden"] = { 0, 3, -22, 707 },
			["Statticw|arugal-au"] = { 1, 1, 2, 697 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 406 },
			["Zuragoo|pagle"] = { 29, 31, -3, 556 },
			["Musician|raden"] = { 26, 27, -81, 560 },
			["Stealurgirl|raden"] = { 26, 27, -81, 560 },
			["Regd|nazgrim"] = { 20, 10, 48, 1095 },
			["Reckington|raden"] = { 20, 3, 23, 580 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 579 },
			["Atreyuz|galakras"] = { 8, 14, -63, 703 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 715 },
			["Møønzx|galakras"] = { 18, 3, 67, 1015 },
			["Guanyîn|raden"] = { 13, 6, 61, 646 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 645 },
			["Drogon|immerseus"] = { 7, 11, 42, 812 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 812 },
			["Sheerwill|pagle"] = { 14, 1, 42, 1252 },
			["Arator|nazgrim"] = { 10, 4, 40, 1090 },
			["Icarryhim|galakras"] = { 10, 4, 32, 804 },
			["Stattic|arugal-au"] = { 7, 4, 23, 561 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 406 },
			["Atiko|galakras"] = { 9, 1, 58, 636 },
			["Ðmac|immerseus"] = { 3, 7, -50, 755 },
			["Gelonad|raden"] = { 6, 4, 4, 868 },
			["Horniaf|pagle"] = { 3, 7, -67, 755 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 672 },
			["Nilio|raden"] = { 5, 4, 30, 707 },
			["Reckology|raden"] = { 6, 3, 13, 672 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 612 },
			["Glinna|raden"] = { 4, 3, 20, 1034 },
			["Jackelinc|pagle"] = { 4, 3, 57, 973 },
			["Plum|raden"] = { 4, 3, 17, 834 },
			["Sponsor|raden"] = { 2, 5, -51, 977 },
			["Tamerak|raden"] = { 4, 3, 20, 834 },
			["Youcutebb|raden"] = { 2, 5, -46, 976 },
			["Pablosanchez|raden"] = { 3, 3, 12, 867 },
			["Donceno|nazgrim"] = { 2, 3, 2, 866 },
			["Afekz|immerseus"] = { 1, 2, 6, 707 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 834 },
			["Jujubeanz|raden"] = { 3, 0, 25, 781 },
			["Jung|immerseus"] = { 1, 2, 9, 1320 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 796 },
			["Strikebike|pagle"] = { 2, 1, 45, 795 },
			["Bobdabull|pagle"] = { 1, 1, 15, 857 },
			["Dat|raden"] = { 0, 2, 0, 1012 },
			["Kamikylol|pagle"] = { 2, 0, 24, 1176 },
			["Mufasaz|pagle"] = { 1, 1, 6, 895 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1010 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 1178 },
			["Savagedruid|pagle"] = { 1, 1, 5, 874 },
			["Statticw|arugal-au"] = { 1, 1, 2, 697 },
			["Drazzuh|pagle"] = { 0, 1, -8, 834 },
			["Headbusterz|pagle"] = { 0, 1, -7, 885 },
			["Herroo|galakras"] = { 0, 1, 0, 998 },
			["Reflex|raden"] = { 0, 1, 0, 985 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1066 },
		},
	},
}

