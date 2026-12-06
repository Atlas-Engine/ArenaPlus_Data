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
	built = 1796590761,
	builtText = "2026-12-06 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 6, 4, -14, 20 },
			["Nennx|spineshatter"] = { 6, 4, 0, 19 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 45 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 21 },
			["Rápp|spineshatter"] = { 0, 2, -23, 45 },
			["Skullords|spineshatter"] = { 1, 0, 9, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 78 },
			["Darkmid|spineshatter"] = { 12, 4, 45, 125 },
			["Tomatohead|spineshatter"] = { 12, 4, -83, 125 },
			["Trongodx|spineshatter"] = { 10, 4, 61, 79 },
			["Defaulto|spineshatter"] = { 5, 6, 15, 179 },
			["Forksache|spineshatter"] = { 6, 4, -14, 20 },
			["Nennx|spineshatter"] = { 6, 4, 0, 19 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 45 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 21 },
			["Rápp|spineshatter"] = { 0, 2, -23, 45 },
			["Skullords|spineshatter"] = { 1, 0, 9, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 180 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 179 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 125 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 125 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 78 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 79 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 242 },
			["Dominus|spineshatter"] = { 7, 10, -33, 241 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 225 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 289 },
			["Forksache|spineshatter"] = { 6, 4, -14, 20 },
			["Nennx|spineshatter"] = { 6, 4, 0, 19 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 45 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 21 },
			["Rápp|spineshatter"] = { 0, 2, -23, 45 },
			["Skullords|spineshatter"] = { 1, 0, 9, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 180 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 179 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 125 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 125 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 78 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 79 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 242 },
			["Dominus|spineshatter"] = { 7, 10, -33, 241 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 225 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 289 },
			["Forksache|spineshatter"] = { 6, 4, -14, 20 },
			["Nennx|spineshatter"] = { 6, 4, 0, 19 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 45 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 21 },
			["Rápp|spineshatter"] = { 0, 2, -23, 45 },
			["Skullords|spineshatter"] = { 1, 0, 9, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 180 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 179 },
			["Clivv|spineshatter"] = { 16, 17, 17, 1191 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 1163 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 1136 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 1136 },
			["Aethèl|spineshatter"] = { 15, 8, -22, 21 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 125 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 125 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 78 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 79 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 1125 },
			["Riotx|spineshatter"] = { 13, 6, -14, 1125 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 1305 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 242 },
			["Dominus|spineshatter"] = { 7, 10, -33, 241 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 1142 },
			["Panicspank|spineshatter"] = { 7, 9, -39, 1314 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 1143 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 1305 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 1305 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 225 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 289 },
			["Forksache|spineshatter"] = { 6, 4, -14, 20 },
			["Nennx|spineshatter"] = { 6, 4, 0, 19 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 1270 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 45 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 1232 },
			["Halfling|spineshatter"] = { 1, 1, -8, 1125 },
			["Rápp|spineshatter"] = { 0, 2, -23, 45 },
			["Qusy|spineshatter"] = { 0, 1, -15, 1305 },
			["Skullords|spineshatter"] = { 1, 0, 9, 45 },
		},
	},
}

