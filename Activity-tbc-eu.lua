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
	built = 1796515165,
	builtText = "2026-12-05 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Anhedønia|spineshatter"] = { 11, 7, -143, 45 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 45 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 45 },
			["Clivv|spineshatter"] = { 6, 6, -1, 45 },
			["Daisyqt|spineshatter"] = { 6, 6, -1, 45 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 10 },
			["Panicspank|spineshatter"] = { 1, 2, -12, 54 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 27 },
			["Qusy|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aethèl|spineshatter"] = { 11, 7, -19, 78 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 45 },
			["Panicspank|spineshatter"] = { 7, 9, -39, 54 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 45 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 45 },
			["Clivv|spineshatter"] = { 6, 6, -1, 45 },
			["Daisyqt|spineshatter"] = { 6, 6, -1, 45 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 10 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 109 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 110 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 27 },
			["Qusy|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 12, 10, -30, 54 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 78 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 45 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 45 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 45 },
			["Clivv|spineshatter"] = { 6, 6, -1, 45 },
			["Daisyqt|spineshatter"] = { 6, 6, -1, 45 },
			["Skullords|spineshatter"] = { 7, 3, 31, 182 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 10 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 109 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 110 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 27 },
			["Qusy|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 12, 10, -30, 54 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 78 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 45 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 45 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 45 },
			["Clivv|spineshatter"] = { 6, 6, -1, 45 },
			["Daisyqt|spineshatter"] = { 6, 6, -1, 45 },
			["Skullords|spineshatter"] = { 7, 3, 31, 182 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 10 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 109 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 110 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 27 },
			["Qusy|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 11, 11, 15, 45 },
			["Daisyqt|spineshatter"] = { 11, 11, 15, 45 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 54 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 78 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 45 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 45 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 45 },
			["Skullords|spineshatter"] = { 7, 3, 31, 182 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 10 },
			["Orcabrina|spineshatter"] = { 3, 6, -35, 1416 },
			["Sustanøn|spineshatter"] = { 3, 6, -35, 1416 },
			["Druidcoachx|spineshatter"] = { 5, 1, 37, 1422 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 109 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 110 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 27 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1305 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1305 },
			["Qusy|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
}

