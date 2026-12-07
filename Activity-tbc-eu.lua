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
	built = 1796644761,
	builtText = "2026-12-07 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 2, 9, -42, 693 },
			["Daisyqt|spineshatter"] = { 2, 9, -42, 693 },
			["Daddybeast|spineshatter"] = { 6, 2, 95, 719 },
			["Moscuerta|spineshatter"] = { 6, 2, 16, 719 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 678 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 687 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Amarol|spineshatter"] = { 25, 11, 149, 1080 },
			["Defaulto|spineshatter"] = { 25, 11, 199, 1079 },
			["Clivv|spineshatter"] = { 10, 12, -39, 693 },
			["Daisyqt|spineshatter"] = { 10, 12, -39, 693 },
			["Darkmid|spineshatter"] = { 17, 5, 78, 1025 },
			["Tomatohead|spineshatter"] = { 17, 5, -104, 1025 },
			["Hanmeimei|spineshatter"] = { 12, 8, 3, 978 },
			["Trongodx|spineshatter"] = { 12, 8, 28, 979 },
			["Dapqueue|spineshatter"] = { 7, 10, -21, 1142 },
			["Dominus|spineshatter"] = { 7, 10, -33, 1141 },
			["Daddybeast|spineshatter"] = { 9, 2, 152, 719 },
			["Lyswr|spineshatter"] = { 4, 7, -16, 1125 },
			["Moscuerta|spineshatter"] = { 9, 2, 46, 719 },
			["Zalguu|spineshatter"] = { 4, 7, -16, 1189 },
			["Forksache|spineshatter"] = { 6, 4, -14, 920 },
			["Nennx|spineshatter"] = { 6, 4, 0, 919 },
			["Sonickan|thunderstrike"] = { 4, 4, 0, 945 },
			["Aethèl|spineshatter"] = { 4, 1, -3, 921 },
			["Skullords|spineshatter"] = { 4, 1, 10, 892 },
			["Izabelyrg|spineshatter"] = { 3, 0, 28, 678 },
			["Panicspank|spineshatter"] = { 0, 3, -18, 765 },
			["Pinkwidow|spineshatter"] = { 3, 0, 27, 687 },
			["Rejverka|spineshatter"] = { 3, 0, 21, 765 },
			["Rápp|spineshatter"] = { 0, 2, -23, 945 },
			["Veylorth|spineshatter"] = { 1, 1, -8, 765 },
		},
	},
}

