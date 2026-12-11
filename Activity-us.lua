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
	built = 1797022792,
	builtText = "2026-12-11 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zappytits|galakras"] = { 2, 0, 21, 59 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 76 },
			["Zappytits|galakras"] = { 2, 0, 21, 59 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 76 },
			["Zappytits|galakras"] = { 2, 0, 21, 59 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 11, 34, 676 },
			["Musician|raden"] = { 8, 11, -64, 680 },
			["Stealurgirl|raden"] = { 8, 11, -64, 680 },
			["Lunchmeat|nazgrim"] = { 3, 10, -31, 526 },
			["Stattic|arugal-au"] = { 7, 4, 23, 681 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 526 },
			["Reckington|raden"] = { 4, 2, -35, 700 },
			["Xntrixxz|arugal-au"] = { 4, 2, -35, 699 },
			["Strikebike|pagle"] = { 2, 0, 44, 76 },
			["Zappytits|galakras"] = { 2, 0, 21, 59 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 526 },
			["Zuragoo|pagle"] = { 29, 31, -3, 676 },
			["Musician|raden"] = { 26, 27, -81, 680 },
			["Stealurgirl|raden"] = { 26, 27, -81, 680 },
			["Regd|nazgrim"] = { 20, 10, 48, 1215 },
			["Reckington|raden"] = { 20, 3, 23, 700 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 699 },
			["Atreyuz|galakras"] = { 8, 14, -63, 823 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 835 },
			["Møønzx|galakras"] = { 17, 3, 65, 1135 },
			["Guanyîn|raden"] = { 13, 6, 61, 766 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 765 },
			["Drogon|immerseus"] = { 7, 11, 42, 932 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 932 },
			["Sheerwill|pagle"] = { 14, 1, 42, 1372 },
			["Arator|nazgrim"] = { 10, 4, 40, 1210 },
			["Icarryhim|galakras"] = { 10, 4, 32, 924 },
			["Stattic|arugal-au"] = { 7, 4, 23, 681 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 526 },
			["Atiko|galakras"] = { 9, 1, 58, 756 },
			["Ðmac|immerseus"] = { 3, 7, -50, 875 },
			["Gelonad|raden"] = { 6, 4, 4, 988 },
			["Horniaf|pagle"] = { 3, 7, -67, 875 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 792 },
			["Nilio|raden"] = { 5, 4, 30, 827 },
			["Reckology|raden"] = { 6, 3, 13, 792 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 732 },
			["Glinna|raden"] = { 4, 3, 20, 1154 },
			["Jackelinc|pagle"] = { 4, 3, 57, 1093 },
			["Plum|raden"] = { 4, 3, 17, 954 },
			["Sponsor|raden"] = { 2, 5, -51, 1097 },
			["Tamerak|raden"] = { 4, 3, 20, 954 },
			["Youcutebb|raden"] = { 2, 5, -46, 1096 },
			["Pablosanchez|raden"] = { 3, 3, 12, 987 },
			["Donceno|nazgrim"] = { 2, 3, 2, 986 },
			["Strikebike|pagle"] = { 4, 1, 89, 76 },
			["Afekz|immerseus"] = { 1, 2, 6, 827 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 954 },
			["Jujubeanz|raden"] = { 3, 0, 25, 901 },
			["Jung|immerseus"] = { 1, 2, 9, 1440 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 916 },
			["Bobdabull|pagle"] = { 1, 1, 15, 977 },
			["Dat|raden"] = { 0, 2, 0, 1132 },
			["Kamikylol|pagle"] = { 2, 0, 24, 1296 },
			["Mufasaz|pagle"] = { 1, 1, 6, 1015 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1130 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 1298 },
			["Savagedruid|pagle"] = { 1, 1, 5, 994 },
			["Statticw|arugal-au"] = { 1, 1, 2, 817 },
			["Zappytits|galakras"] = { 2, 0, 21, 59 },
			["Drazzuh|pagle"] = { 0, 1, -8, 954 },
			["Headbusterz|pagle"] = { 0, 1, -7, 1005 },
			["Herroo|galakras"] = { 0, 1, 0, 1118 },
			["Reflex|raden"] = { 0, 1, 0, 1105 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1186 },
		},
	},
}

