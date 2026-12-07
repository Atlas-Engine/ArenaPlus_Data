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
	built = 1796669963,
	builtText = "2026-12-07 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 56 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 58 },
			["Shadøwsfall|thunderstrike"] = { 7, 1, 59, 32 },
			["Ellilol|thunderstrike"] = { 2, 0, 16, 48 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 7 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Luxani|spineshatter"] = { 8, 2, -14, 151 },
			["Weavex|spineshatter"] = { 8, 2, -12, 130 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 32 },
			["Ellilol|thunderstrike"] = { 7, 1, 60, 48 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 56 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 58 },
			["Visender|spineshatter"] = { 8, 0, 56, 129 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 132 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 105 },
			["Skullords|spineshatter"] = { 0, 2, -12, 162 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 7 },
			["Sonickan|thunderstrike"] = { 1, 0, 2, 73 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 214 },
			["Visender|spineshatter"] = { 12, 0, 92, 129 },
			["Luxani|spineshatter"] = { 8, 2, -14, 151 },
			["Weavex|spineshatter"] = { 8, 2, -12, 130 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 32 },
			["Ellilol|thunderstrike"] = { 7, 1, 60, 48 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 56 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 58 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 132 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 105 },
			["Skullords|spineshatter"] = { 0, 2, -12, 162 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 7 },
			["Sonickan|thunderstrike"] = { 1, 0, 2, 73 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 214 },
			["Visender|spineshatter"] = { 12, 0, 92, 129 },
			["Luxani|spineshatter"] = { 8, 2, -14, 151 },
			["Weavex|spineshatter"] = { 8, 2, -12, 130 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 32 },
			["Ellilol|thunderstrike"] = { 7, 1, 60, 48 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 56 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 58 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 132 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 105 },
			["Skullords|spineshatter"] = { 0, 2, -12, 162 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 7 },
			["Sonickan|thunderstrike"] = { 1, 0, 2, 73 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 12, -39, 1113 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 1113 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 1398 },
			["Defaulto|spineshatter"] = { 12, 0, 41, 214 },
			["Visender|spineshatter"] = { 12, 0, 92, 129 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 1139 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 1139 },
			["Forksache|spineshatter"] = { 6, 4, -14, 1340 },
			["Luxani|spineshatter"] = { 8, 2, -14, 151 },
			["Nennx|spineshatter"] = { 6, 4, 0, 1339 },
			["Weavex|spineshatter"] = { 8, 2, -12, 130 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 32 },
			["Sonickan|thunderstrike"] = { 5, 4, 2, 73 },
			["Ellilol|thunderstrike"] = { 7, 1, 60, 48 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 56 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 58 },
			["Skullords|spineshatter"] = { 4, 3, -2, 162 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 1341 },
			["Trongodx|spineshatter"] = { 5, 0, 45, 1399 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 1098 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 1185 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 1108 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 1185 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 132 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 105 },
			["Rápp|spineshatter"] = { 0, 2, -23, 1365 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 1185 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 7 },
		},
	},
}

