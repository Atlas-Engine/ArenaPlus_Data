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
	built = 1797026391,
	builtText = "2026-12-11 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 136 },
			["Zappytits|galakras"] = { 2, 0, 21, 119 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 136 },
			["Zappytits|galakras"] = { 2, 0, 21, 119 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 586 },
			["Strikebike|pagle"] = { 2, 0, 44, 136 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 586 },
			["Zappytits|galakras"] = { 2, 0, 21, 119 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 586 },
			["Zuragoo|pagle"] = { 29, 31, -3, 736 },
			["Musician|raden"] = { 26, 27, -81, 740 },
			["Stealurgirl|raden"] = { 26, 27, -81, 740 },
			["Regd|nazgrim"] = { 19, 8, 56, 1275 },
			["Reckington|raden"] = { 20, 3, 23, 760 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 759 },
			["Atreyuz|galakras"] = { 8, 14, -63, 883 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 895 },
			["Guanyîn|raden"] = { 13, 6, 61, 826 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 825 },
			["Drogon|immerseus"] = { 7, 11, 42, 992 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 992 },
			["Arator|nazgrim"] = { 10, 4, 40, 1270 },
			["Icarryhim|galakras"] = { 10, 4, 32, 984 },
			["Møønzx|galakras"] = { 9, 3, 32, 1195 },
			["Stattic|arugal-au"] = { 7, 4, 23, 741 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 586 },
			["Atiko|galakras"] = { 9, 1, 58, 816 },
			["Ðmac|immerseus"] = { 3, 7, -50, 935 },
			["Gelonad|raden"] = { 6, 4, 4, 1048 },
			["Horniaf|pagle"] = { 3, 7, -67, 935 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 852 },
			["Nilio|raden"] = { 5, 4, 30, 887 },
			["Reckology|raden"] = { 6, 3, 13, 852 },
			["Sheerwill|pagle"] = { 7, 1, 23, 1432 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 792 },
			["Glinna|raden"] = { 4, 3, 20, 1214 },
			["Jackelinc|pagle"] = { 4, 3, 57, 1153 },
			["Plum|raden"] = { 4, 3, 17, 1014 },
			["Sponsor|raden"] = { 2, 5, -51, 1157 },
			["Tamerak|raden"] = { 4, 3, 20, 1014 },
			["Youcutebb|raden"] = { 2, 5, -46, 1156 },
			["Pablosanchez|raden"] = { 3, 3, 12, 1047 },
			["Donceno|nazgrim"] = { 2, 3, 2, 1046 },
			["Strikebike|pagle"] = { 4, 1, 89, 136 },
			["Afekz|immerseus"] = { 1, 2, 6, 887 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 1014 },
			["Jujubeanz|raden"] = { 3, 0, 25, 961 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 976 },
			["Bobdabull|pagle"] = { 1, 1, 15, 1037 },
			["Dat|raden"] = { 0, 2, 0, 1192 },
			["Kamikylol|pagle"] = { 2, 0, 24, 1356 },
			["Mufasaz|pagle"] = { 1, 1, 6, 1075 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1190 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 1358 },
			["Savagedruid|pagle"] = { 1, 1, 5, 1054 },
			["Statticw|arugal-au"] = { 1, 1, 2, 877 },
			["Zappytits|galakras"] = { 2, 0, 21, 119 },
			["Drazzuh|pagle"] = { 0, 1, -8, 1014 },
			["Headbusterz|pagle"] = { 0, 1, -7, 1065 },
			["Herroo|galakras"] = { 0, 1, 0, 1178 },
			["Reflex|raden"] = { 0, 1, 0, 1165 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1246 },
		},
	},
}

