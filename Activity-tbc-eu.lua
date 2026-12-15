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
	built = 1797325182,
	builtText = "2026-12-15 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Meramoon|spineshatter"] = { 18, 10, 36, 637 },
			["Tomatohead|spineshatter"] = { 18, 10, 12, 637 },
			["Clivv|spineshatter"] = { 9, 15, -28, 591 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 611 },
			["Vemma|spineshatter"] = { 10, 12, 0, 510 },
			["Quernx|spineshatter"] = { 15, 6, 26, 647 },
			["Stupidänimal|spineshatter"] = { 15, 6, 43, 646 },
			["Forksache|spineshatter"] = { 7, 10, -17, 672 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 592 },
			["Mblol|spineshatter"] = { 6, 7, -29, 509 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 499 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 672 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 498 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 633 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 692 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 635 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 586 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 703 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 664 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 509 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 637 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 637 },
			["Quernx|spineshatter"] = { 21, 8, 19, 647 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 646 },
			["Vemma|spineshatter"] = { 11, 16, -9, 510 },
			["Forksache|spineshatter"] = { 12, 14, -25, 672 },
			["Clivv|spineshatter"] = { 9, 15, -28, 591 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 611 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 499 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 498 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 592 },
			["Firles|spineshatter"] = { 11, 4, 17, 766 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 845 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 766 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 672 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 733 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 633 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 692 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 635 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 586 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 980 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 816 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 946 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 817 },
			["Klissang|spineshatter"] = { 3, 1, 17, 766 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 703 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 849 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 664 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 891 },
			["Icehell|spineshatter"] = { 2, 0, 7, 891 },
			["Udrii|spineshatter"] = { 1, 1, -12, 766 },
			["Doko|spineshatter"] = { 1, 0, 8, 872 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 946 },
			["Walida|spineshatter"] = { 1, 0, 8, 844 },
		},
	},
}

