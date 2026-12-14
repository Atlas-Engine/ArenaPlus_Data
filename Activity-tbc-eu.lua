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
	built = 1797271157,
	builtText = "2026-12-14 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 45 },
			["Lôlgroundit|spineshatter"] = { 3, 1, 21, 8 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 79 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 45 },
			["Vemma|spineshatter"] = { 1, 4, -9, 84 },
			["Lôlgroundit|spineshatter"] = { 3, 1, 21, 8 },
			["Mblol|spineshatter"] = { 1, 3, -23, 81 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 79 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 45 },
			["Vemma|spineshatter"] = { 1, 4, -9, 84 },
			["Lôlgroundit|spineshatter"] = { 3, 1, 21, 8 },
			["Mblol|spineshatter"] = { 1, 3, -23, 81 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 79 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 45 },
			["Vemma|spineshatter"] = { 1, 4, -9, 84 },
			["Lôlgroundit|spineshatter"] = { 3, 1, 21, 8 },
			["Mblol|spineshatter"] = { 1, 3, -23, 81 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 995 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 995 },
			["Пиноккио|anniversary"] = { 31, 17, 77, 1041 },
			["Сократ|anniversary"] = { 31, 17, 77, 1028 },
			["Clivv|spineshatter"] = { 24, 20, -13, 1032 },
			["Daisyqt|spineshatter"] = { 24, 20, -13, 1031 },
			["Orcabrina|spineshatter"] = { 22, 15, 139, 1098 },
			["Sustanøn|spineshatter"] = { 22, 15, 139, 1098 },
			["Vemma|spineshatter"] = { 15, 21, -66, 84 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 1000 },
			["Zanven|spineshatter"] = { 11, 19, -111, 1000 },
			["Carrÿ|spineshatter"] = { 21, 8, 58, 1270 },
			["Kugellblitz|spineshatter"] = { 21, 8, 75, 1205 },
			["Hanmeimei|spineshatter"] = { 11, 11, -54, 1309 },
			["Trongodx|spineshatter"] = { 11, 11, -53, 1307 },
			["Izabelyrg|spineshatter"] = { 10, 9, -72, 1125 },
			["Görlöm|spineshatter"] = { 8, 7, 81, 1369 },
			["Séntti|spineshatter"] = { 8, 7, 16, 1368 },
			["Druidcoachxx|spineshatter"] = { 7, 4, -14, 1209 },
			["Luxani|spineshatter"] = { 7, 4, -4, 1241 },
			["Mblol|spineshatter"] = { 5, 6, -37, 81 },
			["Skullords|spineshatter"] = { 7, 4, 93, 1192 },
			["Weavex|spineshatter"] = { 7, 4, 3, 1181 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 1185 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 1186 },
			["Iogaila|spineshatter"] = { 3, 6, -40, 1160 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 79 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 45 },
			["Lôlgroundit|spineshatter"] = { 3, 1, 21, 8 },
			["Stungødx|spineshatter"] = { 0, 2, -44, 1305 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
}

