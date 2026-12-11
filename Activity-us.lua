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
	built = 1796997593,
	builtText = "2026-12-11 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 106 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 11, 34, 256 },
			["Musician|raden"] = { 8, 11, -64, 260 },
			["Stealurgirl|raden"] = { 8, 11, -64, 260 },
			["Lunchmeat|nazgrim"] = { 3, 10, -31, 106 },
			["Stattic|arugal-au"] = { 7, 4, 23, 261 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 106 },
			["Atiko|galakras"] = { 9, 1, 58, 336 },
			["Guanyîn|raden"] = { 6, 2, 32, 346 },
			["Raijinkumax|pagle"] = { 6, 2, 40, 345 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 312 },
			["Reckington|raden"] = { 4, 2, -35, 280 },
			["Xntrixxz|arugal-au"] = { 4, 2, -35, 279 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 26, 27, -81, 260 },
			["Stealurgirl|raden"] = { 26, 27, -81, 260 },
			["Zuragoo|pagle"] = { 24, 28, -33, 256 },
			["Lunchmeat|nazgrim"] = { 20, 30, -51, 106 },
			["Reckington|raden"] = { 20, 3, 23, 280 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 279 },
			["Atreyuz|galakras"] = { 8, 14, -63, 403 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 415 },
			["Guanyîn|raden"] = { 13, 6, 61, 346 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 345 },
			["Drogon|immerseus"] = { 7, 11, 42, 512 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 512 },
			["Icarryhim|galakras"] = { 10, 4, 32, 505 },
			["Stattic|arugal-au"] = { 7, 4, 23, 261 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 106 },
			["Atiko|galakras"] = { 9, 1, 58, 336 },
			["Ðmac|immerseus"] = { 3, 7, -50, 455 },
			["Gelonad|raden"] = { 6, 4, 4, 568 },
			["Horniaf|pagle"] = { 3, 7, -67, 455 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 372 },
			["Nilio|raden"] = { 5, 4, 30, 407 },
			["Reckology|raden"] = { 6, 3, 13, 372 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 312 },
			["Jackelinc|pagle"] = { 4, 3, 57, 673 },
			["Plum|raden"] = { 4, 3, 17, 534 },
			["Sponsor|raden"] = { 2, 5, -51, 677 },
			["Tamerak|raden"] = { 4, 3, 20, 534 },
			["Youcutebb|raden"] = { 2, 5, -46, 676 },
			["Pablosanchez|raden"] = { 3, 3, 12, 567 },
			["Donceno|nazgrim"] = { 2, 3, 2, 566 },
			["Afekz|immerseus"] = { 1, 2, 6, 407 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 534 },
			["Jujubeanz|raden"] = { 3, 0, 25, 481 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 496 },
			["Strikebike|pagle"] = { 2, 1, 45, 495 },
			["Bobdabull|pagle"] = { 1, 1, 15, 557 },
			["Dat|raden"] = { 0, 2, 0, 712 },
			["Møønzx|galakras"] = { 2, 0, 3, 715 },
			["Mufasaz|pagle"] = { 1, 1, 6, 595 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 710 },
			["Savagedruid|pagle"] = { 1, 1, 5, 574 },
			["Statticw|arugal-au"] = { 1, 1, 2, 397 },
			["Drazzuh|pagle"] = { 0, 1, -8, 534 },
			["Headbusterz|pagle"] = { 0, 1, -7, 585 },
			["Herroo|galakras"] = { 0, 1, 0, 698 },
			["Reflex|raden"] = { 0, 1, 0, 685 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 106 },
			["Zuragoo|pagle"] = { 29, 31, -3, 256 },
			["Musician|raden"] = { 26, 27, -81, 260 },
			["Stealurgirl|raden"] = { 26, 27, -81, 260 },
			["Regd|nazgrim"] = { 20, 10, 48, 795 },
			["Drogon|immerseus"] = { 7, 16, 14, 512 },
			["Reckington|raden"] = { 20, 3, 23, 280 },
			["Tharealnerds|pagle"] = { 7, 16, -13, 512 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 279 },
			["Atreyuz|galakras"] = { 8, 14, -63, 403 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 415 },
			["Møønzx|galakras"] = { 18, 3, 67, 715 },
			["Guanyîn|raden"] = { 13, 6, 61, 346 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 345 },
			["Sheerwill|pagle"] = { 14, 1, 42, 952 },
			["Arator|nazgrim"] = { 10, 4, 40, 791 },
			["Icarryhim|galakras"] = { 10, 4, 32, 505 },
			["Stattic|arugal-au"] = { 7, 4, 23, 261 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 106 },
			["Atiko|galakras"] = { 9, 1, 58, 336 },
			["Ðmac|immerseus"] = { 3, 7, -50, 455 },
			["Gelonad|raden"] = { 6, 4, 4, 568 },
			["Horniaf|pagle"] = { 3, 7, -67, 455 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 372 },
			["Nilio|raden"] = { 5, 4, 30, 407 },
			["Reckology|raden"] = { 6, 3, 13, 372 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 312 },
			["Glinna|raden"] = { 4, 3, 20, 734 },
			["Jackelinc|pagle"] = { 4, 3, 57, 673 },
			["Plum|raden"] = { 4, 3, 17, 534 },
			["Sponsor|raden"] = { 2, 5, -51, 677 },
			["Tamerak|raden"] = { 4, 3, 20, 534 },
			["Youcutebb|raden"] = { 2, 5, -46, 676 },
			["Pablosanchez|raden"] = { 3, 3, 12, 567 },
			["Donceno|nazgrim"] = { 2, 3, 2, 566 },
			["Gomorrh|raden"] = { 5, 0, 81, 1157 },
			["Afekz|immerseus"] = { 1, 2, 6, 407 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 534 },
			["Jujubeanz|raden"] = { 3, 0, 25, 481 },
			["Jung|immerseus"] = { 1, 2, 9, 1020 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 496 },
			["Strikebike|pagle"] = { 2, 1, 45, 495 },
			["Bobdabull|pagle"] = { 1, 1, 15, 557 },
			["Dat|raden"] = { 0, 2, 0, 712 },
			["Kamikylol|pagle"] = { 2, 0, 24, 876 },
			["Mufasaz|pagle"] = { 1, 1, 6, 595 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 710 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 878 },
			["Savagedruid|pagle"] = { 1, 1, 5, 574 },
			["Statticw|arugal-au"] = { 1, 1, 2, 397 },
			["Drazzuh|pagle"] = { 0, 1, -8, 534 },
			["Headbusterz|pagle"] = { 0, 1, -7, 585 },
			["Herroo|galakras"] = { 0, 1, 0, 698 },
			["Reflex|raden"] = { 0, 1, 0, 685 },
			["Slumpfoo|raden"] = { 0, 1, -8, 766 },
		},
	},
}

