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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797624021,
	builtText = "2026-12-18 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 3, 1, 2, 39 },
			["Srtx|shekzeer"] = { 3, 1, 4, 20 },
			["Lemurians|garalon"] = { 0, 2, -2, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 3, 1, 2, 39 },
			["Srtx|shekzeer"] = { 3, 1, 4, 20 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 70 },
			["Lemurians|garalon"] = { 0, 2, -2, 35 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 3, 1, 2, 39 },
			["Srtx|shekzeer"] = { 3, 1, 4, 20 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 70 },
			["Lemurians|garalon"] = { 0, 2, -2, 35 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 3, 1, 2, 39 },
			["Srtx|shekzeer"] = { 3, 1, 4, 20 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 70 },
			["Lemurians|garalon"] = { 0, 2, -2, 35 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 15, 13, -46, 1240 },
			["Doublecheese|shekzeer"] = { 9, 5, 0, 39 },
			["Mythrugun|garalon"] = { 8, 6, 24, 1334 },
			["Tsukuyommi|garalon"] = { 8, 6, 24, 1335 },
			["Andysgone|shekzeer"] = { 6, 6, 6, 1340 },
			["Kobra|shekzeer"] = { 6, 6, 6, 1341 },
			["Karnex|shekzeer"] = { 7, 4, 24, 1246 },
			["Brazqrx|shekzeer"] = { 6, 4, 11, 1307 },
			["Blyatmanx|shekzeer"] = { 6, 3, 51, 1252 },
			["Doublebust|shekzeer"] = { 6, 3, 46, 1252 },
			["Cõmbustz|shekzeer"] = { 2, 6, -21, 1367 },
			["Rainbowrider|shekzeer"] = { 2, 6, -22, 1366 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -25, 1192 },
			["Rp|shekzeer"] = { 4, 3, 43, 1237 },
			["ßonnießlue|shekzeer"] = { 5, 2, -8, 1290 },
			["Frannkytv|shekzeer"] = { 0, 5, -55, 1246 },
			["Outerspacé|shekzeer"] = { 1, 4, 21, 1218 },
			["Smashbangz|shekzeer"] = { 1, 4, 22, 1186 },
			["Gitrdone|shekzeer"] = { 1, 3, -10, 1407 },
			["Rainbowrïder|shekzeer"] = { 1, 3, -7, 1407 },
			["Srtx|shekzeer"] = { 3, 1, 4, 20 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -20, 1325 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 70 },
			["Sumtinrother|shekzeer"] = { 0, 3, -20, 1342 },
			["Lemurians|garalon"] = { 0, 2, -2, 35 },
			["Kream|shekzeer"] = { 1, 0, 5, 1066 },
			["Satåna|shekzeer"] = { 1, 0, 7, 1432 },
			["Tilirao|mirage-raceway"] = { 0, 1, 0, 886 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 7, 1432 },
			["Vercettixx|shekzeer"] = { 1, 0, 2, 1413 },
			["Zïpzïpzåpzåp|shekzeer"] = { 1, 0, 13, 1176 },
		},
	},
}

