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
	built = 1797307158,
	builtText = "2026-12-14 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Meramoon|spineshatter"] = { 18, 10, 36, 336 },
			["Tomatohead|spineshatter"] = { 18, 10, 12, 336 },
			["Clivv|spineshatter"] = { 9, 15, -28, 291 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 311 },
			["Quernx|spineshatter"] = { 15, 6, 26, 346 },
			["Stupidänimal|spineshatter"] = { 15, 6, 43, 345 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 292 },
			["Vemma|spineshatter"] = { 7, 9, -18, 209 },
			["Mblol|spineshatter"] = { 6, 7, -29, 208 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 198 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 198 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 333 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 334 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 208 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 336 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 336 },
			["Quernx|spineshatter"] = { 21, 8, 19, 346 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 345 },
			["Vemma|spineshatter"] = { 11, 16, -9, 209 },
			["Forksache|spineshatter"] = { 12, 14, -25, 372 },
			["Clivv|spineshatter"] = { 9, 15, -28, 291 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 311 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 198 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 198 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 292 },
			["Firles|spineshatter"] = { 11, 4, 17, 465 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 544 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 465 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 372 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 432 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 333 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 392 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 334 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 285 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 679 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 515 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 645 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 516 },
			["Klissang|spineshatter"] = { 3, 1, 17, 465 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 403 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 549 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 364 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 590 },
			["Icehell|spineshatter"] = { 2, 0, 7, 591 },
			["Udrii|spineshatter"] = { 1, 1, -12, 465 },
			["Doko|spineshatter"] = { 1, 0, 8, 571 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 645 },
			["Walida|spineshatter"] = { 1, 0, 8, 543 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 208 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 336 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 336 },
			["Quernx|spineshatter"] = { 21, 8, 19, 346 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 345 },
			["Vemma|spineshatter"] = { 11, 16, -9, 209 },
			["Forksache|spineshatter"] = { 12, 14, -25, 372 },
			["Clivv|spineshatter"] = { 9, 15, -28, 291 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 311 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 198 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 198 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 292 },
			["Firles|spineshatter"] = { 11, 4, 17, 465 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 544 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 465 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 372 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 432 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 333 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 392 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 334 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 285 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 679 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 515 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 645 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 516 },
			["Klissang|spineshatter"] = { 3, 1, 17, 465 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 403 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 549 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 364 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 590 },
			["Icehell|spineshatter"] = { 2, 0, 7, 591 },
			["Udrii|spineshatter"] = { 1, 1, -12, 465 },
			["Doko|spineshatter"] = { 1, 0, 8, 571 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 645 },
			["Walida|spineshatter"] = { 1, 0, 8, 543 },
		},
	},
}

