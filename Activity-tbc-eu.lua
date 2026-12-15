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
	built = 1797328759,
	builtText = "2026-12-15 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Meramoon|spineshatter"] = { 18, 10, 36, 696 },
			["Tomatohead|spineshatter"] = { 18, 10, 12, 696 },
			["Clivv|spineshatter"] = { 9, 15, -28, 651 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 671 },
			["Quernx|spineshatter"] = { 15, 6, 26, 706 },
			["Stupidänimal|spineshatter"] = { 15, 6, 43, 705 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 652 },
			["Vemma|spineshatter"] = { 7, 9, -18, 569 },
			["Mblol|spineshatter"] = { 6, 7, -29, 568 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 558 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 558 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 693 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 694 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 568 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 696 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 696 },
			["Quernx|spineshatter"] = { 21, 8, 19, 706 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 705 },
			["Vemma|spineshatter"] = { 11, 16, -9, 569 },
			["Forksache|spineshatter"] = { 12, 14, -25, 732 },
			["Clivv|spineshatter"] = { 9, 15, -28, 651 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 671 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 558 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 558 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 652 },
			["Firles|spineshatter"] = { 11, 4, 17, 825 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 904 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 825 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 732 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 792 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 693 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 752 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 694 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 645 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 1039 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 875 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 1005 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 876 },
			["Klissang|spineshatter"] = { 3, 1, 17, 825 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 763 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 909 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 724 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 950 },
			["Icehell|spineshatter"] = { 2, 0, 7, 951 },
			["Udrii|spineshatter"] = { 1, 1, -12, 825 },
			["Doko|spineshatter"] = { 1, 0, 8, 932 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 1005 },
			["Walida|spineshatter"] = { 1, 0, 8, 903 },
		},
	},
}

