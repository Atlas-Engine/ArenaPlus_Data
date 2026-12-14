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
	built = 1797263954,
	builtText = "2026-12-14 10:59 AM",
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
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 875 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 874 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 921 },
			["Сократ|anniversary"] = { 31, 17, 77, 908 },
			["Clivv|spineshatter"] = { 24, 20, -13, 912 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 911 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 978 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 978 },
			["Vemma|spineshatter"] = { 14, 17, -57, 946 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 880 },
			["Zanven|spineshatter"] = { 11, 19, -111, 880 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 1150 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 1085 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 1189 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 1187 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 1005 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 1249 },
			["Séntti|spineshatter"] = { 8, 7, 16, 1248 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 1089 },
			["Luxani|spineshatter"] = { 7, 4, -4, 1121 },
			["Skullords|spineshatter"] = { 7, 4, 93, 1071 },
			["Weavex|spineshatter"] = { 7, 4, 3, 1061 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 1064 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 1066 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 1040 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 1339 },
			["Dominus|spineshatter"] = { 7, 0, 53, 1338 },
			["Mblol|spineshatter"] = { 4, 3, -14, 920 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 1185 },
		},
	},
}

