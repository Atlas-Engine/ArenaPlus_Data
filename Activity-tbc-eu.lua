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
	built = 1796810362,
	builtText = "2026-12-09 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 16, 24, -138, 634 },
			["Lazymann|spineshatter"] = { 16, 24, -103, 634 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 645 },
			["Qusy|spineshatter"] = { 19, 7, 87, 678 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 679 },
			["Zanven|spineshatter"] = { 10, 9, 22, 679 },
			["Orcabrina|spineshatter"] = { 7, 9, -1, 655 },
			["Nutcracky|spineshatter"] = { 7, 5, 46, 689 },
			["Sustanøn|spineshatter"] = { 3, 6, -29, 657 },
			["Weatherboy|spineshatter"] = { 4, 5, -25, 684 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 678 },
			["Bananagram|spineshatter"] = { 5, 1, 50, 645 },
			["Jaguár|spineshatter"] = { 5, 1, 48, 645 },
			["Clivv|spineshatter"] = { 1, 4, 5, 598 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 598 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 607 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 609 },
			["Brubru|spineshatter"] = { 1, 3, -28, 684 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 645 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 653 },
			["Skullords|spineshatter"] = { 1, 1, -7, 678 },
		},
		[3] = {
			["Tbchypè|spineshatter"] = { 10, 0, 10, 645 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 684 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 36, 39, -111, 634 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 634 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 645 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 880 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 842 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 839 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 645 },
			["Qusy|spineshatter"] = { 19, 7, 87, 678 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 825 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 757 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 757 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 851 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 679 },
			["Zanven|spineshatter"] = { 10, 9, 22, 679 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 655 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 657 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 645 },
			["Nutcracky|spineshatter"] = { 7, 7, 32, 689 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 748 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 1005 },
			["Doko|spineshatter"] = { 6, 4, 3, 859 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 1005 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 817 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 817 },
			["Walida|spineshatter"] = { 6, 4, 3, 858 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 684 },
			["Brubru|spineshatter"] = { 1, 7, -58, 684 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 825 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 825 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 904 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 678 },
			["Scratm|spineshatter"] = { 3, 4, -60, 897 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 1005 },
			["Tìes|spineshatter"] = { 5, 2, -7, 1115 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 1123 },
			["Vemma|spineshatter"] = { 6, 1, 52, 1152 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 982 },
			["Clivv|spineshatter"] = { 1, 4, 5, 598 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 598 },
			["Jokersmoker|thunderstrike"] = { 3, 2, -11, 825 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 607 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 609 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 825 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 869 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 645 },
			["Saptain|spineshatter"] = { 0, 3, -29, 1035 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 804 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 653 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 893 },
			["Skullords|spineshatter"] = { 1, 1, -7, 678 },
			["Praysx|spineshatter"] = { 1, 0, 0, 960 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 825 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 825 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 730 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 967 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 729 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 729 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 904 },
			["Praysx|spineshatter"] = { 10, 0, 49, 960 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 730 },
			["Scratm|spineshatter"] = { 10, 0, 21, 897 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 645 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 793 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 684 },
		},
	},
}

