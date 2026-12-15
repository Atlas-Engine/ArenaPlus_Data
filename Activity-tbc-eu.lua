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
	built = 1797303559,
	builtText = "2026-12-14 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 7, 2, 28, 138 },
			["Sustanøn|spineshatter"] = { 7, 2, 28, 138 },
			["Mblol|spineshatter"] = { 2, 6, -33, 148 },
			["Vemma|spineshatter"] = { 2, 6, -17, 149 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Meramoon|spineshatter"] = { 18, 10, 36, 276 },
			["Tomatohead|spineshatter"] = { 18, 10, 12, 276 },
			["Clivv|spineshatter"] = { 9, 15, -28, 231 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 251 },
			["Vemma|spineshatter"] = { 10, 12, 0, 149 },
			["Quernx|spineshatter"] = { 15, 6, 26, 286 },
			["Stupidänimal|spineshatter"] = { 15, 6, 43, 285 },
			["Forksache|spineshatter"] = { 7, 10, -17, 312 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 232 },
			["Mblol|spineshatter"] = { 6, 7, -29, 148 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 138 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 312 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 138 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 273 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 332 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 274 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 225 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 343 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 304 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 148 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 276 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 276 },
			["Quernx|spineshatter"] = { 21, 8, 19, 286 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 285 },
			["Vemma|spineshatter"] = { 11, 16, -9, 149 },
			["Forksache|spineshatter"] = { 12, 14, -25, 312 },
			["Clivv|spineshatter"] = { 9, 15, -28, 231 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 251 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 138 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 138 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 232 },
			["Firles|spineshatter"] = { 11, 4, 17, 405 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 484 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 405 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 312 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 372 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 273 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 332 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 274 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 225 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 619 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 455 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 585 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 456 },
			["Klissang|spineshatter"] = { 3, 1, 17, 405 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 343 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 489 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 304 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 530 },
			["Icehell|spineshatter"] = { 2, 0, 7, 531 },
			["Udrii|spineshatter"] = { 1, 1, -12, 405 },
			["Doko|spineshatter"] = { 1, 0, 8, 512 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 585 },
			["Walida|spineshatter"] = { 1, 0, 8, 483 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 148 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 276 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 276 },
			["Quernx|spineshatter"] = { 21, 8, 19, 286 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 285 },
			["Vemma|spineshatter"] = { 11, 16, -9, 149 },
			["Forksache|spineshatter"] = { 12, 14, -25, 312 },
			["Clivv|spineshatter"] = { 9, 15, -28, 231 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 251 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 138 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 138 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 232 },
			["Firles|spineshatter"] = { 11, 4, 17, 405 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 484 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 405 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 312 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 372 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 273 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 332 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 274 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 225 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 619 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 455 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 585 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 456 },
			["Klissang|spineshatter"] = { 3, 1, 17, 405 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 343 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 489 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 304 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 530 },
			["Icehell|spineshatter"] = { 2, 0, 7, 531 },
			["Udrii|spineshatter"] = { 1, 1, -12, 405 },
			["Doko|spineshatter"] = { 1, 0, 8, 512 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 585 },
			["Walida|spineshatter"] = { 1, 0, 8, 483 },
		},
	},
}

