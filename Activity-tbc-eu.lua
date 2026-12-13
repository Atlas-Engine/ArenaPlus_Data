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
	built = 1797202760,
	builtText = "2026-12-13 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 4, 93, 52 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 45 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 46 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 20 },
			["Weavex|spineshatter"] = { 5, 4, -16, 41 },
			["Hurtie|spineshatter"] = { 2, 1, 18, 56 },
			["Zanven|spineshatter"] = { 2, 1, 17, 56 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 130 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 65 },
			["Сократ|anniversary"] = { 15, 9, 25, 60 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 169 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 167 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 69 },
			["Luxani|spineshatter"] = { 7, 4, -4, 101 },
			["Skullords|spineshatter"] = { 7, 4, 93, 52 },
			["Weavex|spineshatter"] = { 7, 4, 3, 41 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 45 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 46 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 165 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 20 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 165 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 165 },
			["Hurtie|spineshatter"] = { 2, 1, 18, 56 },
			["Zanven|spineshatter"] = { 2, 1, 17, 56 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 165 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 165 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 130 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 65 },
			["Сократ|anniversary"] = { 15, 9, 25, 60 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 169 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 167 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 229 },
			["Séntti|spineshatter"] = { 8, 7, 16, 228 },
			["Vemma|spineshatter"] = { 6, 7, -33, 205 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 69 },
			["Luxani|spineshatter"] = { 7, 4, -4, 101 },
			["Skullords|spineshatter"] = { 7, 4, 93, 52 },
			["Weavex|spineshatter"] = { 7, 4, 3, 41 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 45 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 46 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 165 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 20 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 165 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 319 },
			["Dominus|spineshatter"] = { 7, 0, 53, 318 },
			["Clivv|spineshatter"] = { 2, 4, -46, 278 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 165 },
			["Hurtie|spineshatter"] = { 2, 1, 18, 56 },
			["Zanven|spineshatter"] = { 2, 1, 17, 56 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 165 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 165 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 21, 8, 58, 130 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 65 },
			["Сократ|anniversary"] = { 15, 9, 25, 60 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 169 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 167 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 229 },
			["Séntti|spineshatter"] = { 8, 7, 16, 228 },
			["Vemma|spineshatter"] = { 6, 7, -33, 205 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 69 },
			["Luxani|spineshatter"] = { 7, 4, -4, 101 },
			["Skullords|spineshatter"] = { 7, 4, 93, 52 },
			["Weavex|spineshatter"] = { 7, 4, 3, 41 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 45 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 46 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 165 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 20 },
			["Izabelyrg|spineshatter"] = { 6, 2, 11, 165 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 319 },
			["Dominus|spineshatter"] = { 7, 0, 53, 318 },
			["Clivv|spineshatter"] = { 2, 4, -46, 278 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 165 },
			["Hurtie|spineshatter"] = { 2, 1, 18, 56 },
			["Zanven|spineshatter"] = { 2, 1, 17, 56 },
			["Orcabrina|spineshatter"] = { 2, 0, 16, 165 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 165 },
			["Sustanøn|spineshatter"] = { 2, 0, 16, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 33, 18, 82, 130 },
			["Vemma|spineshatter"] = { 15, 17, -14, 205 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 65 },
			["Görlöm|spineshatter"] = { 11, 15, 42, 229 },
			["Сократ|anniversary"] = { 15, 9, 25, 60 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 169 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 167 },
			["Crymez|thunderstrike"] = { 11, 10, 17, 1355 },
			["Darcula|thunderstrike"] = { 11, 10, 17, 1352 },
			["Mblol|spineshatter"] = { 8, 9, -71, 1240 },
			["Skullords|spineshatter"] = { 9, 7, 80, 52 },
			["Palabola|spineshatter"] = { 8, 7, 8, 1425 },
			["Séntti|spineshatter"] = { 8, 7, 16, 228 },
			["Orcabrina|spineshatter"] = { 5, 9, -6, 165 },
			["Sustanøn|spineshatter"] = { 5, 9, -6, 165 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 69 },
			["Luxani|spineshatter"] = { 7, 4, -4, 101 },
			["Weavex|spineshatter"] = { 7, 4, 3, 41 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 45 },
			["Iggysmalls|spineshatter"] = { 8, 2, 12, 1219 },
			["Izabelyrg|spineshatter"] = { 7, 3, 6, 165 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 46 },
			["Riotx|spineshatter"] = { 8, 2, 6, 1230 },
			["Пиноккио|anniversary"] = { 4, 6, -40, 165 },
			["Crazymonkeyx|spineshatter"] = { 6, 3, -19, 1322 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 20 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 319 },
			["Dominus|spineshatter"] = { 7, 0, 53, 318 },
			["Itsrng|spineshatter"] = { 6, 1, 58, 1426 },
			["Qusy|spineshatter"] = { 3, 4, -49, 1289 },
			["Clivv|spineshatter"] = { 2, 4, -46, 278 },
			["Daisyqt|spineshatter"] = { 2, 4, -46, 165 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1245 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 1364 },
			["Hurtie|spineshatter"] = { 2, 1, 18, 56 },
			["Ilovejade|spineshatter"] = { 2, 1, -15, 1406 },
			["Invinciblexx|spineshatter"] = { 2, 1, -15, 1395 },
			["Zanven|spineshatter"] = { 2, 1, 17, 56 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 165 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1367 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 1290 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1245 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1245 },
		},
	},
}

