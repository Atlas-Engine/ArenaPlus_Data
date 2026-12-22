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
	built = 1797937158,
	builtText = "2026-12-22 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Monstr|thunderstrike"] = { 11, 2, 43, 711 },
			["Flindy|spineshatter"] = { 1, 5, -85, 705 },
			["Qusy|spineshatter"] = { 1, 1, -12, 705 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 887 },
			["Skullords|spineshatter"] = { 15, 12, 78, 830 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 782 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 785 },
			["Mblol|spineshatter"] = { 11, 10, -32, 885 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 957 },
			["Koeter|spineshatter"] = { 14, 4, 40, 796 },
			["Tamár|spineshatter"] = { 14, 4, 43, 794 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 900 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 851 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 842 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 711 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 777 },
			["Forksache|spineshatter"] = { 6, 5, 22, 801 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 1005 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 776 },
			["Nennx|spineshatter"] = { 6, 5, 20, 800 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 793 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 912 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 1004 },
			["Öt|spineshatter"] = { 5, 5, -22, 1008 },
			["Quernx|spineshatter"] = { 6, 4, -16, 785 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 784 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 1012 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 866 },
			["Qusy|spineshatter"] = { 4, 4, -33, 705 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 862 },
			["Flindy|spineshatter"] = { 1, 5, -85, 705 },
			["Malté|spineshatter"] = { 4, 1, -5, 885 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 1021 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 769 },
			["Neepz|spineshatter"] = { 4, 0, 18, 1167 },
			["Primár|spineshatter"] = { 3, 1, 10, 769 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 1167 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 936 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 936 },
			["Syztem|spineshatter"] = { 3, 0, 12, 986 },
			["Instantv|spineshatter"] = { 1, 0, 6, 784 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 705 },
		},
	},
}

