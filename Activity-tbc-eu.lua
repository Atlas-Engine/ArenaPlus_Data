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
	built = 1797213556,
	builtText = "2026-12-13 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 8, 15, -109, 40 },
			["Zanven|spineshatter"] = { 8, 15, -110, 40 },
			["Deathmedaddy|spineshatter"] = { 10, 9, -8, 35 },
			["Mixidermixer|spineshatter"] = { 10, 9, 1, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 35 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 35 },
			["Clivv|spineshatter"] = { 22, 16, 33, 72 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 71 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 81 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 138 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 138 },
			["Hurtie|spineshatter"] = { 9, 18, -127, 40 },
			["Zanven|spineshatter"] = { 9, 18, -128, 40 },
			["Сократ|anniversary"] = { 16, 8, 52, 68 },
			["Vemma|spineshatter"] = { 8, 10, -24, 106 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 165 },
			["Mblol|spineshatter"] = { 4, 3, -14, 80 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 35 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 35 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 81 },
			["Сократ|anniversary"] = { 31, 17, 77, 68 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 71 },
			["Clivv|spineshatter"] = { 22, 16, 33, 72 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 138 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 138 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 40 },
			["Zanven|spineshatter"] = { 11, 19, -111, 40 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 310 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 245 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 349 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 347 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 165 },
			["Vemma|spineshatter"] = { 8, 10, -24, 106 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 249 },
			["Luxani|spineshatter"] = { 7, 4, -4, 281 },
			["Skullords|spineshatter"] = { 7, 4, 93, 232 },
			["Weavex|spineshatter"] = { 7, 4, 3, 221 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 224 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 226 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 200 },
			["Mblol|spineshatter"] = { 4, 3, -14, 80 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 35 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 35 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 81 },
			["Сократ|anniversary"] = { 31, 17, 77, 68 },
			["Clivv|spineshatter"] = { 24, 20, -13, 72 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 71 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 138 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 138 },
			["Vemma|spineshatter"] = { 14, 17, -57, 106 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 40 },
			["Zanven|spineshatter"] = { 11, 19, -111, 40 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 310 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 245 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 349 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 347 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 165 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 409 },
			["Séntti|spineshatter"] = { 8, 7, 16, 408 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 249 },
			["Luxani|spineshatter"] = { 7, 4, -4, 281 },
			["Skullords|spineshatter"] = { 7, 4, 93, 232 },
			["Weavex|spineshatter"] = { 7, 4, 3, 221 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 224 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 226 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 200 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 499 },
			["Dominus|spineshatter"] = { 7, 0, 53, 498 },
			["Mblol|spineshatter"] = { 4, 3, -14, 80 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 35 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 35 },
			["Vemma|spineshatter"] = { 23, 27, -38, 106 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 81 },
			["Сократ|anniversary"] = { 31, 17, 77, 68 },
			["Clivv|spineshatter"] = { 24, 20, -13, 72 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 71 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 138 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 138 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 40 },
			["Zanven|spineshatter"] = { 11, 19, -111, 40 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 310 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 245 },
			["Mblol|spineshatter"] = { 12, 12, -85, 80 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 349 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 347 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 165 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 409 },
			["Séntti|spineshatter"] = { 8, 7, 16, 408 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 249 },
			["Luxani|spineshatter"] = { 7, 4, -4, 281 },
			["Skullords|spineshatter"] = { 7, 4, 93, 232 },
			["Weavex|spineshatter"] = { 7, 4, 3, 221 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 224 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 226 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 1399 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 200 },
			["Riotx|spineshatter"] = { 8, 1, 23, 1410 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 499 },
			["Dominus|spineshatter"] = { 7, 0, 53, 498 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1425 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 345 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1425 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1425 },
		},
	},
}

