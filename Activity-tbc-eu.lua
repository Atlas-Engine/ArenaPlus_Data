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
	built = 1797933562,
	builtText = "2026-12-22 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Monstr|thunderstrike"] = { 11, 2, 43, 651 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 717 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 716 },
			["Flindy|spineshatter"] = { 1, 5, -85, 645 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 709 },
			["Primár|spineshatter"] = { 3, 1, 10, 709 },
			["Qusy|spineshatter"] = { 1, 1, -12, 645 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 15, 12, 6, 827 },
			["Skullords|spineshatter"] = { 15, 12, 78, 770 },
			["Ellilol|thunderstrike"] = { 10, 15, -62, 722 },
			["Shadøwsfall|thunderstrike"] = { 10, 15, -62, 726 },
			["Mblol|spineshatter"] = { 11, 10, -32, 825 },
			["Xiaohong|spineshatter"] = { 10, 9, -17, 897 },
			["Koeter|spineshatter"] = { 14, 4, 40, 736 },
			["Tamár|spineshatter"] = { 14, 4, 43, 734 },
			["Thadoraa|spineshatter"] = { 8, 9, -6, 841 },
			["Kiirbylølz|thunderstrike"] = { 7, 7, 5, 791 },
			["Skillexe|thunderstrike"] = { 7, 7, -12, 782 },
			["Monstr|thunderstrike"] = { 11, 2, 43, 651 },
			["Bananagram|spineshatter"] = { 7, 4, 34, 717 },
			["Forksache|spineshatter"] = { 6, 5, 22, 741 },
			["Greåzy|spineshatter"] = { 7, 4, 49, 945 },
			["Jaguár|spineshatter"] = { 7, 4, 31, 716 },
			["Nennx|spineshatter"] = { 6, 5, 20, 740 },
			["Nosoxx|thunderstrike"] = { 4, 7, -45, 734 },
			["Sonickan|thunderstrike"] = { 6, 5, -2, 852 },
			["Zizzap|spineshatter"] = { 7, 4, 23, 944 },
			["Öt|spineshatter"] = { 5, 5, -22, 948 },
			["Quernx|spineshatter"] = { 6, 4, -16, 725 },
			["Stupidänimal|spineshatter"] = { 6, 4, -14, 724 },
			["Notagainqt|spineshatter"] = { 5, 4, -22, 952 },
			["Kugellblitz|spineshatter"] = { 4, 4, -11, 806 },
			["Qusy|spineshatter"] = { 4, 4, -33, 645 },
			["Tchiin|thunderstrike"] = { 2, 6, -72, 802 },
			["Flindy|spineshatter"] = { 1, 5, -85, 645 },
			["Malté|spineshatter"] = { 4, 1, -5, 825 },
			["Qpidq|spineshatter"] = { 4, 1, 60, 961 },
			["Imgæy|spineshatter"] = { 3, 1, 8, 709 },
			["Neepz|spineshatter"] = { 4, 0, 18, 1107 },
			["Primár|spineshatter"] = { 3, 1, 10, 709 },
			["Tbchypè|spineshatter"] = { 4, 0, 15, 1107 },
			["Guzimir|spineshatter"] = { 3, 0, 19, 876 },
			["Proxvostix|spineshatter"] = { 3, 0, 14, 876 },
			["Syztem|spineshatter"] = { 3, 0, 12, 926 },
			["Instantv|spineshatter"] = { 1, 0, 6, 724 },
			["Spartanv|spineshatter"] = { 1, 0, 5, 645 },
		},
	},
}

