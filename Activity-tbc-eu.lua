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
	built = 1796677157,
	builtText = "2026-12-07 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 8, 10, 5, 2 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 45 },
			["Primár|spineshatter"] = { 10, 2, 85, 45 },
			["Delivers|spineshatter"] = { 6, 5, -11, 45 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 51 },
			["Ellilol|thunderstrike"] = { 6, 3, 47, 45 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 45 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 45 },
			["Tìes|spineshatter"] = { 2, 2, -15, 45 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 29 },
			["Nosoxx|thunderstrike"] = { 2, 1, 1, 44 },
			["Skullords|spineshatter"] = { 0, 3, -31, 45 },
			["Sonickan|thunderstrike"] = { 2, 1, 4, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 15, 11, 64, 2 },
			["Ellilol|thunderstrike"] = { 9, 3, 67, 45 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 45 },
			["Primár|spineshatter"] = { 10, 2, 85, 45 },
			["Delivers|spineshatter"] = { 6, 5, -11, 45 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 51 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 176 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 178 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 45 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 45 },
			["Tìes|spineshatter"] = { 2, 2, -15, 45 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 29 },
			["Nosoxx|thunderstrike"] = { 2, 1, 1, 44 },
			["Skullords|spineshatter"] = { 0, 3, -31, 45 },
			["Sonickan|thunderstrike"] = { 2, 1, 4, 45 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 103 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 127 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 16, 11, 69, 2 },
			["Ellilol|thunderstrike"] = { 14, 4, 111, 45 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 45 },
			["Primár|spineshatter"] = { 10, 2, 85, 45 },
			["Delivers|spineshatter"] = { 6, 5, -11, 45 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 51 },
			["Luxani|spineshatter"] = { 8, 2, -14, 271 },
			["Weavex|spineshatter"] = { 8, 2, -12, 250 },
			["Defaulto|spineshatter"] = { 8, 0, 25, 334 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 176 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 178 },
			["Visender|spineshatter"] = { 8, 0, 56, 249 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 45 },
			["Skullords|spineshatter"] = { 0, 5, -43, 45 },
			["Sonickan|thunderstrike"] = { 3, 1, 6, 45 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 45 },
			["Tìes|spineshatter"] = { 2, 2, -15, 45 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 29 },
			["Nosoxx|thunderstrike"] = { 2, 1, 1, 44 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 252 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 103 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 225 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 127 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 16, 11, 69, 2 },
			["Ellilol|thunderstrike"] = { 14, 4, 111, 45 },
			["Defaulto|spineshatter"] = { 12, 0, 41, 334 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 45 },
			["Primár|spineshatter"] = { 10, 2, 85, 45 },
			["Visender|spineshatter"] = { 12, 0, 92, 249 },
			["Delivers|spineshatter"] = { 6, 5, -11, 45 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 51 },
			["Luxani|spineshatter"] = { 8, 2, -14, 271 },
			["Weavex|spineshatter"] = { 8, 2, -12, 250 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 176 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 178 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 45 },
			["Skullords|spineshatter"] = { 0, 5, -43, 45 },
			["Sonickan|thunderstrike"] = { 3, 1, 6, 45 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 45 },
			["Tìes|spineshatter"] = { 2, 2, -15, 45 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 29 },
			["Nosoxx|thunderstrike"] = { 2, 1, 1, 44 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 252 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 103 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 225 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 127 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 16, 11, 69, 2 },
			["Clivv|spineshatter"] = { 10, 12, -39, 1233 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 1233 },
			["Ellilol|thunderstrike"] = { 14, 4, 111, 45 },
			["Defaulto|spineshatter"] = { 12, 0, 41, 334 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 45 },
			["Primár|spineshatter"] = { 10, 2, 85, 45 },
			["Visender|spineshatter"] = { 12, 0, 92, 249 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 1259 },
			["Delivers|spineshatter"] = { 6, 5, -11, 45 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 51 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 1259 },
			["Luxani|spineshatter"] = { 8, 2, -14, 271 },
			["Weavex|spineshatter"] = { 8, 2, -12, 250 },
			["Skullords|spineshatter"] = { 3, 6, -42, 45 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 176 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 178 },
			["Nutcracky|spineshatter"] = { 2, 4, -26, 45 },
			["Izabelyrg|spineshatter"] = { 4, 1, 13, 103 },
			["Sonickan|thunderstrike"] = { 3, 1, 6, 45 },
			["Stupidänimal|spineshatter"] = { 2, 2, -37, 45 },
			["Tìes|spineshatter"] = { 2, 2, -15, 45 },
			["Mfkaxx|spineshatter"] = { 0, 3, -39, 29 },
			["Nosoxx|thunderstrike"] = { 2, 1, 1, 44 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 1305 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 1227 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 1305 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 252 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 225 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 1305 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 127 },
		},
	},
}

