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
	built = 1797227959,
	builtText = "2026-12-14 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 8, 15, -109, 280 },
			["Zanven|spineshatter"] = { 8, 15, -110, 280 },
			["Deathmedaddy|spineshatter"] = { 10, 9, -8, 275 },
			["Mixidermixer|spineshatter"] = { 10, 9, 1, 275 },
			["Clivv|spineshatter"] = { 8, 5, 57, 312 },
			["Daisyqt|spineshatter"] = { 8, 5, 57, 311 },
			["Пиноккио|anniversary"] = { 9, 3, 39, 321 },
			["Сократ|anniversary"] = { 9, 3, 39, 308 },
			["Mblol|spineshatter"] = { 4, 3, -14, 320 },
			["Vemma|spineshatter"] = { 4, 3, 27, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 275 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 275 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 321 },
			["Сократ|anniversary"] = { 31, 17, 77, 308 },
			["Clivv|spineshatter"] = { 24, 20, -13, 312 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 311 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 378 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 378 },
			["Vemma|spineshatter"] = { 14, 17, -57, 346 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 280 },
			["Zanven|spineshatter"] = { 11, 19, -111, 280 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 550 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 485 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 589 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 587 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 405 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 649 },
			["Séntti|spineshatter"] = { 8, 7, 16, 648 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 489 },
			["Luxani|spineshatter"] = { 7, 4, -4, 521 },
			["Skullords|spineshatter"] = { 7, 4, 93, 472 },
			["Weavex|spineshatter"] = { 7, 4, 3, 461 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 465 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 466 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 440 },
			["Mblol|spineshatter"] = { 4, 3, -14, 320 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 275 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 275 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 321 },
			["Сократ|anniversary"] = { 31, 17, 77, 308 },
			["Clivv|spineshatter"] = { 24, 20, -13, 312 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 311 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 378 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 378 },
			["Vemma|spineshatter"] = { 14, 17, -57, 346 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 280 },
			["Zanven|spineshatter"] = { 11, 19, -111, 280 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 550 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 485 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 589 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 587 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 405 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 649 },
			["Séntti|spineshatter"] = { 8, 7, 16, 648 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 489 },
			["Luxani|spineshatter"] = { 7, 4, -4, 521 },
			["Skullords|spineshatter"] = { 7, 4, 93, 472 },
			["Weavex|spineshatter"] = { 7, 4, 3, 461 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 465 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 466 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 440 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 739 },
			["Dominus|spineshatter"] = { 7, 0, 53, 738 },
			["Mblol|spineshatter"] = { 4, 3, -14, 320 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 585 },
		},
	},
}

