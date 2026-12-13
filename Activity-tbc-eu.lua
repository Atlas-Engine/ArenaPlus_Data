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
	built = 1797195558,
	builtText = "2026-12-13 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 10 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 49 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 47 },
			["Kugellblitz|spineshatter"] = { 18, 3, 111, 45 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 45 },
			["Сократ|anniversary"] = { 4, 6, -40, 45 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 45 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 45 },
			["Luxani|spineshatter"] = { 2, 0, 17, 45 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 45 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 45 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 45 },
			["Weavex|spineshatter"] = { 2, 0, 19, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 10 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 49 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 47 },
			["Kugellblitz|spineshatter"] = { 18, 3, 111, 45 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 109 },
			["Séntti|spineshatter"] = { 8, 7, 16, 108 },
			["Vemma|spineshatter"] = { 6, 7, -33, 85 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 45 },
			["Сократ|anniversary"] = { 4, 6, -40, 45 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 45 },
			["Clivv|spineshatter"] = { 2, 4, -46, 158 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 45 },
			["Luxani|spineshatter"] = { 2, 0, 17, 45 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 45 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 45 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 45 },
			["Weavex|spineshatter"] = { 2, 0, 19, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 10 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 49 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 47 },
			["Kugellblitz|spineshatter"] = { 18, 3, 111, 45 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 109 },
			["Séntti|spineshatter"] = { 8, 7, 16, 108 },
			["Vemma|spineshatter"] = { 6, 7, -33, 85 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 45 },
			["Сократ|anniversary"] = { 4, 6, -40, 45 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 45 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 199 },
			["Dominus|spineshatter"] = { 7, 0, 53, 198 },
			["Clivv|spineshatter"] = { 2, 4, -46, 158 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 45 },
			["Luxani|spineshatter"] = { 2, 0, 17, 45 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 45 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 45 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 45 },
			["Weavex|spineshatter"] = { 2, 0, 19, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 10 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 49 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 47 },
			["Kugellblitz|spineshatter"] = { 18, 3, 111, 45 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 109 },
			["Séntti|spineshatter"] = { 8, 7, 16, 108 },
			["Vemma|spineshatter"] = { 6, 7, -33, 85 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 45 },
			["Сократ|anniversary"] = { 4, 6, -40, 45 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 45 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 199 },
			["Dominus|spineshatter"] = { 7, 0, 53, 198 },
			["Clivv|spineshatter"] = { 2, 4, -46, 158 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 45 },
			["Luxani|spineshatter"] = { 2, 0, 17, 45 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 45 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 45 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 45 },
			["Weavex|spineshatter"] = { 2, 0, 19, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 33, 18, 82, 10 },
			["Vemma|spineshatter"] = { 15, 17, -14, 85 },
			["Görlöm|spineshatter"] = { 11, 15, 42, 109 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 49 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 47 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 1235 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 1232 },
			["Kugellblitz|spineshatter"] = { 18, 3, 111, 45 },
			["Mblol|spineshatter"] = { 8, 9, -71, 1120 },
			["Darkmid|spineshatter"] = { 7, 8, -65, 1244 },
			["Lôlgroundit|spineshatter"] = { 8, 7, -13, 1367 },
			["Palabola|spineshatter"] = { 8, 7, 8, 1305 },
			["Séntti|spineshatter"] = { 8, 7, 16, 108 },
			["Orcabrina|spineshatter"] = { 5, 9, -6, 45 },
			["Sustanøn|spineshatter"] = { 5, 9, -6, 45 },
			["Skullords|spineshatter"] = { 3, 9, -54, 1305 },
			["Aespo|spineshatter"] = { 9, 2, -22, 1379 },
			["Sunodaix|spineshatter"] = { 9, 2, 43, 1379 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 1099 },
			["Izabelyrg|spineshatter"] = { 7, 3, 6, 45 },
			["Riotx|spineshatter"] = { 8, 2, 6, 1110 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 45 },
			["Сократ|anniversary"] = { 4, 6, -40, 45 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 1202 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 199 },
			["Dominus|spineshatter"] = { 7, 0, 53, 198 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 1306 },
			["Qusy|spineshatter"] = { 3, 4, -49, 1169 },
			["Clivv|spineshatter"] = { 2, 4, -46, 158 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 45 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1125 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 1286 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 1275 },
			["Luxani|spineshatter"] = { 2, 0, 17, 45 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 45 },
			["Weavex|spineshatter"] = { 2, 0, 19, 45 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1247 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 1170 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1125 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1125 },
		},
	},
}

