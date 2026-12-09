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
	built = 1796828358,
	builtText = "2026-12-09 09:59 AM",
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
			["Carrÿ|spineshatter"] = { 36, 39, -111, 934 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 934 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 945 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 1180 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 1141 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 1139 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 945 },
			["Qusy|spineshatter"] = { 19, 7, 87, 978 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 1125 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 1057 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 1057 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 1151 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 979 },
			["Zanven|spineshatter"] = { 10, 9, 22, 979 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 955 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 957 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 945 },
			["Nutcracky|spineshatter"] = { 7, 6, 38, 989 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 1048 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 1305 },
			["Doko|spineshatter"] = { 6, 4, 3, 1159 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 1305 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 1117 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 1117 },
			["Walida|spineshatter"] = { 6, 4, 3, 1158 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 984 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 1125 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 1125 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 1204 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 978 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1197 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 1305 },
			["Tìes|spineshatter"] = { 5, 2, -7, 1415 },
			["Brubru|spineshatter"] = { 1, 4, -36, 983 },
			["Clivv|spineshatter"] = { 1, 4, 5, 898 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 898 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 907 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 909 },
			["Träkniv|spineshatter"] = { 4, 1, 29, 1423 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 1125 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 1169 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 945 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 1104 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 953 },
			["Chevchenko|thunderstrike"] = { 0, 2, -36, 1282 },
			["Jokersmoker|thunderstrike"] = { 0, 2, -36, 1125 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1193 },
			["Skullords|spineshatter"] = { 1, 1, -7, 978 },
			["Praysx|spineshatter"] = { 1, 0, 0, 1260 },
			["Saptain|spineshatter"] = { 0, 1, -10, 1335 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 1125 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 1125 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 1030 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 1267 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 1028 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 1029 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 1204 },
			["Praysx|spineshatter"] = { 10, 0, 49, 1260 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 1030 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1197 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 945 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 1093 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 984 },
		},
	},
}

