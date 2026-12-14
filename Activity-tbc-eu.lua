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
	built = 1797224360,
	builtText = "2026-12-13 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 215 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 215 },
			["Clivv|spineshatter"] = { 22, 16, 33, 252 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 251 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 261 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 318 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 318 },
			["Hurtie|spineshatter"] = { 9, 18, -127, 220 },
			["Zanven|spineshatter"] = { 9, 18, -128, 220 },
			["Сократ|anniversary"] = { 16, 8, 52, 248 },
			["Vemma|spineshatter"] = { 8, 10, -24, 286 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 345 },
			["Mblol|spineshatter"] = { 4, 3, -14, 260 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 215 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 215 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 261 },
			["Сократ|anniversary"] = { 31, 17, 77, 248 },
			["Clivv|spineshatter"] = { 24, 20, -13, 252 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 251 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 318 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 318 },
			["Vemma|spineshatter"] = { 14, 17, -57, 286 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 220 },
			["Zanven|spineshatter"] = { 11, 19, -111, 220 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 490 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 425 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 529 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 527 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 345 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 589 },
			["Séntti|spineshatter"] = { 8, 7, 16, 588 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 429 },
			["Luxani|spineshatter"] = { 7, 4, -4, 461 },
			["Skullords|spineshatter"] = { 7, 4, 93, 412 },
			["Weavex|spineshatter"] = { 7, 4, 3, 401 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 405 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 406 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 380 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 679 },
			["Dominus|spineshatter"] = { 7, 0, 53, 678 },
			["Mblol|spineshatter"] = { 4, 3, -14, 260 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 525 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 215 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 215 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 261 },
			["Сократ|anniversary"] = { 31, 17, 77, 248 },
			["Clivv|spineshatter"] = { 24, 20, -13, 252 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 251 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 318 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 318 },
			["Vemma|spineshatter"] = { 14, 17, -57, 286 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 220 },
			["Zanven|spineshatter"] = { 11, 19, -111, 220 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 490 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 425 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 529 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 527 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 345 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 589 },
			["Séntti|spineshatter"] = { 8, 7, 16, 588 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 429 },
			["Luxani|spineshatter"] = { 7, 4, -4, 461 },
			["Skullords|spineshatter"] = { 7, 4, 93, 412 },
			["Weavex|spineshatter"] = { 7, 4, 3, 401 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 405 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 406 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 380 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 679 },
			["Dominus|spineshatter"] = { 7, 0, 53, 678 },
			["Mblol|spineshatter"] = { 4, 3, -14, 260 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 525 },
		},
	},
}

