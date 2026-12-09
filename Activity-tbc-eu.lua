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
	built = 1796821159,
	builtText = "2026-12-09 07:59 AM",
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
			["Carrÿ|spineshatter"] = { 36, 39, -111, 814 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 814 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 825 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 1060 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 1021 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1019 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 825 },
			["Qusy|spineshatter"] = { 19, 7, 87, 858 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 1005 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 937 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 937 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 1031 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 859 },
			["Zanven|spineshatter"] = { 10, 9, 22, 859 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 835 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 837 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 825 },
			["Nutcracky|spineshatter"] = { 7, 7, 32, 869 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 928 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 1185 },
			["Doko|spineshatter"] = { 6, 4, 3, 1039 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 1185 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 997 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 997 },
			["Walida|spineshatter"] = { 6, 4, 3, 1038 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 864 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1005 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1005 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 1084 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 858 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1077 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 1185 },
			["Tìes|spineshatter"] = { 5, 2, -7, 1295 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 1303 },
			["Vemma|spineshatter"] = { 6, 1, 52, 1332 },
			["Brubru|spineshatter"] = { 1, 4, -36, 863 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 1162 },
			["Clivv|spineshatter"] = { 1, 4, 5, 778 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 778 },
			["Jokersmoker|thunderstrike"] = { 3, 2, -11, 1005 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 787 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 789 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1005 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 1049 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 825 },
			["Saptain|spineshatter"] = { 0, 3, -29, 1215 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 984 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 833 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1073 },
			["Skullords|spineshatter"] = { 1, 1, -7, 858 },
			["Praysx|spineshatter"] = { 1, 0, 0, 1140 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1005 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1005 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 910 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 1147 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 908 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 909 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 1084 },
			["Praysx|spineshatter"] = { 10, 0, 49, 1140 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 910 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1077 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 825 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 973 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 864 },
		},
	},
}

