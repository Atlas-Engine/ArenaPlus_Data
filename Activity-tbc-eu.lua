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
	built = 1797638363,
	builtText = "2026-12-18 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Sonickan|thunderstrike"] = { 19, 8, 90, 45 },
			["Mblol|spineshatter"] = { 11, 9, -63, 45 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 45 },
			["Thadoraa|spineshatter"] = { 6, 4, 3, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sonickan|thunderstrike"] = { 19, 8, 90, 45 },
			["Mblol|spineshatter"] = { 11, 9, -63, 45 },
			["Nosoxx|thunderstrike"] = { 16, 3, 111, 89 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 128 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 45 },
			["Thadoraa|spineshatter"] = { 6, 4, 3, 45 },
			["Clivv|spineshatter"] = { 3, 0, 23, 104 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 75 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 112 },
			["Сократ|anniversary"] = { 1, 0, 6, 98 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 26, 11, 10, 45 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 89 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 45 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 45 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 128 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 45 },
			["Skullords|spineshatter"] = { 5, 5, -42, 301 },
			["Clivv|spineshatter"] = { 3, 0, 23, 104 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 75 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 112 },
			["Сократ|anniversary"] = { 1, 0, 6, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 26, 11, 10, 45 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 89 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 45 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 45 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 128 },
			["Skullords|spineshatter"] = { 7, 6, -49, 301 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 45 },
			["Clivv|spineshatter"] = { 3, 0, 23, 104 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 75 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 112 },
			["Сократ|anniversary"] = { 1, 0, 6, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 28, 19, -50, 45 },
			["Nosoxx|thunderstrike"] = { 19, 10, 70, 89 },
			["Sonickan|thunderstrike"] = { 19, 8, 90, 45 },
			["Thadoraa|spineshatter"] = { 21, 6, 102, 45 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 128 },
			["Hurtie|spineshatter"] = { 8, 6, 8, 1394 },
			["Zanven|spineshatter"] = { 8, 6, 8, 1394 },
			["Skullords|spineshatter"] = { 7, 6, -49, 301 },
			["Milevabog|spineshatter"] = { 5, 5, -49, 45 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1365 },
			["Riotx|spineshatter"] = { 5, 3, -8, 1408 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 1404 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 1351 },
			["Clivv|spineshatter"] = { 3, 0, 23, 104 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 75 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 112 },
			["Сократ|anniversary"] = { 1, 0, 6, 98 },
		},
	},
}

