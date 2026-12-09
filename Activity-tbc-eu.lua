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
	built = 1796824759,
	builtText = "2026-12-09 08:59 AM",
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
			["Carrÿ|spineshatter"] = { 36, 39, -111, 874 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 874 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 885 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 1120 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 1081 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1079 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 885 },
			["Qusy|spineshatter"] = { 19, 7, 87, 918 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 1065 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 997 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 997 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 1091 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 919 },
			["Zanven|spineshatter"] = { 10, 9, 22, 919 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 895 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 897 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 885 },
			["Nutcracky|spineshatter"] = { 7, 7, 32, 929 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 988 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 1245 },
			["Doko|spineshatter"] = { 6, 4, 3, 1099 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 1245 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 1057 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 1057 },
			["Walida|spineshatter"] = { 6, 4, 3, 1098 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 924 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1065 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1065 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 1144 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 918 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1137 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 1245 },
			["Tìes|spineshatter"] = { 5, 2, -7, 1355 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 1363 },
			["Vemma|spineshatter"] = { 6, 1, 52, 1392 },
			["Brubru|spineshatter"] = { 1, 4, -36, 923 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 1222 },
			["Clivv|spineshatter"] = { 1, 4, 5, 838 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 838 },
			["Jokersmoker|thunderstrike"] = { 3, 2, -11, 1065 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 847 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 849 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1065 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 1109 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 885 },
			["Saptain|spineshatter"] = { 0, 3, -29, 1275 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 1044 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 893 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1133 },
			["Skullords|spineshatter"] = { 1, 1, -7, 918 },
			["Praysx|spineshatter"] = { 1, 0, 0, 1200 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1065 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1065 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 970 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 1207 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 968 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 969 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 1144 },
			["Praysx|spineshatter"] = { 10, 0, 49, 1200 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 970 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1137 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 885 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 1033 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 924 },
		},
	},
}

