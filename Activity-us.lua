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
	built = 1797004791,
	builtText = "2026-12-11 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 226 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 24, 28, -33, 376 },
			["Lunchmeat|nazgrim"] = { 15, 27, -85, 226 },
			["Musician|raden"] = { 16, 23, -110, 380 },
			["Stealurgirl|raden"] = { 16, 23, -110, 380 },
			["Reckington|raden"] = { 20, 3, 23, 400 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 399 },
			["Dankenbrew|lei-shen"] = { 6, 12, -58, 535 },
			["Drogon|immerseus"] = { 6, 9, 36, 632 },
			["Tharealnerds|pagle"] = { 6, 9, 21, 632 },
			["Atreyuz|galakras"] = { 6, 8, -15, 523 },
			["Icarryhim|galakras"] = { 9, 4, 26, 624 },
			["Stattic|arugal-au"] = { 7, 4, 23, 381 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 226 },
			["Atiko|galakras"] = { 9, 1, 58, 456 },
			["Ðmac|immerseus"] = { 3, 7, -50, 575 },
			["Gelonad|raden"] = { 6, 4, 4, 688 },
			["Horniaf|pagle"] = { 3, 7, -67, 575 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 492 },
			["Nilio|raden"] = { 5, 4, 30, 527 },
			["Reckology|raden"] = { 6, 3, 13, 492 },
			["Guanyîn|raden"] = { 6, 2, 32, 466 },
			["Raijinkumax|pagle"] = { 6, 2, 40, 465 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 432 },
			["Plum|raden"] = { 4, 3, 17, 654 },
			["Tamerak|raden"] = { 4, 3, 20, 654 },
			["Donceno|nazgrim"] = { 2, 3, 2, 686 },
			["Afekz|immerseus"] = { 1, 2, 6, 527 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 654 },
			["Jujubeanz|raden"] = { 3, 0, 25, 601 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 616 },
			["Strikebike|pagle"] = { 2, 1, 45, 615 },
			["Bobdabull|pagle"] = { 1, 1, 15, 677 },
			["Mufasaz|pagle"] = { 1, 1, 6, 715 },
			["Pablosanchez|raden"] = { 0, 2, -17, 687 },
			["Savagedruid|pagle"] = { 1, 1, 5, 694 },
			["Statticw|arugal-au"] = { 1, 1, 2, 517 },
			["Drazzuh|pagle"] = { 0, 1, -8, 654 },
			["Headbusterz|pagle"] = { 0, 1, -7, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 226 },
			["Zuragoo|pagle"] = { 29, 31, -3, 376 },
			["Musician|raden"] = { 26, 27, -81, 380 },
			["Stealurgirl|raden"] = { 26, 27, -81, 380 },
			["Regd|nazgrim"] = { 20, 10, 48, 915 },
			["Drogon|immerseus"] = { 7, 16, 14, 632 },
			["Reckington|raden"] = { 20, 3, 23, 400 },
			["Tharealnerds|pagle"] = { 7, 16, -13, 632 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 399 },
			["Atreyuz|galakras"] = { 8, 14, -63, 523 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 535 },
			["Møønzx|galakras"] = { 18, 3, 67, 835 },
			["Guanyîn|raden"] = { 13, 6, 61, 466 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 465 },
			["Sheerwill|pagle"] = { 14, 1, 42, 1072 },
			["Arator|nazgrim"] = { 10, 4, 40, 910 },
			["Icarryhim|galakras"] = { 10, 4, 32, 624 },
			["Stattic|arugal-au"] = { 7, 4, 23, 381 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 226 },
			["Atiko|galakras"] = { 9, 1, 58, 456 },
			["Ðmac|immerseus"] = { 3, 7, -50, 575 },
			["Gelonad|raden"] = { 6, 4, 4, 688 },
			["Horniaf|pagle"] = { 3, 7, -67, 575 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 492 },
			["Nilio|raden"] = { 5, 4, 30, 527 },
			["Reckology|raden"] = { 6, 3, 13, 492 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 432 },
			["Glinna|raden"] = { 4, 3, 20, 854 },
			["Jackelinc|pagle"] = { 4, 3, 57, 793 },
			["Plum|raden"] = { 4, 3, 17, 654 },
			["Sponsor|raden"] = { 2, 5, -51, 797 },
			["Tamerak|raden"] = { 4, 3, 20, 654 },
			["Youcutebb|raden"] = { 2, 5, -46, 796 },
			["Pablosanchez|raden"] = { 3, 3, 12, 687 },
			["Donceno|nazgrim"] = { 2, 3, 2, 686 },
			["Gomorrh|raden"] = { 5, 0, 81, 1277 },
			["Afekz|immerseus"] = { 1, 2, 6, 527 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 654 },
			["Jujubeanz|raden"] = { 3, 0, 25, 601 },
			["Jung|immerseus"] = { 1, 2, 9, 1140 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 616 },
			["Strikebike|pagle"] = { 2, 1, 45, 615 },
			["Bobdabull|pagle"] = { 1, 1, 15, 677 },
			["Dat|raden"] = { 0, 2, 0, 832 },
			["Kamikylol|pagle"] = { 2, 0, 24, 996 },
			["Mufasaz|pagle"] = { 1, 1, 6, 715 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 830 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 998 },
			["Savagedruid|pagle"] = { 1, 1, 5, 694 },
			["Statticw|arugal-au"] = { 1, 1, 2, 517 },
			["Drazzuh|pagle"] = { 0, 1, -8, 654 },
			["Headbusterz|pagle"] = { 0, 1, -7, 705 },
			["Herroo|galakras"] = { 0, 1, 0, 818 },
			["Reflex|raden"] = { 0, 1, 0, 805 },
			["Slumpfoo|raden"] = { 0, 1, -8, 886 },
		},
	},
}

