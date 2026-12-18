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
	built = 1797634762,
	builtText = "2026-12-18 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 3, 0, 23, 44 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 15 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 52 },
			["Сократ|anniversary"] = { 1, 0, 6, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 165 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 165 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 68 },
			["Clivv|spineshatter"] = { 3, 0, 23, 44 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 15 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 52 },
			["Сократ|anniversary"] = { 1, 0, 6, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 165 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 165 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 68 },
			["Skullords|spineshatter"] = { 5, 5, -42, 241 },
			["Clivv|spineshatter"] = { 3, 0, 23, 44 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 15 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 52 },
			["Сократ|anniversary"] = { 1, 0, 6, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 2, 73, 165 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 165 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 68 },
			["Skullords|spineshatter"] = { 7, 6, -49, 241 },
			["Clivv|spineshatter"] = { 3, 0, 23, 44 },
			["Daisyqt|spineshatter"] = { 3, 0, 23, 15 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 52 },
			["Сократ|anniversary"] = { 1, 0, 6, 38 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 22, 16, 70, 15 },
			["Mblol|spineshatter"] = { 18, 13, -21, 165 },
			["Clivv|spineshatter"] = { 14, 13, 4, 44 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 1334 },
			["Zanven|spineshatter"] = { 16, 11, 38, 1334 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 1436 },
			["Palabola|spineshatter"] = { 20, 6, 183, 1425 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 1425 },
			["Thadoraa|spineshatter"] = { 15, 2, 99, 165 },
			["Anhedønia|spineshatter"] = { 5, 9, -171, 68 },
			["Skullords|spineshatter"] = { 7, 6, -49, 241 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 1305 },
			["Riotx|spineshatter"] = { 5, 3, -8, 1348 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 1344 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 1291 },
			["Oldp|spineshatter"] = { 2, 2, -1, 1425 },
			["Instantv|spineshatter"] = { 2, 0, 6, 1425 },
			["Пиноккио|anniversary"] = { 1, 0, 6, 52 },
			["Сократ|anniversary"] = { 1, 0, 6, 38 },
		},
	},
}

