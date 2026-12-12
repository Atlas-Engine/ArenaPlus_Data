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
	built = 1797044362,
	builtText = "2026-12-11 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 5, 9, -24, 142 },
			["Sustanøn|spineshatter"] = { 5, 9, -24, 142 },
			["Пиноккио|anniversary"] = { 9, 5, -1, 106 },
			["Сократ|anniversary"] = { 9, 5, -1, 78 },
			["Clivv|spineshatter"] = { 6, 3, 53, 129 },
			["Daisyqt|spineshatter"] = { 6, 3, 53, 123 },
			["Meramoon|spineshatter"] = { 7, 1, 26, 155 },
			["Tomatohead|spineshatter"] = { 7, 1, 17, 164 },
			["Skullords|spineshatter"] = { 2, 3, -17, 117 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 19, 83, 129 },
			["Daisyqt|spineshatter"] = { 21, 19, 83, 123 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 142 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 142 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 164 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 106 },
			["Сократ|anniversary"] = { 11, 5, 18, 78 },
			["Izabelyrg|spineshatter"] = { 9, 5, 6, 281 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 155 },
			["Gamerpvp|spineshatter"] = { 9, 3, 26, 348 },
			["Skullords|spineshatter"] = { 2, 8, -63, 117 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 264 },
			["Oldp|spineshatter"] = { 0, 3, -31, 225 },
			["Izcall|spineshatter"] = { 0, 2, -34, 225 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 225 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 225 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 129 },
			["Daisyqt|spineshatter"] = { 24, 20, 111, 123 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 142 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 142 },
			["Skullords|spineshatter"] = { 6, 11, -97, 117 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 164 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 106 },
			["Сократ|anniversary"] = { 11, 5, 18, 78 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 281 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 348 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 155 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 540 },
			["Séntti|spineshatter"] = { 4, 2, 2, 405 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 264 },
			["Oldp|spineshatter"] = { 0, 3, -31, 225 },
			["Izcall|spineshatter"] = { 0, 2, -34, 225 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 225 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 225 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 129 },
			["Daisyqt|spineshatter"] = { 24, 20, 111, 123 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 142 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 142 },
			["Skullords|spineshatter"] = { 6, 11, -97, 117 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 164 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 106 },
			["Сократ|anniversary"] = { 11, 5, 18, 78 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 281 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 348 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 155 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 540 },
			["Séntti|spineshatter"] = { 4, 2, 2, 405 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 264 },
			["Oldp|spineshatter"] = { 0, 3, -31, 225 },
			["Izcall|spineshatter"] = { 0, 2, -34, 225 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 225 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 225 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 225 },
		},
	},
}

