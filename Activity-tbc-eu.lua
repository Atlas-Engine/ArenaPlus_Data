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
	built = 1796734760,
	builtText = "2026-12-08 07:59 AM",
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
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 759 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 908 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 769 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 912 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 852 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 782 },
			["Clivv|spineshatter"] = { 12, 9, 36, 758 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 752 },
			["Quernx|spineshatter"] = { 18, 3, -3, 758 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 916 },
			["Visender|spineshatter"] = { 16, 4, 112, 918 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 854 },
			["Tìes|spineshatter"] = { 10, 3, 61, 935 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1005 },
			["Primár|spineshatter"] = { 10, 2, 85, 1005 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 901 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1005 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1011 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 961 },
			["Koeter|spineshatter"] = { 6, 4, -25, 825 },
			["Luxani|spineshatter"] = { 8, 2, -14, 1231 },
			["Tamár|spineshatter"] = { 6, 4, -26, 825 },
			["Weavex|spineshatter"] = { 8, 2, -12, 1210 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 879 },
			["Premier|spineshatter"] = { 4, 5, -14, 880 },
			["Forksache|spineshatter"] = { 5, 3, 16, 930 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 1136 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 1138 },
			["Nennx|spineshatter"] = { 5, 3, 23, 952 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 859 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 863 },
			["Skullords|spineshatter"] = { 0, 7, -64, 825 },
			["Brubru|spineshatter"] = { 4, 1, 36, 828 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 846 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 889 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 1212 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 1063 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 1185 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 862 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 1087 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 752 },
			["Mblol|spineshatter"] = { 4, 0, 21, 749 },
			["Brubru|spineshatter"] = { 0, 1, -11, 734 },
		},
	},
}

