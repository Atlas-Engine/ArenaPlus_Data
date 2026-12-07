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
	built = 1796662761,
	builtText = "2026-12-07 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Visender|spineshatter"] = { 8, 0, 56, 9 },
			["Skullords|spineshatter"] = { 0, 2, -12, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 94 },
			["Visender|spineshatter"] = { 12, 0, 92, 9 },
			["Skullords|spineshatter"] = { 0, 2, -12, 42 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 94 },
			["Visender|spineshatter"] = { 12, 0, 92, 9 },
			["Skullords|spineshatter"] = { 0, 2, -12, 42 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 12, 0, 41, 94 },
			["Visender|spineshatter"] = { 12, 0, 92, 9 },
			["Skullords|spineshatter"] = { 0, 2, -12, 42 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Defaulto|spineshatter"] = { 37, 11, 240, 94 },
			["Amarol|spineshatter"] = { 25, 11, 149, 1380 },
			["Clivv|spineshatter"] = { 10, 12, -39, 993 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 993 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 1325 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 1325 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 1278 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 1279 },
			["Visender|spineshatter"] = { 12, 0, 92, 9 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 1019 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 1425 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 1019 },
			["Forksache|spineshatter"] = { 6, 4, -14, 1220 },
			["Nennx|spineshatter"] = { 6, 4, 0, 1219 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 1245 },
			["Skullords|spineshatter"] = { 4, 3, -2, 42 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 1221 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 978 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 1065 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 987 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 1065 },
			["Rápp|spineshatter"] = { 0, 2, -23, 1245 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 1065 },
		},
	},
}

