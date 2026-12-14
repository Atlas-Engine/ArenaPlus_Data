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
	built = 1797274760,
	builtText = "2026-12-14 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 3, 1, 38, 48 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 9 },
			["Henchlex|spineshatter"] = { 1, 2, -16, 10 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 50 },
			["Icehell|spineshatter"] = { 2, 0, 7, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 6, 2, 59, 48 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 139 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 105 },
			["Vemma|spineshatter"] = { 1, 4, -9, 144 },
			["Mblol|spineshatter"] = { 1, 3, -23, 141 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 9 },
			["Henchlex|spineshatter"] = { 1, 2, -16, 10 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 50 },
			["Icehell|spineshatter"] = { 2, 0, 7, 51 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 6, 2, 59, 48 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 139 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 105 },
			["Vemma|spineshatter"] = { 1, 4, -9, 144 },
			["Mblol|spineshatter"] = { 1, 3, -23, 141 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 9 },
			["Henchlex|spineshatter"] = { 1, 2, -16, 10 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 50 },
			["Icehell|spineshatter"] = { 2, 0, 7, 51 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 6, 2, 59, 48 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 139 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 105 },
			["Vemma|spineshatter"] = { 1, 4, -9, 144 },
			["Mblol|spineshatter"] = { 1, 3, -23, 141 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 9 },
			["Henchlex|spineshatter"] = { 1, 2, -16, 10 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 50 },
			["Icehell|spineshatter"] = { 2, 0, 7, 51 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 1055 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 1055 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 1101 },
			["Сократ|anniversary"] = { 31, 17, 77, 1088 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 1091 },
			["Clivv|spineshatter"] = { 22, 16, 33, 1092 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 1158 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 1158 },
			["Vemma|spineshatter"] = { 15, 21, -66, 144 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 1060 },
			["Zanven|spineshatter"] = { 11, 19, -111, 1060 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 1330 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 1265 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 1369 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 1367 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 1185 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 1429 },
			["Séntti|spineshatter"] = { 8, 7, 16, 1428 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 1269 },
			["Luxani|spineshatter"] = { 7, 4, -4, 1301 },
			["Mblol|spineshatter"] = { 5, 6, -37, 141 },
			["Skullords|spineshatter"] = { 7, 4, 93, 1252 },
			["Weavex|spineshatter"] = { 7, 4, 3, 1241 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 1245 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 1246 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 1220 },
			["Lôlgroundit|spineshatter"] = { 6, 2, 59, 48 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 139 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 105 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 9 },
			["Henchlex|spineshatter"] = { 1, 2, -16, 10 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 50 },
			["Icehell|spineshatter"] = { 2, 0, 7, 51 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 1365 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 105 },
		},
	},
}

