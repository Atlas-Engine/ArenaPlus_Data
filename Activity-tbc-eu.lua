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
	built = 1796579962,
	builtText = "2026-12-06 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 20, 5, 145, 45 },
			["Defaulto|spineshatter"] = { 20, 5, 184, 44 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 45 },
			["Timertx|thunderstrike"] = { 4, 7, -22, 45 },
			["Darkmid|spineshatter"] = { 5, 1, 33, 45 },
			["Tomatohead|spineshatter"] = { 5, 1, -21, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 20, 5, 145, 45 },
			["Defaulto|spineshatter"] = { 20, 5, 184, 44 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 62 },
			["Dominus|spineshatter"] = { 7, 10, -33, 61 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 45 },
			["Timertx|thunderstrike"] = { 4, 7, -22, 45 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 109 },
			["Darkmid|spineshatter"] = { 5, 1, 33, 45 },
			["Tomatohead|spineshatter"] = { 5, 1, -21, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 20, 5, 145, 45 },
			["Defaulto|spineshatter"] = { 20, 5, 184, 44 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 62 },
			["Dominus|spineshatter"] = { 7, 10, -33, 61 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 45 },
			["Timertx|thunderstrike"] = { 4, 7, -22, 45 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 109 },
			["Darkmid|spineshatter"] = { 5, 1, 33, 45 },
			["Tomatohead|spineshatter"] = { 5, 1, -21, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 20, 5, 145, 45 },
			["Defaulto|spineshatter"] = { 20, 5, 184, 44 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 62 },
			["Dominus|spineshatter"] = { 7, 10, -33, 61 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 45 },
			["Timertx|thunderstrike"] = { 4, 7, -22, 45 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 109 },
			["Darkmid|spineshatter"] = { 5, 1, 33, 45 },
			["Tomatohead|spineshatter"] = { 5, 1, -21, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 1011 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 983 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 956 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 956 },
			["Amarol|spineshatter"] = { 20, 5, 145, 45 },
			["Defaulto|spineshatter"] = { 20, 5, 184, 44 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 1134 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 1158 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 945 },
			["Riotx|spineshatter"] = { 13, 6, -14, 945 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 1125 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 62 },
			["Dominus|spineshatter"] = { 7, 10, -33, 61 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 962 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 963 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 1125 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 1125 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 45 },
			["Timertx|thunderstrike"] = { 4, 7, -22, 45 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 109 },
			["Skullords|spineshatter"] = { 7, 3, 31, 1262 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 1090 },
			["Darkmid|spineshatter"] = { 5, 1, 33, 45 },
			["Tomatohead|spineshatter"] = { 5, 1, -21, 45 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 1052 },
			["Halfling|spineshatter"] = { 1, 1, -8, 945 },
			["Qusy|spineshatter"] = { 0, 1, -15, 1125 },
		},
	},
}

