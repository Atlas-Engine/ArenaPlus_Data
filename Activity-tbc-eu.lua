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
	built = 1796673561,
	builtText = "2026-12-07 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 43 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 8, 1, 64, 61 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 92 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 116 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 118 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 43 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 165 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 67 },
			["Sonickan|thunderstrike"] = { 1, 0, 2, 133 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 274 },
			["Visender|spineshatter"] = { 12, 0, 92, 189 },
			["Luxani|spineshatter"] = { 8, 2, -14, 211 },
			["Weavex|spineshatter"] = { 8, 2, -12, 190 },
			["Ellilol|thunderstrike"] = { 8, 1, 64, 61 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 92 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 116 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 118 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 192 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 43 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 165 },
			["Skullords|spineshatter"] = { 0, 2, -12, 222 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 67 },
			["Sonickan|thunderstrike"] = { 1, 0, 2, 133 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 274 },
			["Visender|spineshatter"] = { 12, 0, 92, 189 },
			["Luxani|spineshatter"] = { 8, 2, -14, 211 },
			["Weavex|spineshatter"] = { 8, 2, -12, 190 },
			["Ellilol|thunderstrike"] = { 8, 1, 64, 61 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 92 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 116 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 118 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 192 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 43 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 165 },
			["Skullords|spineshatter"] = { 0, 2, -12, 222 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 67 },
			["Sonickan|thunderstrike"] = { 1, 0, 2, 133 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 12, -39, 1173 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 1173 },
			["Defaulto|spineshatter"] = { 12, 0, 41, 274 },
			["Visender|spineshatter"] = { 12, 0, 92, 189 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 1199 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 1199 },
			["Forksache|spineshatter"] = { 6, 4, -14, 1400 },
			["Luxani|spineshatter"] = { 8, 2, -14, 211 },
			["Nennx|spineshatter"] = { 6, 4, 0, 1399 },
			["Weavex|spineshatter"] = { 8, 2, -12, 190 },
			["Ellilol|thunderstrike"] = { 8, 1, 64, 61 },
			["Shadøwsfall|thunderstrike"] = { 8, 1, 64, 92 },
			["Sonickan|thunderstrike"] = { 5, 4, 2, 133 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 116 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 118 },
			["Skullords|spineshatter"] = { 4, 3, -2, 222 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 1401 },
			["Izabelyrg|spineshatter"] = { 4, 1, 13, 43 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 1245 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 1167 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 1245 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 192 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 165 },
			["Rápp|spineshatter"] = { 0, 2, -23, 1425 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 1245 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 67 },
		},
	},
}

