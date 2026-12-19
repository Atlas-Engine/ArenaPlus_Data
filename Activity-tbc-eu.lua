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
	built = 1797649156,
	builtText = "2026-12-18 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 1, 32, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 1, 32, 25 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sonickan|thunderstrike"] = { 19, 8, 90, 225 },
			["Mblol|spineshatter"] = { 11, 9, -63, 225 },
			["Nosoxx|thunderstrike"] = { 16, 3, 111, 269 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 307 },
			["Brubru|spineshatter"] = { 9, 1, 32, 25 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 225 },
			["Thadoraa|spineshatter"] = { 6, 4, 3, 225 },
			["Clivv|spineshatter"] = { 3, 0, 23, 283 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 255 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 292 },
			["Сократ|anniversary"] = { 1, 0, 6, 278 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 26, 11, 10, 225 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 269 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 225 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 225 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 307 },
			["Brubru|spineshatter"] = { 9, 1, 32, 25 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 225 },
			["Skullords|spineshatter"] = { 5, 5, -42, 481 },
			["Clivv|spineshatter"] = { 3, 0, 23, 283 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 255 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 292 },
			["Сократ|anniversary"] = { 1, 0, 6, 278 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 26, 11, 10, 225 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 269 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 225 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 225 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 307 },
			["Skullords|spineshatter"] = { 7, 6, -49, 481 },
			["Brubru|spineshatter"] = { 9, 1, 32, 25 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 225 },
			["Clivv|spineshatter"] = { 3, 0, 23, 283 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 255 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 292 },
			["Сократ|anniversary"] = { 1, 0, 6, 278 },
		},
	},
}

