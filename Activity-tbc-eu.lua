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
	built = 1796518760,
	builtText = "2026-12-05 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Moistxo|spineshatter"] = { 2, 2, -36, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aethèl|spineshatter"] = { 11, 7, -19, 138 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 105 },
			["Panicspank|spineshatter"] = { 7, 9, -39, 114 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 105 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 105 },
			["Clivv|spineshatter"] = { 6, 6, -1, 105 },
			["Daisyqt|spineshatter"] = { 6, 6, -1, 105 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 70 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 169 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 170 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 32 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 87 },
			["Qusy|spineshatter"] = { 0, 1, -15, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 12, 10, -30, 114 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 138 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 105 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 105 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 105 },
			["Clivv|spineshatter"] = { 6, 6, -1, 105 },
			["Daisyqt|spineshatter"] = { 6, 6, -1, 105 },
			["Skullords|spineshatter"] = { 7, 3, 31, 242 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 70 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 169 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 170 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 32 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 87 },
			["Qusy|spineshatter"] = { 0, 1, -15, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 12, 10, -30, 114 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 138 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 105 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 105 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 105 },
			["Clivv|spineshatter"] = { 6, 6, -1, 105 },
			["Daisyqt|spineshatter"] = { 6, 6, -1, 105 },
			["Skullords|spineshatter"] = { 7, 3, 31, 242 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 70 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 169 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 170 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 32 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 87 },
			["Qusy|spineshatter"] = { 0, 1, -15, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 11, 11, 15, 105 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 114 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 138 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 105 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 105 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 105 },
			["Clivv|spineshatter"] = { 6, 6, -1, 105 },
			["Skullords|spineshatter"] = { 7, 3, 31, 242 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 70 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 169 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 170 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 32 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 87 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1365 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1365 },
			["Qusy|spineshatter"] = { 0, 1, -15, 105 },
		},
	},
}

