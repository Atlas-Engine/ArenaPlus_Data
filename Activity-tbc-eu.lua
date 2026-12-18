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
	built = 1797595162,
	builtText = "2026-12-18 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hurtie|spineshatter"] = { 8, 6, 8, 674 },
			["Zanven|spineshatter"] = { 8, 6, 8, 674 },
			["Mblol|spineshatter"] = { 2, 8, -60, 699 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 645 },
			["Riotx|spineshatter"] = { 5, 3, -8, 688 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 684 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 631 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 16, 47, 739 },
			["Daisyqt|spineshatter"] = { 19, 16, 47, 735 },
			["Hurtie|spineshatter"] = { 16, 11, 38, 674 },
			["Palabola|spineshatter"] = { 20, 7, 177, 765 },
			["Zanven|spineshatter"] = { 16, 11, 38, 674 },
			["Darkmid|spineshatter"] = { 20, 6, 86, 776 },
			["Mblol|spineshatter"] = { 12, 12, -23, 699 },
			["Orcabrina|spineshatter"] = { 7, 14, -114, 827 },
			["Sustanøn|spineshatter"] = { 7, 14, -114, 827 },
			["Carrado|spineshatter"] = { 10, 10, -64, 876 },
			["Xexxi|spineshatter"] = { 10, 10, 29, 874 },
			["Eterminator|thunderstrike"] = { 14, 4, 68, 1106 },
			["Izabelyrg|spineshatter"] = { 10, 7, 11, 765 },
			["Bananagram|spineshatter"] = { 6, 7, -15, 830 },
			["Jaguár|spineshatter"] = { 6, 7, -18, 829 },
			["Skullords|spineshatter"] = { 7, 6, -63, 1125 },
			["Elmiclo|spineshatter"] = { 5, 6, -19, 785 },
			["Iogaila|spineshatter"] = { 8, 3, 27, 836 },
			["Swob|spineshatter"] = { 5, 6, -19, 785 },
			["Alisanne|spineshatter"] = { 9, 1, 66, 838 },
			["Pinkwidow|spineshatter"] = { 9, 1, 38, 984 },
			["Sheezlong|spineshatter"] = { 9, 1, 66, 838 },
			["Kiirbylølz|thunderstrike"] = { 5, 4, 57, 822 },
			["Skillexe|thunderstrike"] = { 5, 4, 24, 906 },
			["Iggysmalls|spineshatter"] = { 5, 3, -8, 645 },
			["Riotx|spineshatter"] = { 5, 3, -8, 688 },
			["Daddybeast|spineshatter"] = { 5, 2, 17, 684 },
			["Moscuerta|spineshatter"] = { 5, 2, 0, 631 },
			["Zizzap|spineshatter"] = { 3, 4, -25, 899 },
			["Nimmsi|thunderstrike"] = { 5, 0, 26, 1033 },
			["Phukkhislife|thunderstrike"] = { 5, 0, 28, 945 },
			["Greåzy|spineshatter"] = { 1, 3, -25, 945 },
			["Kugellblitz|spineshatter"] = { 2, 2, -11, 864 },
			["Oldp|spineshatter"] = { 2, 2, -1, 765 },
			["Sonickan|thunderstrike"] = { 0, 3, -25, 765 },
			["Instantv|spineshatter"] = { 2, 0, 6, 765 },
			["Cyklarn|spineshatter"] = { 0, 1, -6, 1305 },
			["Lafaro|thunderstrike"] = { 0, 1, -14, 1110 },
			["Queueterror|spineshatter"] = { 1, 0, 5, 1380 },
			["Quzy|spineshatter"] = { 1, 0, 5, 1372 },
			["Shifting|spineshatter"] = { 0, 1, -4, 1305 },
		},
	},
}

