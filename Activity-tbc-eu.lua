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
	built = 1797940756,
	builtText = "2026-12-22 06:59 AM",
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
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 947 },
			["Skullords|spineshatter"] = { 15, 12, 78, 890 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 842 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 845 },
			["Mblol|spineshatter"] = { 11, 10, -32, 945 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 1017 },
			["Koeter|spineshatter"] = { 14, 4, 40, 856 },
			["Tamár|spineshatter"] = { 14, 4, 43, 854 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 960 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 911 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 902 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 771 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 837 },
			["Forksache|spineshatter"] = { 6, 5, 22, 861 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 1065 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 836 },
			["Nennx|spineshatter"] = { 6, 5, 20, 860 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 853 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 972 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 1064 },
			["Öt|spineshatter"] = { 5, 5, -22, 1068 },
			["Quernx|spineshatter"] = { 6, 4, -16, 845 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 844 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 1072 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 926 },
			["Qusy|spineshatter"] = { 4, 4, -33, 765 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 922 },
			["Flindy|spineshatter"] = { 1, 5, -85, 765 },
			["Malté|spineshatter"] = { 4, 1, -5, 945 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 1080 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 829 },
			["Neepz|spineshatter"] = { 4, 0, 18, 1227 },
			["Primár|spineshatter"] = { 3, 1, 10, 829 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 1227 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 996 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 996 },
			["Syztem|spineshatter"] = { 3, 0, 12, 1046 },
			["Instantv|spineshatter"] = { 1, 0, 6, 844 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 765 },
		},
	},
}

