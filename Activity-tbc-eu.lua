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
	built = 1798455562,
	builtText = "2026-12-28 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 16, 20, 34, 610 },
			["Jäädotx|spineshatter"] = { 16, 20, 125, 573 },
			["Quernx|spineshatter"] = { 17, 12, 3, 715 },
			["Stupidänimal|spineshatter"] = { 17, 12, 8, 714 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 592 },
			["Mblol|spineshatter"] = { 11, 13, 0, 592 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 524 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 524 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 704 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 704 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 704 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fbiopenop|spineshatter"] = { 32, 27, 207, 610 },
			["Mblol|spineshatter"] = { 26, 19, 33, 592 },
			["Quernx|spineshatter"] = { 27, 18, 10, 715 },
			["Stupidänimal|spineshatter"] = { 27, 18, 17, 714 },
			["Jäädotx|spineshatter"] = { 17, 24, 90, 573 },
			["Guzimir|spineshatter"] = { 11, 13, 45, 592 },
			["Corness|thunderstrike"] = { 7, 16, -27, 845 },
			["Grimroll|thunderstrike"] = { 7, 16, -25, 863 },
			["Clivv|spineshatter"] = { 6, 14, -86, 914 },
			["Daisyqt|spineshatter"] = { 6, 14, -86, 912 },
			["Elizondax|spineshatter"] = { 18, 2, 29, 866 },
			["Icehell|spineshatter"] = { 18, 2, 29, 866 },
			["Nosoxx|thunderstrike"] = { 13, 7, 69, 958 },
			["Tchiin|thunderstrike"] = { 13, 7, 57, 958 },
			["Kiirbylølz|thunderstrike"] = { 8, 9, 28, 923 },
			["Skillexe|thunderstrike"] = { 8, 9, 19, 923 },
			["Milevabog|spineshatter"] = { 3, 8, -65, 837 },
			["Mykaratist|spineshatter"] = { 8, 2, 136, 524 },
			["Rickypeepee|spineshatter"] = { 8, 2, 52, 524 },
			["Starcastic|spineshatter"] = { 3, 7, -35, 884 },
			["Youngdolphh|spineshatter"] = { 3, 7, -35, 884 },
			["Ctrlaltdad|thunderstrike"] = { 5, 3, 23, 833 },
			["Ggnextdisc|spineshatter"] = { 3, 5, -48, 836 },
			["Daddybeast|spineshatter"] = { 3, 4, -13, 704 },
			["Moscuerta|spineshatter"] = { 3, 4, -23, 704 },
			["Aaliyah|spineshatter"] = { 3, 1, 36, 884 },
			["Myrtilles|spineshatter"] = { 3, 1, 19, 1015 },
			["Bagladybetty|spineshatter"] = { 0, 1, -6, 704 },
			["Izabelyrg|spineshatter"] = { 0, 1, -7, 725 },
		},
	},
}

