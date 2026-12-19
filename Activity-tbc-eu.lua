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
	built = 1797641962,
	builtText = "2026-12-18 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sonickan|thunderstrike"] = { 19, 8, 90, 105 },
			["Mblol|spineshatter"] = { 11, 9, -63, 105 },
			["Nosoxx|thunderstrike"] = { 16, 3, 111, 149 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 105 },
			["Thadoraa|spineshatter"] = { 6, 4, 3, 105 },
			["Clivv|spineshatter"] = { 3, 0, 23, 164 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 135 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 172 },
			["Сократ|anniversary"] = { 1, 0, 6, 158 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 26, 11, 10, 105 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 149 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 105 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 105 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 188 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 105 },
			["Clivv|spineshatter"] = { 3, 0, 23, 164 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 135 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 172 },
			["Сократ|anniversary"] = { 1, 0, 6, 158 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 26, 11, 10, 105 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 149 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 105 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 105 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 188 },
			["Skullords|spineshatter"] = { 7, 6, -49, 361 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 105 },
			["Clivv|spineshatter"] = { 3, 0, 23, 164 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 135 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 172 },
			["Сократ|anniversary"] = { 1, 0, 6, 158 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 26, 11, 10, 105 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 149 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 105 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 105 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 188 },
			["Skullords|spineshatter"] = { 7, 6, -49, 361 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 105 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1425 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 1411 },
			["Clivv|spineshatter"] = { 3, 0, 23, 164 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 135 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 172 },
			["Сократ|anniversary"] = { 1, 0, 6, 158 },
		},
	},
}

