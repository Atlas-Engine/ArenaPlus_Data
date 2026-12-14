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
	built = 1797278358,
	builtText = "2026-12-14 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Sustanøn|spineshatter"] = { 5, 6, -6, 38 },
			["Mblol|spineshatter"] = { 4, 3, -15, 60 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 36 },
			["Henchlex|spineshatter"] = { 1, 1, -7, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 64 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 63 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 38 },
			["Mblol|spineshatter"] = { 4, 3, -15, 60 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 35 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 165 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 36 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 69 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 110 },
			["Icehell|spineshatter"] = { 2, 0, 7, 111 },
			["Doko|spineshatter"] = { 1, 0, 8, 91 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 165 },
			["Walida|spineshatter"] = { 1, 0, 8, 63 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 64 },
			["Mblol|spineshatter"] = { 5, 6, -38, 60 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 63 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 38 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 199 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 35 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 165 },
			["Vemma|spineshatter"] = { 1, 4, -9, 204 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 36 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 69 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 110 },
			["Icehell|spineshatter"] = { 2, 0, 7, 111 },
			["Doko|spineshatter"] = { 1, 0, 8, 91 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 165 },
			["Walida|spineshatter"] = { 1, 0, 8, 63 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 64 },
			["Mblol|spineshatter"] = { 5, 6, -38, 60 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 63 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 38 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 199 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 35 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 165 },
			["Vemma|spineshatter"] = { 1, 4, -9, 204 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 36 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 69 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 110 },
			["Icehell|spineshatter"] = { 2, 0, 7, 111 },
			["Doko|spineshatter"] = { 1, 0, 8, 91 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 165 },
			["Walida|spineshatter"] = { 1, 0, 8, 63 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 1115 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 1115 },
			["Orcabrina|spineshatter"] = { 27, 21, 133, 63 },
			["Sustanøn|spineshatter"] = { 27, 21, 133, 38 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 1161 },
			["Сократ|anniversary"] = { 31, 17, 77, 1148 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 1151 },
			["Clivv|spineshatter"] = { 22, 16, 33, 1152 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 1120 },
			["Zanven|spineshatter"] = { 11, 19, -111, 1120 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 1390 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 1325 },
			["Vemma|spineshatter"] = { 9, 14, -33, 204 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 1429 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 1427 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 1245 },
			["Mblol|spineshatter"] = { 9, 9, -52, 60 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 64 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 1329 },
			["Luxani|spineshatter"] = { 7, 4, -4, 1361 },
			["Skullords|spineshatter"] = { 7, 4, 93, 1312 },
			["Weavex|spineshatter"] = { 7, 4, 3, 1301 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 1305 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 1306 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 1280 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 199 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 35 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 165 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 36 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 69 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 110 },
			["Icehell|spineshatter"] = { 2, 0, 7, 111 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 1425 },
			["Doko|spineshatter"] = { 1, 0, 8, 91 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 165 },
			["Walida|spineshatter"] = { 1, 0, 8, 63 },
		},
	},
}

