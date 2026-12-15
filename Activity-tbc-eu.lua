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
	built = 1797317959,
	builtText = "2026-12-15 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 20, 19, -93, 388 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 516 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 516 },
			["Quernx|spineshatter"] = { 21, 8, 19, 526 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 525 },
			["Forksache|spineshatter"] = { 12, 14, -25, 552 },
			["Clivv|spineshatter"] = { 9, 15, -28, 471 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 491 },
			["Vemma|spineshatter"] = { 10, 12, 0, 389 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 378 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 472 },
			["Firles|spineshatter"] = { 11, 4, 17, 645 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 645 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 378 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 552 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 612 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 513 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 572 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 514 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 465 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 696 },
			["Klissang|spineshatter"] = { 3, 1, 17, 645 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 583 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 544 },
			["Henchlex|spineshatter"] = { 1, 1, -7, 695 },
			["Udrii|spineshatter"] = { 1, 1, -12, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 388 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 516 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 516 },
			["Quernx|spineshatter"] = { 21, 8, 19, 526 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 525 },
			["Vemma|spineshatter"] = { 11, 16, -9, 389 },
			["Forksache|spineshatter"] = { 12, 14, -25, 552 },
			["Clivv|spineshatter"] = { 9, 15, -28, 471 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 491 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 378 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 378 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 472 },
			["Firles|spineshatter"] = { 11, 4, 17, 645 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 724 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 645 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 552 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 612 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 513 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 572 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 514 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 465 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 859 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 695 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 825 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 696 },
			["Klissang|spineshatter"] = { 3, 1, 17, 645 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 583 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 729 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 544 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 770 },
			["Icehell|spineshatter"] = { 2, 0, 7, 771 },
			["Udrii|spineshatter"] = { 1, 1, -12, 645 },
			["Doko|spineshatter"] = { 1, 0, 8, 752 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 825 },
			["Walida|spineshatter"] = { 1, 0, 8, 723 },
		},
	},
}

