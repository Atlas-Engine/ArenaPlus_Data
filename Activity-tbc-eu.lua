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
	built = 1797235174,
	builtText = "2026-12-14 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 395 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 395 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 441 },
			["Сократ|anniversary"] = { 31, 17, 77, 428 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 432 },
			["Clivv|spineshatter"] = { 22, 16, 33, 432 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 498 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 498 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 400 },
			["Zanven|spineshatter"] = { 11, 19, -111, 400 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 670 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 605 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 709 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 708 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 526 },
			["Vemma|spineshatter"] = { 8, 10, -24, 466 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 609 },
			["Luxani|spineshatter"] = { 7, 4, -4, 641 },
			["Skullords|spineshatter"] = { 7, 4, 93, 592 },
			["Weavex|spineshatter"] = { 7, 4, 3, 581 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 585 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 586 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 560 },
			["Mblol|spineshatter"] = { 4, 3, -14, 441 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 395 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 395 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 441 },
			["Сократ|anniversary"] = { 31, 17, 77, 428 },
			["Clivv|spineshatter"] = { 24, 20, -13, 432 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 432 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 498 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 498 },
			["Vemma|spineshatter"] = { 14, 17, -57, 466 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 400 },
			["Zanven|spineshatter"] = { 11, 19, -111, 400 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 670 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 605 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 709 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 708 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 526 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 770 },
			["Séntti|spineshatter"] = { 8, 7, 16, 768 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 609 },
			["Luxani|spineshatter"] = { 7, 4, -4, 641 },
			["Skullords|spineshatter"] = { 7, 4, 93, 592 },
			["Weavex|spineshatter"] = { 7, 4, 3, 581 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 585 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 586 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 560 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 859 },
			["Dominus|spineshatter"] = { 7, 0, 53, 858 },
			["Mblol|spineshatter"] = { 4, 3, -14, 441 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 706 },
		},
	},
}

