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
	built = 1797332361,
	builtText = "2026-12-15 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 9, 15, -28, 711 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 712 },
			["Vemma|spineshatter"] = { 7, 9, -18, 629 },
			["Mblol|spineshatter"] = { 6, 7, -29, 628 },
			["Orcabrina|spineshatter"] = { 7, 3, 12, 618 },
			["Sustanøn|spineshatter"] = { 7, 3, 12, 618 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 628 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 756 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 756 },
			["Quernx|spineshatter"] = { 21, 8, 19, 766 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 765 },
			["Vemma|spineshatter"] = { 11, 16, -9, 629 },
			["Forksache|spineshatter"] = { 12, 14, -25, 792 },
			["Clivv|spineshatter"] = { 9, 15, -28, 711 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 731 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 618 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 618 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 712 },
			["Firles|spineshatter"] = { 11, 4, 17, 885 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 964 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 885 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 792 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 852 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 753 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 812 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 754 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 705 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 1099 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 935 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 1065 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 936 },
			["Klissang|spineshatter"] = { 3, 1, 17, 885 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 823 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 969 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 784 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 1010 },
			["Icehell|spineshatter"] = { 2, 0, 7, 1011 },
			["Udrii|spineshatter"] = { 1, 1, -12, 885 },
			["Doko|spineshatter"] = { 1, 0, 8, 992 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 1065 },
			["Walida|spineshatter"] = { 1, 0, 8, 963 },
		},
	},
}

