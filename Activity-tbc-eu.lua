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
	built = 1797217156,
	builtText = "2026-12-13 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 8, 15, -109, 100 },
			["Zanven|spineshatter"] = { 8, 15, -110, 100 },
			["Deathmedaddy|spineshatter"] = { 10, 9, -8, 95 },
			["Mixidermixer|spineshatter"] = { 10, 9, 1, 95 },
			["Clivv|spineshatter"] = { 8, 5, 57, 132 },
			["Daisyqt|spineshatter"] = { 8, 5, 57, 131 },
			["Пиноккио|anniversary"] = { 9, 3, 39, 141 },
			["Сократ|anniversary"] = { 9, 3, 39, 128 },
			["Mblol|spineshatter"] = { 4, 3, -14, 140 },
			["Vemma|spineshatter"] = { 4, 3, 27, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 95 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 95 },
			["Clivv|spineshatter"] = { 22, 16, 33, 132 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 131 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 141 },
			["Сократ|anniversary"] = { 27, 11, 117, 128 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 198 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 198 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 100 },
			["Zanven|spineshatter"] = { 11, 19, -111, 100 },
			["Vemma|spineshatter"] = { 8, 10, -24, 166 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 309 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 225 },
			["Skullords|spineshatter"] = { 7, 4, 93, 292 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 284 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 286 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 260 },
			["Luxani|spineshatter"] = { 5, 4, -21, 341 },
			["Weavex|spineshatter"] = { 5, 4, -16, 281 },
			["Kugellblitz|spineshatter"] = { 3, 5, -36, 305 },
			["Mblol|spineshatter"] = { 4, 3, -14, 140 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 95 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 95 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 141 },
			["Сократ|anniversary"] = { 31, 17, 77, 128 },
			["Clivv|spineshatter"] = { 24, 20, -13, 132 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 131 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 198 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 198 },
			["Vemma|spineshatter"] = { 14, 17, -57, 166 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 100 },
			["Zanven|spineshatter"] = { 11, 19, -111, 100 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 370 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 305 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 409 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 407 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 225 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 469 },
			["Séntti|spineshatter"] = { 8, 7, 16, 468 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 309 },
			["Luxani|spineshatter"] = { 7, 4, -4, 341 },
			["Skullords|spineshatter"] = { 7, 4, 93, 292 },
			["Weavex|spineshatter"] = { 7, 4, 3, 281 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 284 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 286 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 260 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 559 },
			["Dominus|spineshatter"] = { 7, 0, 53, 558 },
			["Mblol|spineshatter"] = { 4, 3, -14, 140 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 95 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 95 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 141 },
			["Сократ|anniversary"] = { 31, 17, 77, 128 },
			["Clivv|spineshatter"] = { 24, 20, -13, 132 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 131 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 198 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 198 },
			["Vemma|spineshatter"] = { 14, 18, -64, 166 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 100 },
			["Zanven|spineshatter"] = { 11, 19, -111, 100 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 370 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 305 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 409 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 407 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 225 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 469 },
			["Séntti|spineshatter"] = { 8, 7, 16, 468 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 309 },
			["Luxani|spineshatter"] = { 7, 4, -4, 341 },
			["Skullords|spineshatter"] = { 7, 4, 93, 292 },
			["Weavex|spineshatter"] = { 7, 4, 3, 281 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 284 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 286 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 260 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 559 },
			["Dominus|spineshatter"] = { 7, 0, 53, 558 },
			["Mblol|spineshatter"] = { 4, 3, -14, 140 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 405 },
		},
	},
}

