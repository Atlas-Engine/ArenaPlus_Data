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
	built = 1797598768,
	builtText = "2026-12-18 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 705 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 691 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 800 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 795 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 734 },
			["Palabola|spineshatter"] = { 20, 7, 177, 825 },
			["Zanven|spineshatter"] = { 16, 11, 38, 734 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 837 },
			["Mblol|spineshatter"] = { 12, 12, -23, 759 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 887 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 887 },
			["Carrado|spineshatter"] = { 10, 10, -64, 936 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 934 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 1166 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 825 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 890 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 889 },
			["Skullords|spineshatter"] = { 7, 6, -63, 1185 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 845 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 896 },
			["Swob|spineshatter"] = { 5, 6, -19, 845 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 898 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 1045 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 898 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 882 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 966 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 705 },
			["Riotx|spineshatter"] = { 5, 3, -8, 748 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 744 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 691 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 959 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 1093 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 1005 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 1005 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 924 },
			["Oldp|spineshatter"] = { 2, 2, -1, 825 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 825 },
			["Instantv|spineshatter"] = { 2, 0, 6, 825 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1365 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 1170 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1440 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1432 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1365 },
		},
	},
}

