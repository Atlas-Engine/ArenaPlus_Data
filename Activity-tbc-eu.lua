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
	built = 1796583564,
	builtText = "2026-12-06 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 12, 4, 45, 5 },
			["Tomatohead|spineshatter"] = { 12, 4, -83, 5 },
			["Defaulto|spineshatter"] = { 5, 6, 15, 59 },
			["Trongodx|spineshatter"] = { 5, 4, 16, 8 },
			["Timertx|thunderstrike"] = { 1, 4, -18, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 60 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 59 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 5 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 5 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 122 },
			["Dominus|spineshatter"] = { 7, 10, -33, 121 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 30 },
			["Trongodx|spineshatter"] = { 7, 8, -17, 8 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 105 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 169 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 60 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 59 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 5 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 5 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 122 },
			["Dominus|spineshatter"] = { 7, 10, -33, 121 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 30 },
			["Trongodx|spineshatter"] = { 7, 8, -17, 8 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 105 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 169 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 60 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 59 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 5 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 5 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 122 },
			["Dominus|spineshatter"] = { 7, 10, -33, 121 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 30 },
			["Trongodx|spineshatter"] = { 7, 8, -17, 8 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 105 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 169 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 60 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 59 },
			["Clivv|spineshatter"] = { 16, 17, 17, 1071 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 1043 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1016 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1016 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 5 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 1194 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 5 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 1218 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 1005 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1005 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 1185 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 122 },
			["Dominus|spineshatter"] = { 7, 10, -33, 121 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 1022 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 1023 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 30 },
			["Trongodx|spineshatter"] = { 7, 8, -17, 8 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 1185 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 1185 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 105 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 169 },
			["Skullords|spineshatter"] = { 7, 3, 31, 1322 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 1150 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 1112 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1005 },
			["Qusy|spineshatter"] = { 0, 1, -15, 1185 },
		},
	},
}

