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
	built = 1797033561,
	builtText = "2026-12-11 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 16, 30, 45 },
			["Daisyqt|spineshatter"] = { 15, 16, 30, 45 },
			["Orcabrina|spineshatter"] = { 7, 11, 13, 45 },
			["Sustanøn|spineshatter"] = { 7, 11, 13, 45 },
			["Tomatohead|spineshatter"] = { 7, 1, 14, 45 },
			["Meramoon|spineshatter"] = { 5, 0, 32, 45 },
			["Oldp|spineshatter"] = { 0, 3, -31, 45 },
			["Izcall|spineshatter"] = { 0, 2, -34, 45 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 45 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 45 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 45 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 45 },
			["Сократ|anniversary"] = { 2, 0, 19, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 15, 16, 30, 45 },
			["Daisyqt|spineshatter"] = { 15, 16, 30, 45 },
			["Orcabrina|spineshatter"] = { 7, 11, 13, 45 },
			["Sustanøn|spineshatter"] = { 7, 11, 13, 45 },
			["Izabelyrg|spineshatter"] = { 9, 5, 6, 101 },
			["Gamerpvp|spineshatter"] = { 9, 3, 26, 168 },
			["Tomatohead|spineshatter"] = { 7, 1, 14, 45 },
			["Meramoon|spineshatter"] = { 5, 0, 32, 45 },
			["Skullords|spineshatter"] = { 0, 5, -46, 93 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 84 },
			["Oldp|spineshatter"] = { 0, 3, -31, 45 },
			["Izcall|spineshatter"] = { 0, 2, -34, 45 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 45 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 45 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 45 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 45 },
			["Сократ|anniversary"] = { 2, 0, 19, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 18, 17, 58, 45 },
			["Daisyqt|spineshatter"] = { 18, 17, 58, 45 },
			["Orcabrina|spineshatter"] = { 7, 11, 13, 45 },
			["Sustanøn|spineshatter"] = { 7, 11, 13, 45 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 101 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 168 },
			["Skullords|spineshatter"] = { 4, 8, -80, 93 },
			["Tomatohead|spineshatter"] = { 7, 1, 14, 45 },
			["Séntti|spineshatter"] = { 4, 2, 2, 225 },
			["Meramoon|spineshatter"] = { 5, 0, 32, 45 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 84 },
			["Oldp|spineshatter"] = { 0, 3, -31, 45 },
			["Izcall|spineshatter"] = { 0, 2, -34, 45 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 45 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 45 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 45 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 45 },
			["Сократ|anniversary"] = { 2, 0, 19, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 18, 17, 58, 45 },
			["Daisyqt|spineshatter"] = { 18, 17, 58, 45 },
			["Orcabrina|spineshatter"] = { 7, 11, 13, 45 },
			["Sustanøn|spineshatter"] = { 7, 11, 13, 45 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 101 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 168 },
			["Skullords|spineshatter"] = { 4, 8, -80, 93 },
			["Tomatohead|spineshatter"] = { 7, 1, 14, 45 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 360 },
			["Séntti|spineshatter"] = { 4, 2, 2, 225 },
			["Meramoon|spineshatter"] = { 5, 0, 32, 45 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 84 },
			["Oldp|spineshatter"] = { 0, 3, -31, 45 },
			["Izcall|spineshatter"] = { 0, 2, -34, 45 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 45 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 45 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 45 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 45 },
			["Сократ|anniversary"] = { 2, 0, 19, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 27, 2, 45 },
			["Daisyqt|spineshatter"] = { 21, 27, 2, 45 },
			["Izabelyrg|spineshatter"] = { 20, 10, 56, 101 },
			["Orcabrina|spineshatter"] = { 7, 11, 13, 45 },
			["Sustanøn|spineshatter"] = { 7, 11, 13, 45 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 1396 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 168 },
			["Skullords|spineshatter"] = { 4, 8, -80, 93 },
			["Daddybeast|spineshatter"] = { 8, 3, 68, 1407 },
			["Moscuerta|spineshatter"] = { 8, 3, 18, 1408 },
			["Mblol|spineshatter"] = { 4, 6, -60, 1409 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 1408 },
			["Tomatohead|spineshatter"] = { 7, 1, 14, 45 },
			["Carrÿ|spineshatter"] = { 1, 6, -75, 1424 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 360 },
			["Séntti|spineshatter"] = { 4, 2, 2, 225 },
			["Meramoon|spineshatter"] = { 5, 0, 32, 45 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 84 },
			["Oldp|spineshatter"] = { 0, 3, -31, 45 },
			["Izcall|spineshatter"] = { 0, 2, -34, 45 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 45 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 45 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 45 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 45 },
			["Сократ|anniversary"] = { 2, 0, 19, 45 },
		},
	},
}

