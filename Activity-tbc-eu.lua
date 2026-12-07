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
	built = 1796666360,
	builtText = "2026-12-07 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 5, 1, 44, 16 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 45 },
			["Shadøwsfall|thunderstrike"] = { 1, 0, 5, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Luxani|spineshatter"] = { 8, 2, -14, 91 },
			["Weavex|spineshatter"] = { 8, 2, -12, 70 },
			["Defaulto|spineshatter"] = { 8, 0, 25, 154 },
			["Visender|spineshatter"] = { 8, 0, 56, 69 },
			["Ellilol|thunderstrike"] = { 5, 1, 44, 16 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 72 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 45 },
			["Skullords|spineshatter"] = { 0, 2, -12, 102 },
			["Shadøwsfall|thunderstrike"] = { 1, 0, 5, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 154 },
			["Visender|spineshatter"] = { 12, 0, 92, 69 },
			["Luxani|spineshatter"] = { 8, 2, -14, 91 },
			["Weavex|spineshatter"] = { 8, 2, -12, 70 },
			["Ellilol|thunderstrike"] = { 5, 1, 44, 16 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 72 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 45 },
			["Skullords|spineshatter"] = { 0, 2, -12, 102 },
			["Shadøwsfall|thunderstrike"] = { 1, 0, 5, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 154 },
			["Visender|spineshatter"] = { 12, 0, 92, 69 },
			["Luxani|spineshatter"] = { 8, 2, -14, 91 },
			["Weavex|spineshatter"] = { 8, 2, -12, 70 },
			["Ellilol|thunderstrike"] = { 5, 1, 44, 16 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 72 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 45 },
			["Skullords|spineshatter"] = { 0, 2, -12, 102 },
			["Shadøwsfall|thunderstrike"] = { 1, 0, 5, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 17, 6, 56, 154 },
			["Clivv|spineshatter"] = { 10, 12, -39, 1053 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 1053 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 1338 },
			["Darkmid|spineshatter"] = { 12, 4, 45, 1385 },
			["Tomatohead|spineshatter"] = { 12, 4, -83, 1385 },
			["Trongodx|spineshatter"] = { 10, 4, 61, 1339 },
			["Visender|spineshatter"] = { 12, 0, 92, 69 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 1079 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 1079 },
			["Forksache|spineshatter"] = { 6, 4, -14, 1280 },
			["Luxani|spineshatter"] = { 8, 2, -14, 91 },
			["Nennx|spineshatter"] = { 6, 4, 0, 1279 },
			["Weavex|spineshatter"] = { 8, 2, -12, 70 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 1305 },
			["Skullords|spineshatter"] = { 4, 3, -2, 102 },
			["Ellilol|thunderstrike"] = { 5, 1, 44, 16 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 1281 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 1038 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 1125 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 1047 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 1125 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 72 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 45 },
			["Rápp|spineshatter"] = { 0, 2, -23, 1305 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 1125 },
			["Shadøwsfall|thunderstrike"] = { 1, 0, 5, 45 },
		},
	},
}

