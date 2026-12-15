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
	built = 1797339561,
	builtText = "2026-12-15 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 22, -116, 748 },
			["Meramoon|spineshatter"] = { 18, 13, -9, 876 },
			["Tomatohead|spineshatter"] = { 18, 13, -37, 876 },
			["Quernx|spineshatter"] = { 21, 8, 19, 886 },
			["Stupidänimal|spineshatter"] = { 21, 8, 53, 885 },
			["Vemma|spineshatter"] = { 11, 16, -9, 749 },
			["Forksache|spineshatter"] = { 12, 14, -25, 912 },
			["Clivv|spineshatter"] = { 9, 15, -28, 831 },
			["Daisyqt|spineshatter"] = { 9, 15, -28, 851 },
			["Orcabrina|spineshatter"] = { 12, 9, 6, 738 },
			["Sustanøn|spineshatter"] = { 12, 9, 6, 738 },
			["Izabelyrg|spineshatter"] = { 11, 5, 11, 832 },
			["Firles|spineshatter"] = { 11, 4, 17, 1005 },
			["Lôlgroundit|spineshatter"] = { 11, 4, 90, 1084 },
			["Iogaila|spineshatter"] = { 6, 4, 35, 1005 },
			["Psychapeute|spineshatter"] = { 4, 6, -124, 912 },
			["Skillexe|thunderstrike"] = { 7, 3, 41, 972 },
			["Carrÿ|spineshatter"] = { 5, 4, 13, 873 },
			["Agaj|thunderstrike"] = { 2, 4, -20, 932 },
			["Nutcracky|spineshatter"] = { 4, 2, 40, 874 },
			["Zapahsexa|thunderstrike"] = { 2, 4, -20, 825 },
			["Bernadotte|thunderstrike"] = { 4, 1, 29, 1219 },
			["Henchlex|spineshatter"] = { 2, 3, -23, 1055 },
			["Monstertilin|thunderstrike"] = { 4, 1, 29, 1185 },
			["Blazedx|spineshatter"] = { 3, 1, 17, 1056 },
			["Klissang|spineshatter"] = { 3, 1, 17, 1005 },
			["Perfecxion|spineshatter"] = { 2, 2, 9, 943 },
			["Furrywurry|spineshatter"] = { 1, 2, -7, 1089 },
			["Kugellblitz|spineshatter"] = { 1, 2, -16, 904 },
			["Elizondax|spineshatter"] = { 2, 0, 7, 1130 },
			["Icehell|spineshatter"] = { 2, 0, 7, 1131 },
			["Udrii|spineshatter"] = { 1, 1, -12, 1005 },
			["Doko|spineshatter"] = { 1, 0, 8, 1112 },
			["Huszascsuka|spineshatter"] = { 0, 1, -6, 1185 },
			["Walida|spineshatter"] = { 1, 0, 8, 1083 },
		},
	},
}

