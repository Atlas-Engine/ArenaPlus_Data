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
	built = 1797260359,
	builtText = "2026-12-14 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 815 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 815 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 861 },
			["Сократ|anniversary"] = { 31, 17, 77, 848 },
			["Clivv|spineshatter"] = { 24, 20, -13, 852 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 851 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 918 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 918 },
			["Vemma|spineshatter"] = { 14, 17, -57, 886 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 820 },
			["Zanven|spineshatter"] = { 11, 19, -111, 820 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 1090 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 1025 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 1129 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 1127 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 945 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 1189 },
			["Séntti|spineshatter"] = { 8, 7, 16, 1188 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 1029 },
			["Luxani|spineshatter"] = { 7, 4, -4, 1061 },
			["Skullords|spineshatter"] = { 7, 4, 93, 1012 },
			["Weavex|spineshatter"] = { 7, 4, 3, 1001 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 1005 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 1006 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 980 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 1279 },
			["Dominus|spineshatter"] = { 7, 0, 53, 1278 },
			["Mblol|spineshatter"] = { 4, 3, -14, 860 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 1125 },
		},
	},
}

