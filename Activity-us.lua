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
	built = 1796993988,
	builtText = "2026-12-11 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 46 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 46 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 11, 34, 196 },
			["Musician|raden"] = { 8, 11, -64, 199 },
			["Stealurgirl|raden"] = { 8, 11, -64, 200 },
			["Lunchmeat|nazgrim"] = { 3, 10, -31, 46 },
			["Stattic|arugal-au"] = { 7, 4, 23, 201 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 46 },
			["Atiko|galakras"] = { 9, 1, 58, 276 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 312 },
			["Reckology|raden"] = { 6, 3, 13, 312 },
			["Atreyuz|galakras"] = { 4, 4, 5, 343 },
			["Dankenbrew|lei-shen"] = { 4, 4, 5, 355 },
			["Guanyîn|raden"] = { 6, 2, 32, 286 },
			["Raijinkumax|pagle"] = { 6, 2, 40, 285 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 252 },
			["Reckington|raden"] = { 4, 2, -35, 219 },
			["Xntrixxz|arugal-au"] = { 4, 2, -35, 219 },
			["Afekz|immerseus"] = { 1, 2, 6, 347 },
			["Nilio|raden"] = { 0, 3, -22, 347 },
			["Statticw|arugal-au"] = { 1, 1, 2, 337 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 29, 31, -3, 196 },
			["Musician|raden"] = { 26, 27, -81, 199 },
			["Stealurgirl|raden"] = { 26, 27, -81, 200 },
			["Lunchmeat|nazgrim"] = { 20, 30, -51, 46 },
			["Reckington|raden"] = { 20, 3, 23, 219 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 219 },
			["Atreyuz|galakras"] = { 8, 14, -63, 343 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 355 },
			["Guanyîn|raden"] = { 13, 6, 61, 286 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 285 },
			["Drogon|immerseus"] = { 7, 11, 42, 452 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 452 },
			["Icarryhim|galakras"] = { 10, 4, 32, 444 },
			["Stattic|arugal-au"] = { 7, 4, 23, 201 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 46 },
			["Atiko|galakras"] = { 9, 1, 58, 276 },
			["Ðmac|immerseus"] = { 3, 7, -50, 395 },
			["Gelonad|raden"] = { 6, 4, 4, 508 },
			["Horniaf|pagle"] = { 3, 7, -67, 395 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 312 },
			["Nilio|raden"] = { 5, 4, 30, 347 },
			["Reckology|raden"] = { 6, 3, 13, 312 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 252 },
			["Glinna|raden"] = { 4, 3, 20, 674 },
			["Jackelinc|pagle"] = { 4, 3, 57, 613 },
			["Plum|raden"] = { 4, 3, 17, 474 },
			["Sponsor|raden"] = { 2, 5, -51, 617 },
			["Tamerak|raden"] = { 4, 3, 20, 474 },
			["Youcutebb|raden"] = { 2, 5, -46, 616 },
			["Pablosanchez|raden"] = { 3, 3, 12, 507 },
			["Donceno|nazgrim"] = { 2, 3, 2, 506 },
			["Afekz|immerseus"] = { 1, 2, 6, 347 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 474 },
			["Jujubeanz|raden"] = { 3, 0, 25, 421 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 436 },
			["Strikebike|pagle"] = { 2, 1, 45, 435 },
			["Bobdabull|pagle"] = { 1, 1, 15, 497 },
			["Dat|raden"] = { 0, 2, 0, 652 },
			["Møønzx|galakras"] = { 2, 0, 3, 655 },
			["Mufasaz|pagle"] = { 1, 1, 6, 535 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 649 },
			["Savagedruid|pagle"] = { 1, 1, 5, 514 },
			["Statticw|arugal-au"] = { 1, 1, 2, 337 },
			["Drazzuh|pagle"] = { 0, 1, -8, 474 },
			["Headbusterz|pagle"] = { 0, 1, -7, 525 },
			["Herroo|galakras"] = { 0, 1, 0, 638 },
			["Reflex|raden"] = { 0, 1, 0, 625 },
			["Slumpfoo|raden"] = { 0, 1, -8, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 46 },
			["Zuragoo|pagle"] = { 29, 31, -3, 196 },
			["Musician|raden"] = { 26, 27, -81, 199 },
			["Stealurgirl|raden"] = { 26, 27, -81, 200 },
			["Regd|nazgrim"] = { 20, 10, 48, 735 },
			["Drogon|immerseus"] = { 7, 16, 14, 452 },
			["Reckington|raden"] = { 20, 3, 23, 219 },
			["Tharealnerds|pagle"] = { 7, 16, -13, 452 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 219 },
			["Atreyuz|galakras"] = { 8, 14, -63, 343 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 355 },
			["Møønzx|galakras"] = { 18, 3, 67, 655 },
			["Guanyîn|raden"] = { 13, 6, 61, 286 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 285 },
			["Sheerwill|pagle"] = { 14, 1, 42, 892 },
			["Arator|nazgrim"] = { 10, 4, 40, 730 },
			["Icarryhim|galakras"] = { 10, 4, 32, 444 },
			["Stattic|arugal-au"] = { 7, 4, 23, 201 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 46 },
			["Atiko|galakras"] = { 9, 1, 58, 276 },
			["Ðmac|immerseus"] = { 3, 7, -50, 395 },
			["Gelonad|raden"] = { 6, 4, 4, 508 },
			["Horniaf|pagle"] = { 3, 7, -67, 395 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 312 },
			["Nilio|raden"] = { 5, 4, 30, 347 },
			["Reckology|raden"] = { 6, 3, 13, 312 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 252 },
			["Glinna|raden"] = { 4, 3, 20, 674 },
			["Jackelinc|pagle"] = { 4, 3, 57, 613 },
			["Plum|raden"] = { 4, 3, 17, 474 },
			["Sponsor|raden"] = { 2, 5, -51, 617 },
			["Tamerak|raden"] = { 4, 3, 20, 474 },
			["Youcutebb|raden"] = { 2, 5, -46, 616 },
			["Pablosanchez|raden"] = { 3, 3, 12, 507 },
			["Donceno|nazgrim"] = { 2, 3, 2, 506 },
			["Gomorrh|raden"] = { 5, 0, 81, 1097 },
			["Afekz|immerseus"] = { 1, 2, 6, 347 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 474 },
			["Jujubeanz|raden"] = { 3, 0, 25, 421 },
			["Jung|immerseus"] = { 1, 2, 9, 960 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 436 },
			["Strikebike|pagle"] = { 2, 1, 45, 435 },
			["Bobdabull|pagle"] = { 1, 1, 15, 497 },
			["Dat|raden"] = { 0, 2, 0, 652 },
			["Kamikylol|pagle"] = { 2, 0, 24, 815 },
			["Mufasaz|pagle"] = { 1, 1, 6, 535 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 649 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 818 },
			["Savagedruid|pagle"] = { 1, 1, 5, 514 },
			["Statticw|arugal-au"] = { 1, 1, 2, 337 },
			["Drazzuh|pagle"] = { 0, 1, -8, 474 },
			["Headbusterz|pagle"] = { 0, 1, -7, 525 },
			["Herroo|galakras"] = { 0, 1, 0, 638 },
			["Reflex|raden"] = { 0, 1, 0, 625 },
			["Slumpfoo|raden"] = { 0, 1, -8, 706 },
		},
	},
}

