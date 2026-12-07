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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1796623161,
	builtText = "2026-12-07 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 2, 9, -42, 333 },
			["Daisyqt|spineshatter"] = { 2, 9, -42, 333 },
			["Daddybeast|spineshatter"] = { 6, 2, 95, 359 },
			["Moscuerta|spineshatter"] = { 6, 2, 16, 359 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 318 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 327 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 12, -39, 333 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 333 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 618 },
			["Darkmid|spineshatter"] = { 12, 4, 45, 665 },
			["Tomatohead|spineshatter"] = { 12, 4, -83, 665 },
			["Trongodx|spineshatter"] = { 10, 4, 61, 619 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 359 },
			["Defaulto|spineshatter"] = { 5, 6, 15, 719 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 359 },
			["Forksache|spineshatter"] = { 6, 4, -14, 560 },
			["Nennx|spineshatter"] = { 6, 4, 0, 559 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 585 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 561 },
			["Skullords|spineshatter"] = { 4, 1, 10, 532 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 318 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 405 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 327 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 405 },
			["Rápp|spineshatter"] = { 0, 2, -23, 585 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 720 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 719 },
			["Clivv|spineshatter"] = { 10, 12, -39, 333 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 333 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 665 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 665 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 618 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 619 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 782 },
			["Dominus|spineshatter"] = { 7, 10, -33, 781 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 359 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 765 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 359 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 829 },
			["Forksache|spineshatter"] = { 6, 4, -14, 560 },
			["Nennx|spineshatter"] = { 6, 4, 0, 559 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 585 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 561 },
			["Skullords|spineshatter"] = { 4, 1, 10, 532 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 318 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 405 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 327 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 405 },
			["Rápp|spineshatter"] = { 0, 2, -23, 585 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 405 },
		},
	},
}

