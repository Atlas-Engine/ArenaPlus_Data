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
	built = 1797011990,
	builtText = "2026-12-11 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 346 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 24, 28, -33, 496 },
			["Lunchmeat|nazgrim"] = { 15, 27, -85, 346 },
			["Musician|raden"] = { 16, 23, -110, 500 },
			["Stealurgirl|raden"] = { 16, 23, -110, 500 },
			["Reckington|raden"] = { 20, 3, 23, 520 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 519 },
			["Atreyuz|galakras"] = { 6, 8, -15, 643 },
			["Dankenbrew|lei-shen"] = { 6, 8, -15, 655 },
			["Stattic|arugal-au"] = { 7, 4, 23, 501 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 346 },
			["Atiko|galakras"] = { 9, 1, 58, 576 },
			["Ðmac|immerseus"] = { 3, 7, -50, 695 },
			["Horniaf|pagle"] = { 3, 7, -67, 695 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 612 },
			["Nilio|raden"] = { 5, 4, 30, 647 },
			["Reckology|raden"] = { 6, 3, 13, 612 },
			["Guanyîn|raden"] = { 6, 2, 32, 586 },
			["Raijinkumax|pagle"] = { 6, 2, 40, 585 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 552 },
			["Afekz|immerseus"] = { 1, 2, 6, 647 },
			["Statticw|arugal-au"] = { 1, 1, 2, 637 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 346 },
			["Zuragoo|pagle"] = { 29, 31, -3, 496 },
			["Musician|raden"] = { 26, 27, -81, 500 },
			["Stealurgirl|raden"] = { 26, 27, -81, 500 },
			["Regd|nazgrim"] = { 20, 10, 48, 1035 },
			["Drogon|immerseus"] = { 7, 16, 14, 752 },
			["Reckington|raden"] = { 20, 3, 23, 520 },
			["Tharealnerds|pagle"] = { 7, 16, -13, 752 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 519 },
			["Atreyuz|galakras"] = { 8, 14, -63, 643 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 655 },
			["Møønzx|galakras"] = { 18, 3, 67, 955 },
			["Guanyîn|raden"] = { 13, 6, 61, 586 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 585 },
			["Sheerwill|pagle"] = { 14, 1, 42, 1192 },
			["Arator|nazgrim"] = { 10, 4, 40, 1030 },
			["Icarryhim|galakras"] = { 10, 4, 32, 744 },
			["Stattic|arugal-au"] = { 7, 4, 23, 501 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 346 },
			["Atiko|galakras"] = { 9, 1, 58, 576 },
			["Ðmac|immerseus"] = { 3, 7, -50, 695 },
			["Gelonad|raden"] = { 6, 4, 4, 808 },
			["Horniaf|pagle"] = { 3, 7, -67, 695 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 612 },
			["Nilio|raden"] = { 5, 4, 30, 647 },
			["Reckology|raden"] = { 6, 3, 13, 612 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 552 },
			["Glinna|raden"] = { 4, 3, 20, 974 },
			["Jackelinc|pagle"] = { 4, 3, 57, 913 },
			["Plum|raden"] = { 4, 3, 17, 774 },
			["Sponsor|raden"] = { 2, 5, -51, 917 },
			["Tamerak|raden"] = { 4, 3, 20, 774 },
			["Youcutebb|raden"] = { 2, 5, -46, 916 },
			["Pablosanchez|raden"] = { 3, 3, 12, 807 },
			["Donceno|nazgrim"] = { 2, 3, 2, 806 },
			["Gomorrh|raden"] = { 5, 0, 81, 1397 },
			["Afekz|immerseus"] = { 1, 2, 6, 647 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 774 },
			["Jujubeanz|raden"] = { 3, 0, 25, 721 },
			["Jung|immerseus"] = { 1, 2, 9, 1260 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 736 },
			["Strikebike|pagle"] = { 2, 1, 45, 735 },
			["Bobdabull|pagle"] = { 1, 1, 15, 797 },
			["Dat|raden"] = { 0, 2, 0, 952 },
			["Kamikylol|pagle"] = { 2, 0, 24, 1116 },
			["Mufasaz|pagle"] = { 1, 1, 6, 835 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 949 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 1118 },
			["Savagedruid|pagle"] = { 1, 1, 5, 814 },
			["Statticw|arugal-au"] = { 1, 1, 2, 637 },
			["Drazzuh|pagle"] = { 0, 1, -8, 774 },
			["Headbusterz|pagle"] = { 0, 1, -7, 825 },
			["Herroo|galakras"] = { 0, 1, 0, 938 },
			["Reflex|raden"] = { 0, 1, 0, 925 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1006 },
		},
	},
}

