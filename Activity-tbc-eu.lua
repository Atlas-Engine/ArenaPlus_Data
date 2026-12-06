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
	built = 1796565566,
	builtText = "2026-12-06 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 13, 13, 13, 716 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 716 },
			["Riotx|spineshatter"] = { 13, 6, -14, 705 },
			["Iggysmalls|spineshatter"] = { 11, 6, -13, 705 },
			["Halfling|spineshatter"] = { 1, 1, -8, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 16, 17, 17, 771 },
			["Daisyqt|spineshatter"] = { 16, 17, 17, 743 },
			["Orcabrina|spineshatter"] = { 13, 13, 13, 716 },
			["Sustanøn|spineshatter"] = { 13, 13, 13, 716 },
			["Panicspank|spineshatter"] = { 12, 10, -30, 894 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 918 },
			["Iggysmalls|spineshatter"] = { 13, 6, -1, 705 },
			["Riotx|spineshatter"] = { 13, 6, -14, 705 },
			["Anhedønia|spineshatter"] = { 11, 7, -143, 885 },
			["Moscuerta|spineshatter"] = { 13, 3, 88, 722 },
			["Systemhack|spineshatter"] = { 13, 3, 68, 723 },
			["Crymez|thunderstrike"] = { 8, 5, 22, 885 },
			["Darcula|thunderstrike"] = { 8, 5, 22, 885 },
			["Skullords|spineshatter"] = { 7, 3, 31, 1022 },
			["Mortallovex|spineshatter"] = { 3, 6, -75, 850 },
			["Moistxo|spineshatter"] = { 2, 2, -36, 812 },
			["Halfling|spineshatter"] = { 1, 1, -8, 705 },
			["Qusy|spineshatter"] = { 0, 1, -15, 885 },
		},
	},
}

