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
	built = 1797296357,
	builtText = "2026-12-14 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 7, 2, 28, 18 },
			["Sustanøn|spineshatter"] = { 7, 2, 28, 18 },
			["Mblol|spineshatter"] = { 2, 6, -33, 28 },
			["Vemma|spineshatter"] = { 2, 6, -17, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Meramoon|spineshatter"] = { 18, 10, 36, 156 },
			["Tomatohead|spineshatter"] = { 18, 10, 12, 156 },
			["Clivv|spineshatter"] = { 9, 15, -28, 111 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 131 },
			["Quernx|spineshatter"] = { 15, 6, 26, 166 },
			["Stupidänimal|spineshatter"] = { 15, 6, 43, 165 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 112 },
			["Vemma|spineshatter"] = { 7, 9, -18, 29 },
			["Mblol|spineshatter"] = { 6, 7, -29, 28 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 18 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 18 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 153 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 154 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 20, 19, -93, 28 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 156 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 156 },
			["Quernx|spineshatter"] = { 21, 8, 19, 166 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 165 },
			["Forksache|spineshatter"] = { 12, 14, -25, 192 },
			["Clivv|spineshatter"] = { 9, 15, -28, 111 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 131 },
			["Vemma|spineshatter"] = { 10, 12, 0, 29 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 18 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 112 },
			["Firles|spineshatter"] = { 11, 4, 17, 285 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 285 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 18 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 192 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 252 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 153 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 212 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 154 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 105 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 336 },
			["Klissang|spineshatter"] = { 3, 1, 17, 285 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 223 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 184 },
			["Henchlex|spineshatter"] = { 1, 1, -7, 335 },
			["Udrii|spineshatter"] = { 1, 1, -12, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 28 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 156 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 156 },
			["Quernx|spineshatter"] = { 21, 8, 19, 166 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 165 },
			["Vemma|spineshatter"] = { 11, 16, -9, 29 },
			["Forksache|spineshatter"] = { 12, 14, -25, 192 },
			["Clivv|spineshatter"] = { 9, 15, -28, 111 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 131 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 18 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 18 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 112 },
			["Firles|spineshatter"] = { 11, 4, 17, 285 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 364 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 285 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 192 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 252 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 153 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 212 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 154 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 105 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 499 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 335 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 465 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 336 },
			["Klissang|spineshatter"] = { 3, 1, 17, 285 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 223 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 369 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 184 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 410 },
			["Icehell|spineshatter"] = { 2, 0, 7, 411 },
			["Udrii|spineshatter"] = { 1, 1, -12, 285 },
			["Doko|spineshatter"] = { 1, 0, 8, 391 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 465 },
			["Walida|spineshatter"] = { 1, 0, 8, 363 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 28 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 156 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 156 },
			["Quernx|spineshatter"] = { 21, 8, 19, 166 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 165 },
			["Vemma|spineshatter"] = { 11, 16, -9, 29 },
			["Forksache|spineshatter"] = { 12, 14, -25, 192 },
			["Clivv|spineshatter"] = { 9, 15, -28, 111 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 131 },
			["Hurtie|spineshatter"] = { 8, 15, -109, 1420 },
			["Zanven|spineshatter"] = { 8, 15, -110, 1420 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 18 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 18 },
			["Deathmedaddy|spineshatter"] = { 10, 9, -8, 1415 },
			["Mixidermixer|spineshatter"] = { 10, 9, 1, 1415 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 112 },
			["Firles|spineshatter"] = { 11, 4, 17, 285 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 364 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 285 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 192 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 252 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 153 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 212 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 154 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 105 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 499 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 335 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 465 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 336 },
			["Klissang|spineshatter"] = { 3, 1, 17, 285 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 223 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 369 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 184 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 410 },
			["Icehell|spineshatter"] = { 2, 0, 7, 411 },
			["Udrii|spineshatter"] = { 1, 1, -12, 285 },
			["Doko|spineshatter"] = { 1, 0, 8, 391 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 465 },
			["Walida|spineshatter"] = { 1, 0, 8, 363 },
		},
	},
}

