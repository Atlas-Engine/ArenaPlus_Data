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
	built = 1796576364,
	builtText = "2026-12-06 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zalguu|spineshatter"] = { 4, 7, -16, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zalguu|spineshatter"] = { 4, 7, -16, 49 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zalguu|spineshatter"] = { 4, 7, -16, 49 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zalguu|spineshatter"] = { 4, 7, -16, 49 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 951 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 923 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 896 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 896 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 1074 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 1098 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 885 },
			["Riotx|spineshatter"] = { 13, 6, -14, 885 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 1065 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 902 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 903 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 1065 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 1065 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 49 },
			["Skullords|spineshatter"] = { 7, 3, 31, 1202 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 1030 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 992 },
			["Halfling|spineshatter"] = { 1, 1, -8, 885 },
			["Qusy|spineshatter"] = { 0, 1, -15, 1065 },
		},
	},
}

