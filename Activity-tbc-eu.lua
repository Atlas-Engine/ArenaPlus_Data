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
	built = 1797199160,
	builtText = "2026-12-13 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 9 },
			["Luxani|spineshatter"] = { 5, 4, -21, 41 },
			["Kugellblitz|spineshatter"] = { 3, 5, -36, 5 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 70 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 5 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 109 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 107 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 169 },
			["Séntti|spineshatter"] = { 8, 7, 16, 168 },
			["Vemma|spineshatter"] = { 6, 7, -33, 145 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 9 },
			["Luxani|spineshatter"] = { 7, 4, -4, 41 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 105 },
			["Сократ|anniversary"] = { 4, 6, -40, 105 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 105 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 105 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 105 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 105 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 105 },
			["Weavex|spineshatter"] = { 2, 0, 19, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 70 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 5 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 109 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 107 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 169 },
			["Séntti|spineshatter"] = { 8, 7, 16, 168 },
			["Vemma|spineshatter"] = { 6, 7, -33, 145 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 9 },
			["Luxani|spineshatter"] = { 7, 4, -4, 41 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 105 },
			["Сократ|anniversary"] = { 4, 6, -40, 105 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 105 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 259 },
			["Dominus|spineshatter"] = { 7, 0, 53, 258 },
			["Clivv|spineshatter"] = { 2, 4, -46, 218 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 105 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 105 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 105 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 105 },
			["Weavex|spineshatter"] = { 2, 0, 19, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 70 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 5 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 109 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 107 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 169 },
			["Séntti|spineshatter"] = { 8, 7, 16, 168 },
			["Vemma|spineshatter"] = { 6, 7, -33, 145 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 9 },
			["Luxani|spineshatter"] = { 7, 4, -4, 41 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 105 },
			["Сократ|anniversary"] = { 4, 6, -40, 105 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 105 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 259 },
			["Dominus|spineshatter"] = { 7, 0, 53, 258 },
			["Clivv|spineshatter"] = { 2, 4, -46, 218 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 105 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 105 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 105 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 105 },
			["Weavex|spineshatter"] = { 2, 0, 19, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 33, 18, 82, 70 },
			["Vemma|spineshatter"] = { 15, 17, -14, 145 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 5 },
			["Görlöm|spineshatter"] = { 11, 15, 42, 169 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 109 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 107 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 1295 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 1292 },
			["Mblol|spineshatter"] = { 8, 9, -71, 1180 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 1304 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 1427 },
			["Palabola|spineshatter"] = { 8, 7, 8, 1365 },
			["Séntti|spineshatter"] = { 8, 7, 16, 168 },
			["Orcabrina|spineshatter"] = { 5, 9, -6, 105 },
			["Sustanøn|spineshatter"] = { 5, 9, -6, 105 },
			["Aespo|spineshatter"] = { 9, 2, -22, 1439 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 9 },
			["Luxani|spineshatter"] = { 7, 4, -4, 41 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 1439 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 1159 },
			["Izabelyrg|spineshatter"] = { 7, 3, 6, 105 },
			["Riotx|spineshatter"] = { 8, 2, 6, 1170 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 105 },
			["Сократ|anniversary"] = { 4, 6, -40, 105 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 1262 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 259 },
			["Dominus|spineshatter"] = { 7, 0, 53, 258 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 1366 },
			["Qusy|spineshatter"] = { 3, 4, -49, 1229 },
			["Clivv|spineshatter"] = { 2, 4, -46, 218 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 105 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1185 },
			["Skullords|spineshatter"] = { 2, 3, -13, 1365 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 1346 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 1335 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 105 },
			["Weavex|spineshatter"] = { 2, 0, 19, 105 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1307 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 1230 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1185 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1185 },
		},
	},
}

