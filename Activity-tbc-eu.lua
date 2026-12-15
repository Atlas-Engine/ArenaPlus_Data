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
	built = 1797321559,
	builtText = "2026-12-15 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 16, 16, -78, 448 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 576 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 576 },
			["Quernx|spineshatter"] = { 21, 8, 19, 586 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 585 },
			["Forksache|spineshatter"] = { 12, 14, -25, 612 },
			["Clivv|spineshatter"] = { 9, 15, -28, 531 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 551 },
			["Vemma|spineshatter"] = { 10, 12, 0, 449 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 532 },
			["Firles|spineshatter"] = { 11, 4, 17, 705 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 705 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 438 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 612 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 672 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 438 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 573 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 632 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 574 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 525 },
			["Klissang|spineshatter"] = { 3, 1, 17, 705 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 643 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 604 },
			["Udrii|spineshatter"] = { 1, 1, -12, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 448 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 576 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 576 },
			["Quernx|spineshatter"] = { 21, 8, 19, 586 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 585 },
			["Vemma|spineshatter"] = { 11, 16, -9, 449 },
			["Forksache|spineshatter"] = { 12, 14, -25, 612 },
			["Clivv|spineshatter"] = { 9, 15, -28, 531 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 551 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 438 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 438 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 532 },
			["Firles|spineshatter"] = { 11, 4, 17, 705 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 784 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 705 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 612 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 672 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 573 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 632 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 574 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 525 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 919 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 755 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 885 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 756 },
			["Klissang|spineshatter"] = { 3, 1, 17, 705 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 643 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 789 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 604 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 830 },
			["Icehell|spineshatter"] = { 2, 0, 7, 831 },
			["Udrii|spineshatter"] = { 1, 1, -12, 705 },
			["Doko|spineshatter"] = { 1, 0, 8, 812 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 885 },
			["Walida|spineshatter"] = { 1, 0, 8, 783 },
		},
	},
}

