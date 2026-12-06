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
	built = 1796522374,
	builtText = "2026-12-05 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 11, 18, 51 },
			["Daisyqt|spineshatter"] = { 10, 11, 18, 23 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 51 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 23 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 166 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 166 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 166 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 130 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 92 },
			["Panicspank|spineshatter"] = { 1, 2, -12, 174 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 147 },
			["Qusy|spineshatter"] = { 0, 1, -15, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 51 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 23 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 174 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 198 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 166 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 166 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 166 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 130 },
			["Skullords|spineshatter"] = { 6, 3, 26, 302 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 229 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 230 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 92 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 147 },
			["Qusy|spineshatter"] = { 0, 1, -15, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 51 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 23 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 174 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 198 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 166 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 166 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 166 },
			["Skullords|spineshatter"] = { 7, 3, 31, 302 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 130 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 229 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 230 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 92 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 147 },
			["Qusy|spineshatter"] = { 0, 1, -15, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 51 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 23 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 174 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 198 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 166 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 166 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 166 },
			["Skullords|spineshatter"] = { 7, 3, 31, 302 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 130 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 229 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 230 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 92 },
			["Iggysmalls|spineshatter"] = { 2, 0, 12, 147 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1426 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1426 },
			["Qusy|spineshatter"] = { 0, 1, -15, 166 },
		},
	},
}

