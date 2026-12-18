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
	built = 1797605961,
	builtText = "2026-12-18 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 2, 1, -7, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 919 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 915 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 854 },
			["Palabola|spineshatter"] = { 20, 7, 177, 945 },
			["Zanven|spineshatter"] = { 16, 11, 38, 854 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 956 },
			["Mblol|spineshatter"] = { 12, 12, -23, 879 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 1007 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 1007 },
			["Carrado|spineshatter"] = { 10, 10, -64, 1056 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 1054 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 1286 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 945 },
			["Skullords|spineshatter"] = { 9, 7, -70, 45 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 1010 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 1009 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 965 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 1016 },
			["Swob|spineshatter"] = { 5, 6, -19, 965 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 1018 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 1164 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 1018 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 1002 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 1086 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 825 },
			["Riotx|spineshatter"] = { 5, 3, -8, 868 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 864 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 811 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 1079 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 1213 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 1125 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 1125 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 1044 },
			["Oldp|spineshatter"] = { 2, 2, -1, 945 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 945 },
			["Instantv|spineshatter"] = { 2, 0, 6, 945 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 1290 },
		},
	},
}

