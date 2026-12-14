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
	built = 1797285561,
	builtText = "2026-12-14 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 7, 10, -17, 12 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 12 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 32 },
			["Vemma|spineshatter"] = { 3, 3, 18, 22 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 43 },
			["Kugellblitz|spineshatter"] = { 0, 2, -26, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 12, 14, -25, 12 },
			["Mblol|spineshatter"] = { 14, 12, -64, 71 },
			["Firles|spineshatter"] = { 11, 4, 17, 105 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 158 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 105 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 12 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 72 },
			["Quernx|spineshatter"] = { 6, 2, -7, 105 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 105 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 32 },
			["Vemma|spineshatter"] = { 3, 3, 18, 22 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 156 },
			["Klissang|spineshatter"] = { 3, 1, 17, 105 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 43 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 105 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 105 },
			["Henchlex|spineshatter"] = { 1, 1, -7, 155 },
			["Kugellblitz|spineshatter"] = { 0, 2, -26, 20 },
			["Udrii|spineshatter"] = { 1, 1, -12, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 15, -87, 71 },
			["Forksache|spineshatter"] = { 12, 14, -25, 12 },
			["Firles|spineshatter"] = { 11, 4, 17, 105 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 184 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 183 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 158 },
			["Vemma|spineshatter"] = { 4, 7, 9, 22 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 105 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 12 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 72 },
			["Quernx|spineshatter"] = { 6, 2, -7, 105 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 105 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 32 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 319 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 155 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 156 },
			["Klissang|spineshatter"] = { 3, 1, 17, 105 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 43 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 189 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 105 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 105 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 230 },
			["Icehell|spineshatter"] = { 2, 0, 7, 231 },
			["Kugellblitz|spineshatter"] = { 0, 2, -26, 20 },
			["Udrii|spineshatter"] = { 1, 1, -12, 105 },
			["Doko|spineshatter"] = { 1, 0, 8, 212 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 285 },
			["Walida|spineshatter"] = { 1, 0, 8, 183 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 15, 15, -87, 71 },
			["Forksache|spineshatter"] = { 12, 14, -25, 12 },
			["Firles|spineshatter"] = { 11, 4, 17, 105 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 184 },
			["Orcabrina|spineshatter"] = { 5, 6, -6, 183 },
			["Sustanøn|spineshatter"] = { 5, 6, -6, 158 },
			["Vemma|spineshatter"] = { 4, 7, 9, 22 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 105 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 12 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 72 },
			["Quernx|spineshatter"] = { 6, 2, -7, 105 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 105 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 32 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 319 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 155 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 156 },
			["Klissang|spineshatter"] = { 3, 1, 17, 105 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 43 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 189 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 105 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 105 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 230 },
			["Icehell|spineshatter"] = { 2, 0, 7, 231 },
			["Kugellblitz|spineshatter"] = { 0, 2, -26, 20 },
			["Udrii|spineshatter"] = { 1, 1, -12, 105 },
			["Doko|spineshatter"] = { 1, 0, 8, 212 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 285 },
			["Walida|spineshatter"] = { 1, 0, 8, 183 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deathmedaddy|spineshatter"] = { 27, 23, -19, 1235 },
			["Mixidermixer|spineshatter"] = { 27, 23, 10, 1235 },
			["Orcabrina|spineshatter"] = { 25, 21, 117, 183 },
			["Sustanøn|spineshatter"] = { 25, 21, 117, 158 },
			["Clivv|spineshatter"] = { 22, 16, 33, 1272 },
			["Daisyqt|spineshatter"] = { 22, 16, 33, 1271 },
			["Пиноккио|anniversary"] = { 27, 11, 117, 1281 },
			["Mblol|spineshatter"] = { 19, 18, -101, 71 },
			["Hurtie|spineshatter"] = { 11, 19, -109, 1240 },
			["Zanven|spineshatter"] = { 11, 19, -111, 1240 },
			["Vemma|spineshatter"] = { 12, 17, -15, 22 },
			["Forksache|spineshatter"] = { 12, 14, -25, 12 },
			["Сократ|anniversary"] = { 16, 8, 52, 1268 },
			["Iogaila|spineshatter"] = { 9, 10, -5, 105 },
			["Firles|spineshatter"] = { 11, 4, 17, 105 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 184 },
			["Izabelyrg|spineshatter"] = { 4, 7, -83, 1365 },
			["Skullords|spineshatter"] = { 7, 4, 93, 1432 },
			["Davedosx|spineshatter"] = { 6, 4, 9, 1425 },
			["Milkywetspot|spineshatter"] = { 6, 4, 24, 1426 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 12 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 72 },
			["Weavex|spineshatter"] = { 5, 4, -16, 1421 },
			["Quernx|spineshatter"] = { 6, 2, -7, 105 },
			["Stupidänimal|spineshatter"] = { 6, 2, 10, 105 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 32 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 319 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 155 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 156 },
			["Klissang|spineshatter"] = { 3, 1, 17, 105 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 43 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 189 },
			["Meramoon|spineshatter"] = { 0, 3, -45, 105 },
			["Tomatohead|spineshatter"] = { 0, 3, -49, 105 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 230 },
			["Icehell|spineshatter"] = { 2, 0, 7, 231 },
			["Kugellblitz|spineshatter"] = { 0, 2, -26, 20 },
			["Udrii|spineshatter"] = { 1, 1, -12, 105 },
			["Doko|spineshatter"] = { 1, 0, 8, 212 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 285 },
			["Walida|spineshatter"] = { 1, 0, 8, 183 },
		},
	},
}

