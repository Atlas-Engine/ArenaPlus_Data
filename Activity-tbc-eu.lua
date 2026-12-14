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
	built = 1797209965,
	builtText = "2026-12-13 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 5, 57, 12 },
			["Daisyqt|spineshatter"] = { 8, 5, 57, 11 },
			["Пиноккио|anniversary"] = { 9, 3, 39, 21 },
			["Сократ|anniversary"] = { 9, 3, 39, 8 },
			["Mblol|spineshatter"] = { 4, 3, -14, 20 },
			["Vemma|spineshatter"] = { 4, 3, 27, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 33, 12 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 11 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 21 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 78 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 78 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 105 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 105 },
			["Сократ|anniversary"] = { 16, 8, 52, 8 },
			["Vemma|spineshatter"] = { 8, 10, -24, 46 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 105 },
			["Skullords|spineshatter"] = { 7, 4, 93, 172 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 165 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 166 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 140 },
			["Weavex|spineshatter"] = { 5, 4, -16, 161 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 105 },
			["Mblol|spineshatter"] = { 4, 3, -14, 20 },
			["Zanven|spineshatter"] = { 3, 4, -1, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Пиноккио|anniversary"] = { 31, 17, 77, 21 },
			["Сократ|anniversary"] = { 31, 17, 77, 8 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 11 },
			["Clivv|spineshatter"] = { 22, 16, 33, 12 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 78 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 78 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 105 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 105 },
			["Vemma|spineshatter"] = { 14, 17, -57, 46 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 250 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 185 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 289 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 288 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 105 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 349 },
			["Séntti|spineshatter"] = { 8, 7, 16, 348 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 189 },
			["Luxani|spineshatter"] = { 7, 4, -4, 221 },
			["Skullords|spineshatter"] = { 7, 4, 93, 172 },
			["Weavex|spineshatter"] = { 7, 4, 3, 161 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 165 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 166 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 140 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 105 },
			["Mblol|spineshatter"] = { 4, 3, -14, 20 },
			["Zanven|spineshatter"] = { 3, 4, -1, 105 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Пиноккио|anniversary"] = { 31, 17, 77, 21 },
			["Сократ|anniversary"] = { 31, 17, 77, 8 },
			["Clivv|spineshatter"] = { 24, 20, -13, 12 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 11 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 78 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 78 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 105 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 105 },
			["Vemma|spineshatter"] = { 14, 17, -57, 46 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 250 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 185 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 289 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 288 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 105 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 349 },
			["Séntti|spineshatter"] = { 8, 7, 16, 348 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 189 },
			["Luxani|spineshatter"] = { 7, 4, -4, 221 },
			["Skullords|spineshatter"] = { 7, 4, 93, 172 },
			["Weavex|spineshatter"] = { 7, 4, 3, 161 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 165 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 166 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 140 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 439 },
			["Dominus|spineshatter"] = { 7, 0, 53, 438 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 105 },
			["Mblol|spineshatter"] = { 4, 3, -14, 20 },
			["Zanven|spineshatter"] = { 3, 4, -1, 105 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Vemma|spineshatter"] = { 23, 27, -38, 46 },
			["Orcabrina|spineshatter"] = { 25, 24, 117, 78 },
			["Sustanøn|spineshatter"] = { 25, 24, 117, 78 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 21 },
			["Сократ|anniversary"] = { 31, 17, 77, 8 },
			["Clivv|spineshatter"] = { 24, 20, -13, 12 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 11 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 105 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 105 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 250 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 185 },
			["Görlöm|spineshatter"] = { 11, 15, 42, 349 },
			["Mblol|spineshatter"] = { 12, 12, -85, 20 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 289 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 288 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 105 },
			["Séntti|spineshatter"] = { 8, 7, 16, 348 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 189 },
			["Luxani|spineshatter"] = { 7, 4, -4, 221 },
			["Skullords|spineshatter"] = { 7, 4, 93, 172 },
			["Weavex|spineshatter"] = { 7, 4, 3, 161 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 165 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 166 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 1339 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 140 },
			["Riotx|spineshatter"] = { 8, 1, 23, 1350 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 439 },
			["Dominus|spineshatter"] = { 7, 0, 53, 438 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 105 },
			["Zanven|spineshatter"] = { 3, 4, -1, 105 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1365 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 285 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 1410 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1365 },
			["Qusy|spineshatter"] = { 0, 1, -13, 1409 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1365 },
		},
	},
}

