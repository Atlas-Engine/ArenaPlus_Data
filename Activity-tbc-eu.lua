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
	built = 1797602358,
	builtText = "2026-12-18 08:59 AM",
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
			["Clivv|spineshatter"] = { 19, 16, 47, 859 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 855 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 794 },
			["Palabola|spineshatter"] = { 20, 7, 177, 885 },
			["Zanven|spineshatter"] = { 16, 11, 38, 794 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 896 },
			["Mblol|spineshatter"] = { 12, 12, -23, 819 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 947 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 947 },
			["Carrado|spineshatter"] = { 10, 10, -64, 996 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 994 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 1226 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 885 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 950 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 949 },
			["Skullords|spineshatter"] = { 7, 6, -63, 1245 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 905 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 956 },
			["Swob|spineshatter"] = { 5, 6, -19, 905 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 958 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 1104 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 958 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 942 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 1026 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 765 },
			["Riotx|spineshatter"] = { 5, 3, -8, 808 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 804 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 751 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 1019 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 1153 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 1065 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 1065 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 984 },
			["Oldp|spineshatter"] = { 2, 2, -1, 885 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 885 },
			["Instantv|spineshatter"] = { 2, 0, 6, 885 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1425 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 1230 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1425 },
		},
	},
}

