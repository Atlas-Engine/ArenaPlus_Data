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
	built = 1796587160,
	builtText = "2026-12-06 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 18 },
			["Trongodx|spineshatter"] = { 5, 0, 45, 19 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 120 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 119 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 65 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 65 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 18 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 19 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 90 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 120 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 119 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 65 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 65 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 18 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 19 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 182 },
			["Dominus|spineshatter"] = { 7, 10, -33, 181 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 90 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 165 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 229 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 120 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 119 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 65 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 65 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 18 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 19 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 182 },
			["Dominus|spineshatter"] = { 7, 10, -33, 181 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 90 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 165 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 229 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 120 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 119 },
			["Clivv|spineshatter"] = { 16, 17, 17, 1131 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 1103 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1076 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1076 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 65 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 1254 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 65 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 18 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 19 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 1278 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 1065 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1065 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 1245 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 182 },
			["Dominus|spineshatter"] = { 7, 10, -33, 181 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 1082 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 1083 },
			["Timertx|thunderstrike"] = { 5, 11, -40, 90 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 1245 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 1245 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 165 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 229 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 1210 },
			["Skullords|spineshatter"] = { 6, 3, 26, 1382 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 1172 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1065 },
			["Qusy|spineshatter"] = { 0, 1, -15, 1245 },
		},
	},
}

