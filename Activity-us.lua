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
	built = 1797001192,
	builtText = "2026-12-11 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 166 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 11, 34, 316 },
			["Musician|raden"] = { 8, 11, -64, 320 },
			["Stealurgirl|raden"] = { 8, 11, -64, 320 },
			["Lunchmeat|nazgrim"] = { 3, 10, -31, 166 },
			["Stattic|arugal-au"] = { 7, 4, 23, 321 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 166 },
			["Reckington|raden"] = { 4, 2, -35, 340 },
			["Xntrixxz|arugal-au"] = { 4, 2, -35, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 26, 27, -81, 320 },
			["Stealurgirl|raden"] = { 26, 27, -81, 320 },
			["Zuragoo|pagle"] = { 24, 28, -33, 316 },
			["Lunchmeat|nazgrim"] = { 20, 30, -51, 166 },
			["Reckington|raden"] = { 20, 3, 23, 340 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 339 },
			["Atreyuz|galakras"] = { 8, 14, -63, 463 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 475 },
			["Guanyîn|raden"] = { 13, 6, 61, 406 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 405 },
			["Drogon|immerseus"] = { 7, 11, 42, 572 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 572 },
			["Icarryhim|galakras"] = { 10, 4, 32, 564 },
			["Stattic|arugal-au"] = { 7, 4, 23, 321 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 166 },
			["Atiko|galakras"] = { 9, 1, 58, 396 },
			["Ðmac|immerseus"] = { 3, 7, -50, 515 },
			["Gelonad|raden"] = { 6, 4, 4, 628 },
			["Horniaf|pagle"] = { 3, 7, -67, 515 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 432 },
			["Nilio|raden"] = { 5, 4, 30, 467 },
			["Reckology|raden"] = { 6, 3, 13, 432 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 372 },
			["Plum|raden"] = { 4, 3, 17, 594 },
			["Tamerak|raden"] = { 4, 3, 20, 594 },
			["Pablosanchez|raden"] = { 3, 3, 12, 627 },
			["Donceno|nazgrim"] = { 2, 3, 2, 626 },
			["Afekz|immerseus"] = { 1, 2, 6, 467 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 594 },
			["Jujubeanz|raden"] = { 3, 0, 25, 541 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 556 },
			["Strikebike|pagle"] = { 2, 1, 45, 555 },
			["Bobdabull|pagle"] = { 1, 1, 15, 617 },
			["Mufasaz|pagle"] = { 1, 1, 6, 655 },
			["Savagedruid|pagle"] = { 1, 1, 5, 634 },
			["Statticw|arugal-au"] = { 1, 1, 2, 457 },
			["Drazzuh|pagle"] = { 0, 1, -8, 594 },
			["Headbusterz|pagle"] = { 0, 1, -7, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 166 },
			["Zuragoo|pagle"] = { 29, 31, -3, 316 },
			["Musician|raden"] = { 26, 27, -81, 320 },
			["Stealurgirl|raden"] = { 26, 27, -81, 320 },
			["Regd|nazgrim"] = { 20, 10, 48, 855 },
			["Drogon|immerseus"] = { 7, 16, 14, 572 },
			["Reckington|raden"] = { 20, 3, 23, 340 },
			["Tharealnerds|pagle"] = { 7, 16, -13, 572 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 339 },
			["Atreyuz|galakras"] = { 8, 14, -63, 463 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 475 },
			["Møønzx|galakras"] = { 18, 3, 67, 775 },
			["Guanyîn|raden"] = { 13, 6, 61, 406 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 405 },
			["Sheerwill|pagle"] = { 14, 1, 42, 1012 },
			["Arator|nazgrim"] = { 10, 4, 40, 850 },
			["Icarryhim|galakras"] = { 10, 4, 32, 564 },
			["Stattic|arugal-au"] = { 7, 4, 23, 321 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 166 },
			["Atiko|galakras"] = { 9, 1, 58, 396 },
			["Ðmac|immerseus"] = { 3, 7, -50, 515 },
			["Gelonad|raden"] = { 6, 4, 4, 628 },
			["Horniaf|pagle"] = { 3, 7, -67, 515 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 432 },
			["Nilio|raden"] = { 5, 4, 30, 467 },
			["Reckology|raden"] = { 6, 3, 13, 432 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 372 },
			["Glinna|raden"] = { 4, 3, 20, 794 },
			["Jackelinc|pagle"] = { 4, 3, 57, 733 },
			["Plum|raden"] = { 4, 3, 17, 594 },
			["Sponsor|raden"] = { 2, 5, -51, 737 },
			["Tamerak|raden"] = { 4, 3, 20, 594 },
			["Youcutebb|raden"] = { 2, 5, -46, 736 },
			["Pablosanchez|raden"] = { 3, 3, 12, 627 },
			["Donceno|nazgrim"] = { 2, 3, 2, 626 },
			["Gomorrh|raden"] = { 5, 0, 81, 1217 },
			["Afekz|immerseus"] = { 1, 2, 6, 467 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 594 },
			["Jujubeanz|raden"] = { 3, 0, 25, 541 },
			["Jung|immerseus"] = { 1, 2, 9, 1080 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 556 },
			["Strikebike|pagle"] = { 2, 1, 45, 555 },
			["Bobdabull|pagle"] = { 1, 1, 15, 617 },
			["Dat|raden"] = { 0, 2, 0, 772 },
			["Kamikylol|pagle"] = { 2, 0, 24, 936 },
			["Mufasaz|pagle"] = { 1, 1, 6, 655 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 770 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 938 },
			["Savagedruid|pagle"] = { 1, 1, 5, 634 },
			["Statticw|arugal-au"] = { 1, 1, 2, 457 },
			["Drazzuh|pagle"] = { 0, 1, -8, 594 },
			["Headbusterz|pagle"] = { 0, 1, -7, 645 },
			["Herroo|galakras"] = { 0, 1, 0, 758 },
			["Reflex|raden"] = { 0, 1, 0, 745 },
			["Slumpfoo|raden"] = { 0, 1, -8, 826 },
		},
	},
}

