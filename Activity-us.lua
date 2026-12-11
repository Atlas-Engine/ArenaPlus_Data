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
	built = 1797019189,
	builtText = "2026-12-11 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 16 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 16 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 11, 34, 616 },
			["Musician|raden"] = { 8, 11, -64, 619 },
			["Stealurgirl|raden"] = { 8, 11, -64, 620 },
			["Lunchmeat|nazgrim"] = { 3, 10, -31, 466 },
			["Stattic|arugal-au"] = { 7, 4, 23, 621 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 466 },
			["Atiko|galakras"] = { 9, 1, 58, 696 },
			["Guanyîn|raden"] = { 6, 2, 32, 706 },
			["Raijinkumax|pagle"] = { 6, 2, 40, 705 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 672 },
			["Reckington|raden"] = { 4, 2, -35, 640 },
			["Xntrixxz|arugal-au"] = { 4, 2, -35, 639 },
			["Strikebike|pagle"] = { 2, 0, 44, 16 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 466 },
			["Zuragoo|pagle"] = { 29, 31, -3, 616 },
			["Musician|raden"] = { 26, 27, -81, 619 },
			["Stealurgirl|raden"] = { 26, 27, -81, 620 },
			["Regd|nazgrim"] = { 20, 10, 48, 1155 },
			["Reckington|raden"] = { 20, 3, 23, 640 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 639 },
			["Atreyuz|galakras"] = { 8, 14, -63, 763 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 775 },
			["Møønzx|galakras"] = { 17, 3, 65, 1075 },
			["Guanyîn|raden"] = { 13, 6, 61, 706 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 705 },
			["Drogon|immerseus"] = { 7, 11, 42, 872 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 872 },
			["Sheerwill|pagle"] = { 14, 1, 42, 1312 },
			["Arator|nazgrim"] = { 10, 4, 40, 1150 },
			["Icarryhim|galakras"] = { 10, 4, 32, 864 },
			["Stattic|arugal-au"] = { 7, 4, 23, 621 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 466 },
			["Atiko|galakras"] = { 9, 1, 58, 696 },
			["Ðmac|immerseus"] = { 3, 7, -50, 815 },
			["Gelonad|raden"] = { 6, 4, 4, 928 },
			["Horniaf|pagle"] = { 3, 7, -67, 815 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 732 },
			["Nilio|raden"] = { 5, 4, 30, 767 },
			["Reckology|raden"] = { 6, 3, 13, 732 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 672 },
			["Glinna|raden"] = { 4, 3, 20, 1094 },
			["Jackelinc|pagle"] = { 4, 3, 57, 1033 },
			["Plum|raden"] = { 4, 3, 17, 894 },
			["Sponsor|raden"] = { 2, 5, -51, 1037 },
			["Tamerak|raden"] = { 4, 3, 20, 894 },
			["Youcutebb|raden"] = { 2, 5, -46, 1036 },
			["Pablosanchez|raden"] = { 3, 3, 12, 927 },
			["Donceno|nazgrim"] = { 2, 3, 2, 926 },
			["Strikebike|pagle"] = { 4, 1, 89, 16 },
			["Afekz|immerseus"] = { 1, 2, 6, 767 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 894 },
			["Jujubeanz|raden"] = { 3, 0, 25, 841 },
			["Jung|immerseus"] = { 1, 2, 9, 1380 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 856 },
			["Bobdabull|pagle"] = { 1, 1, 15, 917 },
			["Dat|raden"] = { 0, 2, 0, 1072 },
			["Kamikylol|pagle"] = { 2, 0, 24, 1235 },
			["Mufasaz|pagle"] = { 1, 1, 6, 955 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1069 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 1238 },
			["Savagedruid|pagle"] = { 1, 1, 5, 934 },
			["Statticw|arugal-au"] = { 1, 1, 2, 757 },
			["Drazzuh|pagle"] = { 0, 1, -8, 894 },
			["Headbusterz|pagle"] = { 0, 1, -7, 945 },
			["Herroo|galakras"] = { 0, 1, 0, 1058 },
			["Reflex|raden"] = { 0, 1, 0, 1045 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1126 },
		},
	},
}

