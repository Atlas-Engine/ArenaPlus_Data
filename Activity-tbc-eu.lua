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
	built = 1797238761,
	builtText = "2026-12-14 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 455 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 455 },
			["Clivv|spineshatter"] = { 22, 16, 33, 492 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 491 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 501 },
			["Сократ|anniversary"] = { 27, 11, 117, 488 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 558 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 558 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 460 },
			["Zanven|spineshatter"] = { 11, 19, -111, 460 },
			["Vemma|spineshatter"] = { 8, 10, -24, 526 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 669 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 585 },
			["Skullords|spineshatter"] = { 7, 4, 93, 652 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 645 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 646 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 620 },
			["Luxani|spineshatter"] = { 5, 4, -21, 701 },
			["Weavex|spineshatter"] = { 5, 4, -16, 641 },
			["Kugellblitz|spineshatter"] = { 3, 5, -36, 665 },
			["Mblol|spineshatter"] = { 4, 3, -14, 500 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 455 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 455 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 501 },
			["Сократ|anniversary"] = { 31, 17, 77, 488 },
			["Clivv|spineshatter"] = { 24, 20, -13, 492 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 491 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 558 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 558 },
			["Vemma|spineshatter"] = { 14, 17, -57, 526 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 460 },
			["Zanven|spineshatter"] = { 11, 19, -111, 460 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 730 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 665 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 769 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 768 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 585 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 829 },
			["Séntti|spineshatter"] = { 8, 7, 16, 828 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 669 },
			["Luxani|spineshatter"] = { 7, 4, -4, 701 },
			["Skullords|spineshatter"] = { 7, 4, 93, 652 },
			["Weavex|spineshatter"] = { 7, 4, 3, 641 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 645 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 646 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 620 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 919 },
			["Dominus|spineshatter"] = { 7, 0, 53, 918 },
			["Mblol|spineshatter"] = { 4, 3, -14, 500 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 765 },
		},
	},
}

