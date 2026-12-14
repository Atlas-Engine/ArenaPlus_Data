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
	built = 1797245959,
	builtText = "2026-12-14 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 575 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 575 },
			["Clivv|spineshatter"] = { 22, 16, 33, 612 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 611 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 621 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 678 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 678 },
			["Hurtie|spineshatter"] = { 9, 18, -127, 580 },
			["Zanven|spineshatter"] = { 9, 18, -128, 580 },
			["Сократ|anniversary"] = { 16, 8, 52, 608 },
			["Vemma|spineshatter"] = { 8, 10, -24, 646 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 705 },
			["Mblol|spineshatter"] = { 4, 3, -14, 620 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 575 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 575 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 621 },
			["Сократ|anniversary"] = { 31, 17, 77, 608 },
			["Clivv|spineshatter"] = { 24, 20, -13, 612 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 611 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 678 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 678 },
			["Vemma|spineshatter"] = { 14, 17, -57, 646 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 580 },
			["Zanven|spineshatter"] = { 11, 19, -111, 580 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 850 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 785 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 889 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 887 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 705 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 949 },
			["Séntti|spineshatter"] = { 8, 7, 16, 948 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 789 },
			["Luxani|spineshatter"] = { 7, 4, -4, 821 },
			["Skullords|spineshatter"] = { 7, 4, 93, 772 },
			["Weavex|spineshatter"] = { 7, 4, 3, 761 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 765 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 766 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 740 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 1039 },
			["Dominus|spineshatter"] = { 7, 0, 53, 1038 },
			["Mblol|spineshatter"] = { 4, 3, -14, 620 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 885 },
		},
	},
}

