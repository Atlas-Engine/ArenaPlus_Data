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
	built = 1796525963,
	builtText = "2026-12-05 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 13, 13, 13, 56 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 56 },
			["Riotx|spineshatter"] = { 13, 6, -14, 45 },
			["Iggysmalls|spineshatter"] = { 11, 6, -13, 45 },
			["Halfling|spineshatter"] = { 1, 1, -8, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 13, 13, 13, 56 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 56 },
			["Clivv|spineshatter"] = { 10, 11, 18, 111 },
			["Daisyqt|spineshatter"] = { 10, 11, 18, 83 },
			["Riotx|spineshatter"] = { 13, 6, -14, 45 },
			["Iggysmalls|spineshatter"] = { 11, 6, -13, 45 },
			["Moscuerta|spineshatter"] = { 7, 3, 30, 62 },
			["Systemhack|spineshatter"] = { 7, 3, 19, 63 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 152 },
			["Halfling|spineshatter"] = { 1, 1, -8, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 111 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 83 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 56 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 56 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 45 },
			["Riotx|spineshatter"] = { 13, 6, -14, 45 },
			["Aethèl|spineshatter"] = { 11, 7, -19, 258 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 225 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 62 },
			["Panicspank|spineshatter"] = { 7, 9, -39, 234 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 63 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 225 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 225 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 190 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 152 },
			["Halfling|spineshatter"] = { 1, 1, -8, 45 },
			["Qusy|spineshatter"] = { 0, 1, -15, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 111 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 83 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 56 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 56 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 234 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 258 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 45 },
			["Riotx|spineshatter"] = { 13, 6, -14, 45 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 225 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 62 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 63 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 225 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 225 },
			["Skullords|spineshatter"] = { 7, 3, 31, 362 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 190 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 152 },
			["Halfling|spineshatter"] = { 1, 1, -8, 45 },
			["Qusy|spineshatter"] = { 0, 1, -15, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 111 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 83 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 56 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 56 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 234 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 258 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 45 },
			["Riotx|spineshatter"] = { 13, 6, -14, 45 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 225 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 62 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 63 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 225 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 225 },
			["Skullords|spineshatter"] = { 7, 3, 31, 362 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 190 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 152 },
			["Halfling|spineshatter"] = { 1, 1, -8, 45 },
			["Qusy|spineshatter"] = { 0, 1, -15, 225 },
		},
	},
}

