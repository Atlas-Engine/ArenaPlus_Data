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
	built = 1797037159,
	builtText = "2026-12-11 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 5, 9, -24, 21 },
			["Sustanøn|spineshatter"] = { 5, 9, -24, 22 },
			["Clivv|spineshatter"] = { 6, 3, 53, 9 },
			["Meramoon|spineshatter"] = { 7, 1, 26, 35 },
			["Tomatohead|spineshatter"] = { 7, 1, 17, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 19, 83, 9 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 21 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 22 },
			["Daisyqt|spineshatter"] = { 15, 16, 30, 105 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 44 },
			["Izabelyrg|spineshatter"] = { 9, 5, 6, 161 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 35 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 144 },
			["Oldp|spineshatter"] = { 0, 3, -31, 105 },
			["Izcall|spineshatter"] = { 0, 2, -34, 105 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 105 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 105 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 105 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 105 },
			["Сократ|anniversary"] = { 2, 0, 19, 105 },
			["Skullords|spineshatter"] = { 0, 1, -8, 153 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 9 },
			["Daisyqt|spineshatter"] = { 18, 17, 58, 105 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 21 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 22 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 44 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 161 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 228 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 35 },
			["Skullords|spineshatter"] = { 4, 8, -80, 153 },
			["Séntti|spineshatter"] = { 4, 2, 2, 285 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 144 },
			["Oldp|spineshatter"] = { 0, 3, -31, 105 },
			["Izcall|spineshatter"] = { 0, 2, -34, 105 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 105 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 105 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 105 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 105 },
			["Сократ|anniversary"] = { 2, 0, 19, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 9 },
			["Daisyqt|spineshatter"] = { 18, 17, 58, 105 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 21 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 22 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 44 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 161 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 228 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 35 },
			["Skullords|spineshatter"] = { 4, 8, -80, 153 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 420 },
			["Séntti|spineshatter"] = { 4, 2, 2, 285 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 144 },
			["Oldp|spineshatter"] = { 0, 3, -31, 105 },
			["Izcall|spineshatter"] = { 0, 2, -34, 105 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 105 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 105 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 105 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 105 },
			["Сократ|anniversary"] = { 2, 0, 19, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 9 },
			["Daisyqt|spineshatter"] = { 18, 17, 58, 105 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 21 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 22 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 44 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 161 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 228 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 35 },
			["Skullords|spineshatter"] = { 4, 8, -80, 153 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 420 },
			["Séntti|spineshatter"] = { 4, 2, 2, 285 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 144 },
			["Oldp|spineshatter"] = { 0, 3, -31, 105 },
			["Izcall|spineshatter"] = { 0, 2, -34, 105 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 105 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 105 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 105 },
			["Пиноккио|anniversary"] = { 2, 0, 19, 105 },
			["Сократ|anniversary"] = { 2, 0, 19, 105 },
		},
	},
}

