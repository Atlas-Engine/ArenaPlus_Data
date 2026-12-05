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
	built = 1796468359,
	builtText = "2026-12-05 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 636 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 636 },
			["Primár|spineshatter"] = { 14, 12, -45, 691 },
			["Therín|spineshatter"] = { 14, 12, -36, 691 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 712 },
			["Clivv|spineshatter"] = { 7, 7, 19, 602 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 589 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 720 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 641 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 705 },
			["Skullords|spineshatter"] = { 4, 1, 22, 686 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 683 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 525 },
			["Vanty|spineshatter"] = { 0, 2, -20, 525 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 696 },
			["Wooders|spineshatter"] = { 1, 0, 6, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 636 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 636 },
			["Brubru|spineshatter"] = { 15, 18, -105, 763 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 765 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 641 },
			["Mblol|spineshatter"] = { 24, 8, -37, 857 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 828 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 846 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 845 },
			["Primár|spineshatter"] = { 14, 12, -45, 691 },
			["Therín|spineshatter"] = { 14, 12, -36, 691 },
			["Skullords|spineshatter"] = { 11, 14, -143, 686 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 712 },
			["Quernx|spineshatter"] = { 18, 4, 0, 815 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 814 },
			["Clivv|spineshatter"] = { 7, 7, 19, 602 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 589 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 823 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 720 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 885 },
			["Delivers|spineshatter"] = { 6, 4, -1, 932 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 743 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 823 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 705 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 912 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 1065 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 683 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 525 },
			["Vanty|spineshatter"] = { 0, 2, -20, 525 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 696 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 885 },
			["Wooders|spineshatter"] = { 1, 0, 6, 696 },
		},
	},
}

