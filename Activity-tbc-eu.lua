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
	built = 1797220771,
	builtText = "2026-12-13 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 8, 15, -109, 160 },
			["Zanven|spineshatter"] = { 8, 15, -110, 160 },
			["Deathmedaddy|spineshatter"] = { 10, 9, -8, 155 },
			["Mixidermixer|spineshatter"] = { 10, 9, 1, 155 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 155 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 155 },
			["Clivv|spineshatter"] = { 22, 16, 33, 192 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 192 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 201 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 258 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 258 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 160 },
			["Zanven|spineshatter"] = { 11, 19, -111, 160 },
			["Сократ|anniversary"] = { 16, 8, 52, 188 },
			["Vemma|spineshatter"] = { 8, 10, -24, 226 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 286 },
			["Skullords|spineshatter"] = { 7, 4, 93, 352 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 345 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 346 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 320 },
			["Weavex|spineshatter"] = { 5, 4, -16, 341 },
			["Mblol|spineshatter"] = { 4, 3, -14, 201 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 155 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 155 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 201 },
			["Сократ|anniversary"] = { 31, 17, 77, 188 },
			["Clivv|spineshatter"] = { 24, 20, -13, 192 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 192 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 258 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 258 },
			["Vemma|spineshatter"] = { 14, 17, -57, 226 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 160 },
			["Zanven|spineshatter"] = { 11, 19, -111, 160 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 430 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 365 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 469 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 468 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 286 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 529 },
			["Séntti|spineshatter"] = { 8, 7, 16, 528 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 369 },
			["Luxani|spineshatter"] = { 7, 4, -4, 401 },
			["Skullords|spineshatter"] = { 7, 4, 93, 352 },
			["Weavex|spineshatter"] = { 7, 4, 3, 341 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 345 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 346 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 320 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 619 },
			["Dominus|spineshatter"] = { 7, 0, 53, 618 },
			["Mblol|spineshatter"] = { 4, 3, -14, 201 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 155 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 155 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 201 },
			["Сократ|anniversary"] = { 31, 17, 77, 188 },
			["Clivv|spineshatter"] = { 24, 20, -13, 192 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 192 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 258 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 258 },
			["Vemma|spineshatter"] = { 14, 18, -64, 226 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 160 },
			["Zanven|spineshatter"] = { 11, 19, -111, 160 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 430 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 365 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 469 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 468 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 286 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 529 },
			["Séntti|spineshatter"] = { 8, 7, 16, 528 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 369 },
			["Luxani|spineshatter"] = { 7, 4, -4, 401 },
			["Skullords|spineshatter"] = { 7, 4, 93, 352 },
			["Weavex|spineshatter"] = { 7, 4, 3, 341 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 345 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 346 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 320 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 619 },
			["Dominus|spineshatter"] = { 7, 0, 53, 618 },
			["Mblol|spineshatter"] = { 4, 3, -14, 201 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 466 },
		},
	},
}

