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
	built = 1797242360,
	builtText = "2026-12-14 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 515 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 515 },
			["Clivv|spineshatter"] = { 22, 16, 33, 552 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 551 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 561 },
			["Orcabrina|spineshatter"] = { 20, 15, 123, 618 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 618 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 520 },
			["Zanven|spineshatter"] = { 11, 19, -111, 520 },
			["Сократ|anniversary"] = { 16, 8, 52, 548 },
			["Vemma|spineshatter"] = { 8, 10, -24, 586 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 645 },
			["Skullords|spineshatter"] = { 7, 4, 93, 712 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 705 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 706 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 680 },
			["Weavex|spineshatter"] = { 5, 4, -16, 701 },
			["Mblol|spineshatter"] = { 4, 3, -14, 560 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 515 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 515 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 561 },
			["Сократ|anniversary"] = { 31, 17, 77, 548 },
			["Clivv|spineshatter"] = { 24, 20, -13, 552 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 551 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 618 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 618 },
			["Vemma|spineshatter"] = { 14, 17, -57, 586 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 520 },
			["Zanven|spineshatter"] = { 11, 19, -111, 520 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 790 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 725 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 829 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 827 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 645 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 889 },
			["Séntti|spineshatter"] = { 8, 7, 16, 888 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 729 },
			["Luxani|spineshatter"] = { 7, 4, -4, 761 },
			["Skullords|spineshatter"] = { 7, 4, 93, 712 },
			["Weavex|spineshatter"] = { 7, 4, 3, 701 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 705 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 706 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 680 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 979 },
			["Dominus|spineshatter"] = { 7, 0, 53, 978 },
			["Mblol|spineshatter"] = { 4, 3, -14, 560 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 825 },
		},
	},
}

