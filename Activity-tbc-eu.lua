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
	built = 1797310760,
	builtText = "2026-12-14 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 9, 15, -28, 351 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 352 },
			["Vemma|spineshatter"] = { 7, 9, -18, 269 },
			["Mblol|spineshatter"] = { 6, 7, -29, 268 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 258 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 258 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 20, 19, -93, 268 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 396 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 396 },
			["Quernx|spineshatter"] = { 21, 8, 19, 406 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 405 },
			["Forksache|spineshatter"] = { 12, 14, -25, 432 },
			["Clivv|spineshatter"] = { 9, 15, -28, 351 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 371 },
			["Vemma|spineshatter"] = { 10, 12, 0, 269 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 258 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 258 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 352 },
			["Firles|spineshatter"] = { 11, 4, 17, 525 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 604 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 525 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 432 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 492 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 393 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 452 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 394 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 345 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 575 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 705 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 576 },
			["Klissang|spineshatter"] = { 3, 1, 17, 525 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 463 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 609 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 424 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 650 },
			["Icehell|spineshatter"] = { 2, 0, 7, 651 },
			["Udrii|spineshatter"] = { 1, 1, -12, 525 },
			["Doko|spineshatter"] = { 1, 0, 8, 632 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 705 },
			["Walida|spineshatter"] = { 1, 0, 8, 603 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 268 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 396 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 396 },
			["Quernx|spineshatter"] = { 21, 8, 19, 406 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 405 },
			["Vemma|spineshatter"] = { 11, 16, -9, 269 },
			["Forksache|spineshatter"] = { 12, 14, -25, 432 },
			["Clivv|spineshatter"] = { 9, 15, -28, 351 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 371 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 258 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 258 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 352 },
			["Firles|spineshatter"] = { 11, 4, 17, 525 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 604 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 525 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 432 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 492 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 393 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 452 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 394 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 345 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 739 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 575 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 705 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 576 },
			["Klissang|spineshatter"] = { 3, 1, 17, 525 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 463 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 609 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 424 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 650 },
			["Icehell|spineshatter"] = { 2, 0, 7, 651 },
			["Udrii|spineshatter"] = { 1, 1, -12, 525 },
			["Doko|spineshatter"] = { 1, 0, 8, 632 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 705 },
			["Walida|spineshatter"] = { 1, 0, 8, 603 },
		},
	},
}

