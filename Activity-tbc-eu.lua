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
	built = 1797206356,
	builtText = "2026-12-13 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 20, 15, 123, 18 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 18 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 45 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 45 },
			["Пиноккио|anniversary"] = { 18, 8, 78, 45 },
			["Clivv|spineshatter"] = { 14, 11, -24, 45 },
			["Daisyqt|spineshatter"] = { 14, 11, -24, 45 },
			["Сократ|anniversary"] = { 7, 5, 13, 45 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 45 },
			["Vemma|spineshatter"] = { 4, 7, -51, 45 },
			["Hurtie|spineshatter"] = { 1, 3, -18, 45 },
			["Zanven|spineshatter"] = { 1, 3, -18, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 20, 15, 123, 18 },
			["Sustanøn|spineshatter"] = { 20, 15, 123, 18 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 45 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 45 },
			["Пиноккио|anniversary"] = { 18, 8, 78, 45 },
			["Сократ|anniversary"] = { 18, 8, 78, 45 },
			["Clivv|spineshatter"] = { 14, 11, -24, 45 },
			["Daisyqt|spineshatter"] = { 14, 11, -24, 45 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 129 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 45 },
			["Skullords|spineshatter"] = { 7, 4, 93, 112 },
			["Vemma|spineshatter"] = { 4, 7, -51, 45 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 104 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 106 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 80 },
			["Luxani|spineshatter"] = { 5, 4, -21, 161 },
			["Weavex|spineshatter"] = { 5, 4, -16, 101 },
			["Kugellblitz|spineshatter"] = { 3, 5, -36, 125 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 45 },
			["Zanven|spineshatter"] = { 3, 4, -1, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 22, 15, 139, 18 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 18 },
			["Пиноккио|anniversary"] = { 22, 14, 38, 45 },
			["Сократ|anniversary"] = { 22, 14, 38, 45 },
			["Clivv|spineshatter"] = { 16, 15, -70, 45 },
			["Daisyqt|spineshatter"] = { 16, 15, -70, 45 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 45 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 45 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 190 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 125 },
			["Vemma|spineshatter"] = { 10, 14, -84, 45 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 229 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 227 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 45 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 289 },
			["Séntti|spineshatter"] = { 8, 7, 16, 288 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 129 },
			["Luxani|spineshatter"] = { 7, 4, -4, 161 },
			["Skullords|spineshatter"] = { 7, 4, 93, 112 },
			["Weavex|spineshatter"] = { 7, 4, 3, 101 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 104 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 106 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 80 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 45 },
			["Zanven|spineshatter"] = { 3, 4, -1, 45 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 22, 15, 139, 18 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 18 },
			["Пиноккио|anniversary"] = { 22, 14, 38, 45 },
			["Сократ|anniversary"] = { 22, 14, 38, 45 },
			["Clivv|spineshatter"] = { 16, 15, -70, 45 },
			["Daisyqt|spineshatter"] = { 16, 15, -70, 45 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 45 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 45 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 190 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 125 },
			["Vemma|spineshatter"] = { 10, 14, -84, 45 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 229 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 227 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 45 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 289 },
			["Séntti|spineshatter"] = { 8, 7, 16, 288 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 129 },
			["Luxani|spineshatter"] = { 7, 4, -4, 161 },
			["Skullords|spineshatter"] = { 7, 4, 93, 112 },
			["Weavex|spineshatter"] = { 7, 4, 3, 101 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 104 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 106 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 80 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 379 },
			["Dominus|spineshatter"] = { 7, 0, 53, 378 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 45 },
			["Zanven|spineshatter"] = { 3, 4, -1, 45 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 25, 24, 117, 18 },
			["Sustanøn|spineshatter"] = { 25, 24, 117, 18 },
			["Vemma|spineshatter"] = { 19, 24, -65, 45 },
			["Пиноккио|anniversary"] = { 22, 14, 38, 45 },
			["Сократ|anniversary"] = { 22, 14, 38, 45 },
			["Clivv|spineshatter"] = { 16, 15, -70, 45 },
			["Daisyqt|spineshatter"] = { 16, 15, -70, 45 },
			["Deathmedaddy|spineshatter"] = { 17, 14, -11, 45 },
			["Mixidermixer|spineshatter"] = { 17, 14, 9, 45 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 190 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 125 },
			["Görlöm|spineshatter"] = { 11, 15, 42, 289 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 229 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 227 },
			["Izabelyrg|spineshatter"] = { 11, 10, -77, 45 },
			["Mblol|spineshatter"] = { 8, 9, -71, 1300 },
			["Séntti|spineshatter"] = { 8, 7, 16, 288 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 129 },
			["Luxani|spineshatter"] = { 7, 4, -4, 161 },
			["Skullords|spineshatter"] = { 7, 4, 93, 112 },
			["Weavex|spineshatter"] = { 7, 4, 3, 101 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 104 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 106 },
			["Iggysmalls|spineshatter"] = { 8, 1, 29, 1279 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 80 },
			["Riotx|spineshatter"] = { 8, 1, 23, 1290 },
			["Dapqueue|spineshatter"] = { 7, 0, 55, 379 },
			["Dominus|spineshatter"] = { 7, 0, 53, 378 },
			["Hurtie|spineshatter"] = { 3, 4, 0, 45 },
			["Zanven|spineshatter"] = { 3, 4, -1, 45 },
			["Crazymonkeyx|spineshatter"] = { 5, 1, 21, 1382 },
			["Shadowteenx|spineshatter"] = { 5, 1, 19, 1305 },
			["Crymez|thunderstrike"] = { 3, 2, 34, 1415 },
			["Darcula|thunderstrike"] = { 3, 2, 34, 1412 },
			["Qusy|spineshatter"] = { 1, 3, -38, 1349 },
			["Darkmid|spineshatter"] = { 1, 2, -21, 1424 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 225 },
			["Grimroll|thunderstrike"] = { 0, 1, -8, 1427 },
			["Krombopulos|spineshatter"] = { 0, 1, -13, 1350 },
			["Proxvostix|spineshatter"] = { 0, 1, -17, 1305 },
			["Tenacîty|spineshatter"] = { 0, 1, -18, 1305 },
		},
	},
}

