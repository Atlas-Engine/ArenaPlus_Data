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
	built = 1797008388,
	builtText = "2026-12-11 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 286 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 24, 28, -33, 436 },
			["Lunchmeat|nazgrim"] = { 15, 27, -85, 286 },
			["Musician|raden"] = { 16, 23, -110, 439 },
			["Stealurgirl|raden"] = { 16, 23, -110, 440 },
			["Reckington|raden"] = { 20, 3, 23, 459 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 459 },
			["Drogon|immerseus"] = { 6, 9, 36, 692 },
			["Tharealnerds|pagle"] = { 6, 9, 21, 692 },
			["Atreyuz|galakras"] = { 6, 8, -15, 583 },
			["Dankenbrew|lei-shen"] = { 6, 8, -15, 595 },
			["Icarryhim|galakras"] = { 9, 4, 26, 684 },
			["Stattic|arugal-au"] = { 7, 4, 23, 441 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 286 },
			["Atiko|galakras"] = { 9, 1, 58, 516 },
			["Ðmac|immerseus"] = { 3, 7, -50, 635 },
			["Horniaf|pagle"] = { 3, 7, -67, 635 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 552 },
			["Nilio|raden"] = { 5, 4, 30, 587 },
			["Reckology|raden"] = { 6, 3, 13, 552 },
			["Guanyîn|raden"] = { 6, 2, 32, 526 },
			["Raijinkumax|pagle"] = { 6, 2, 40, 525 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 492 },
			["Plum|raden"] = { 4, 3, 17, 714 },
			["Tamerak|raden"] = { 4, 3, 20, 714 },
			["Afekz|immerseus"] = { 1, 2, 6, 587 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 714 },
			["Jujubeanz|raden"] = { 3, 0, 25, 661 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 676 },
			["Strikebike|pagle"] = { 2, 1, 45, 675 },
			["Statticw|arugal-au"] = { 1, 1, 2, 577 },
			["Drazzuh|pagle"] = { 0, 1, -8, 714 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 286 },
			["Zuragoo|pagle"] = { 29, 31, -3, 436 },
			["Musician|raden"] = { 26, 27, -81, 439 },
			["Stealurgirl|raden"] = { 26, 27, -81, 440 },
			["Regd|nazgrim"] = { 20, 10, 48, 975 },
			["Drogon|immerseus"] = { 7, 16, 14, 692 },
			["Reckington|raden"] = { 20, 3, 23, 459 },
			["Tharealnerds|pagle"] = { 7, 16, -13, 692 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 459 },
			["Atreyuz|galakras"] = { 8, 14, -63, 583 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 595 },
			["Møønzx|galakras"] = { 18, 3, 67, 895 },
			["Guanyîn|raden"] = { 13, 6, 61, 526 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 525 },
			["Sheerwill|pagle"] = { 14, 1, 42, 1132 },
			["Arator|nazgrim"] = { 10, 4, 40, 970 },
			["Icarryhim|galakras"] = { 10, 4, 32, 684 },
			["Stattic|arugal-au"] = { 7, 4, 23, 441 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 286 },
			["Atiko|galakras"] = { 9, 1, 58, 516 },
			["Ðmac|immerseus"] = { 3, 7, -50, 635 },
			["Gelonad|raden"] = { 6, 4, 4, 748 },
			["Horniaf|pagle"] = { 3, 7, -67, 635 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 552 },
			["Nilio|raden"] = { 5, 4, 30, 587 },
			["Reckology|raden"] = { 6, 3, 13, 552 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 492 },
			["Glinna|raden"] = { 4, 3, 20, 914 },
			["Jackelinc|pagle"] = { 4, 3, 57, 853 },
			["Plum|raden"] = { 4, 3, 17, 714 },
			["Sponsor|raden"] = { 2, 5, -51, 857 },
			["Tamerak|raden"] = { 4, 3, 20, 714 },
			["Youcutebb|raden"] = { 2, 5, -46, 856 },
			["Pablosanchez|raden"] = { 3, 3, 12, 747 },
			["Donceno|nazgrim"] = { 2, 3, 2, 746 },
			["Gomorrh|raden"] = { 5, 0, 81, 1337 },
			["Afekz|immerseus"] = { 1, 2, 6, 587 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 714 },
			["Jujubeanz|raden"] = { 3, 0, 25, 661 },
			["Jung|immerseus"] = { 1, 2, 9, 1200 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 676 },
			["Strikebike|pagle"] = { 2, 1, 45, 675 },
			["Bobdabull|pagle"] = { 1, 1, 15, 737 },
			["Dat|raden"] = { 0, 2, 0, 892 },
			["Kamikylol|pagle"] = { 2, 0, 24, 1055 },
			["Mufasaz|pagle"] = { 1, 1, 6, 775 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 889 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 1058 },
			["Savagedruid|pagle"] = { 1, 1, 5, 754 },
			["Statticw|arugal-au"] = { 1, 1, 2, 577 },
			["Drazzuh|pagle"] = { 0, 1, -8, 714 },
			["Headbusterz|pagle"] = { 0, 1, -7, 765 },
			["Herroo|galakras"] = { 0, 1, 0, 878 },
			["Reflex|raden"] = { 0, 1, 0, 865 },
			["Slumpfoo|raden"] = { 0, 1, -8, 946 },
		},
	},
}

