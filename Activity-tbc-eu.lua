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
	built = 1796738366,
	builtText = "2026-12-08 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 3, -22, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 3, -22, 77 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 3, -22, 77 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 819 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 968 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 829 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 973 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 912 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 842 },
			["Clivv|spineshatter"] = { 12, 9, 36, 818 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 812 },
			["Quernx|spineshatter"] = { 18, 3, -3, 818 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 976 },
			["Visender|spineshatter"] = { 16, 4, 112, 978 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 914 },
			["Tìes|spineshatter"] = { 10, 3, 61, 995 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1065 },
			["Primár|spineshatter"] = { 10, 2, 85, 1065 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 961 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1065 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1071 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 1021 },
			["Koeter|spineshatter"] = { 6, 4, -25, 885 },
			["Luxani|spineshatter"] = { 8, 2, -14, 1291 },
			["Tamár|spineshatter"] = { 6, 4, -26, 885 },
			["Weavex|spineshatter"] = { 8, 2, -12, 1270 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 940 },
			["Premier|spineshatter"] = { 4, 5, -14, 940 },
			["Brubru|spineshatter"] = { 4, 4, 14, 77 },
			["Forksache|spineshatter"] = { 5, 3, 16, 991 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 1196 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 1198 },
			["Nennx|spineshatter"] = { 5, 3, 23, 1013 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 919 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 923 },
			["Skullords|spineshatter"] = { 0, 7, -64, 885 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 906 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 949 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 1272 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 1123 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 1245 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 922 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 1147 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 812 },
			["Mblol|spineshatter"] = { 4, 0, 21, 809 },
			["Brubru|spineshatter"] = { 0, 1, -11, 794 },
		},
	},
}

