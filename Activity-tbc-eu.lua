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
	built = 1796817560,
	builtText = "2026-12-09 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 1, 4, 5, 718 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 718 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 36, 39, -111, 754 },
			["Lazymann|spineshatter"] = { 36, 37, 91, 754 },
			["Bananagram|spineshatter"] = { 25, 19, 6, 765 },
			["Iogaila|spineshatter"] = { 17, 13, 35, 1000 },
			["Hanmeimei|spineshatter"] = { 16, 11, 24, 961 },
			["Trongodx|spineshatter"] = { 16, 11, 45, 959 },
			["Psychapote|spineshatter"] = { 19, 7, -86, 765 },
			["Qusy|spineshatter"] = { 19, 7, 87, 798 },
			["Ellilol|thunderstrike"] = { 14, 6, 119, 945 },
			["Nimmsi|thunderstrike"] = { 10, 10, -120, 877 },
			["Phukkhislife|thunderstrike"] = { 10, 10, -81, 877 },
			["Shadøwsfall|thunderstrike"] = { 14, 6, 119, 971 },
			["Hurtie|spineshatter"] = { 10, 9, 22, 799 },
			["Zanven|spineshatter"] = { 10, 9, 22, 799 },
			["Orcabrina|spineshatter"] = { 7, 10, -11, 775 },
			["Sustanøn|spineshatter"] = { 7, 10, -11, 777 },
			["Jaguár|spineshatter"] = { 9, 7, 23, 765 },
			["Nutcracky|spineshatter"] = { 7, 7, 32, 809 },
			["Zazazazaa|spineshatter"] = { 6, 5, -39, 868 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 1125 },
			["Doko|spineshatter"] = { 6, 4, 3, 979 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 1125 },
			["Rotarepmi|thunderstrike"] = { 8, 2, 55, 937 },
			["Vetó|thunderstrike"] = { 8, 2, 62, 937 },
			["Walida|spineshatter"] = { 6, 4, 3, 978 },
			["Weatherboy|spineshatter"] = { 4, 6, -35, 804 },
			["Brubru|spineshatter"] = { 1, 7, -58, 803 },
			["Djznx|thunderstrike"] = { 2, 6, -44, 945 },
			["Maraani|thunderstrike"] = { 2, 6, -51, 945 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 1024 },
			["Mfkaxx|spineshatter"] = { 4, 3, 10, 798 },
			["Scratm|spineshatter"] = { 3, 4, -60, 1017 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 1125 },
			["Tìes|spineshatter"] = { 5, 2, -7, 1235 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 1243 },
			["Vemma|spineshatter"] = { 6, 1, 52, 1272 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 1102 },
			["Clivv|spineshatter"] = { 1, 4, 5, 718 },
			["Daisyqt|spineshatter"] = { 1, 4, 5, 718 },
			["Jokersmoker|thunderstrike"] = { 3, 2, -11, 945 },
			["Lexingtón|spineshatter"] = { 5, 0, 14, 727 },
			["Tiffins|spineshatter"] = { 5, 0, 14, 729 },
			["Ghossupipper|spineshatter"] = { 2, 2, -22, 945 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 989 },
			["Nøstun|spineshatter"] = { 1, 2, -17, 765 },
			["Saptain|spineshatter"] = { 0, 3, -29, 1155 },
			["Snupydawg|spineshatter"] = { 1, 2, -5, 924 },
			["Aethèl|spineshatter"] = { 1, 1, -7, 773 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 1013 },
			["Skullords|spineshatter"] = { 1, 1, -7, 798 },
			["Praysx|spineshatter"] = { 1, 0, 0, 1080 },
			["Sonickan|thunderstrike"] = { 0, 1, -17, 945 },
		},
		[3] = {
			["Vemma|spineshatter"] = { 10, 1, 35, 945 },
			["Crabzxtrapzx|spineshatter"] = { 10, 0, 0, 850 },
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 1087 },
			["Jaydeenx|spineshatter"] = { 10, 0, 10, 848 },
			["Jinzpri|spineshatter"] = { 10, 0, 65, 849 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 1024 },
			["Praysx|spineshatter"] = { 10, 0, 49, 1080 },
			["Qpidqx|spineshatter"] = { 10, 0, 82, 850 },
			["Scratm|spineshatter"] = { 10, 0, 21, 1017 },
			["Tbchypè|spineshatter"] = { 10, 0, 10, 765 },
			["Ghossupipper|spineshatter"] = { 0, 1, -22, 913 },
			["Weatherboy|spineshatter"] = { 0, 1, -17, 804 },
		},
	},
}

