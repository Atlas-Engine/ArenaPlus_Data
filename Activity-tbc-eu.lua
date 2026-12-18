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
	built = 1797587961,
	builtText = "2026-12-18 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 19, 16, 47, 615 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 554 },
			["Zanven|spineshatter"] = { 16, 11, 38, 554 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 656 },
			["Palabola|spineshatter"] = { 20, 6, 183, 645 },
			["Clivv|spineshatter"] = { 11, 13, -19, 619 },
			["Orcabrina|spineshatter"] = { 7, 13, -103, 707 },
			["Sustanøn|spineshatter"] = { 7, 13, -103, 707 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 645 },
			["Mblol|spineshatter"] = { 3, 11, -94, 579 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 710 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 709 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 716 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 718 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 718 },
			["Elmiclo|spineshatter"] = { 3, 6, -31, 665 },
			["Swob|spineshatter"] = { 3, 6, -31, 665 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 525 },
			["Riotx|spineshatter"] = { 5, 3, -8, 568 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 564 },
			["Kiirbylølz|thunderstrike"] = { 3, 4, 24, 702 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 511 },
			["Oldp|spineshatter"] = { 2, 2, -1, 645 },
			["Instantv|spineshatter"] = { 2, 0, 6, 645 },
			["Sonickan|thunderstrike"] = { 0, 1, -9, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 619 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 615 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 554 },
			["Palabola|spineshatter"] = { 20, 7, 177, 645 },
			["Zanven|spineshatter"] = { 16, 11, 38, 554 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 656 },
			["Mblol|spineshatter"] = { 12, 12, -23, 579 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 707 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 707 },
			["Carrado|spineshatter"] = { 10, 10, -64, 756 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 754 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 986 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 645 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 710 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 709 },
			["Skullords|spineshatter"] = { 7, 6, -63, 1005 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 665 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 716 },
			["Swob|spineshatter"] = { 5, 6, -19, 665 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 718 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 864 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 718 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 702 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 786 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 525 },
			["Riotx|spineshatter"] = { 5, 3, -8, 568 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 564 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 511 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 779 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 913 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 825 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 825 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 744 },
			["Oldp|spineshatter"] = { 2, 2, -1, 645 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 645 },
			["Instantv|spineshatter"] = { 2, 0, 6, 645 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1185 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 990 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1260 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1252 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1185 },
		},
	},
}

