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
	built = 1796655561,
	builtText = "2026-12-07 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 4, 0, 16, 45 },
			["Visender|spineshatter"] = { 4, 0, 36, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 4, 0, 16, 45 },
			["Visender|spineshatter"] = { 4, 0, 36, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 4, 0, 16, 45 },
			["Visender|spineshatter"] = { 4, 0, 36, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 4, 0, 16, 45 },
			["Visender|spineshatter"] = { 4, 0, 36, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 29, 11, 215, 45 },
			["Amarol|spineshatter"] = { 25, 11, 149, 1260 },
			["Clivv|spineshatter"] = { 10, 12, -39, 873 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 873 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 1205 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 1205 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 1158 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 1159 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 1322 },
			["Dominus|spineshatter"] = { 7, 10, -33, 1321 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 899 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 1305 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 899 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 1369 },
			["Forksache|spineshatter"] = { 6, 4, -14, 1100 },
			["Nennx|spineshatter"] = { 6, 4, 0, 1099 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 1125 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 1101 },
			["Skullords|spineshatter"] = { 4, 1, 10, 1072 },
			["Visender|spineshatter"] = { 4, 0, 36, 44 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 858 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 945 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 867 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 945 },
			["Rápp|spineshatter"] = { 0, 2, -23, 1125 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 945 },
		},
	},
}

