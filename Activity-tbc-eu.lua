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
	built = 1798376358,
	builtText = "2026-12-27 07:59 AM",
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
			["Corness|thunderstrike"] = { 27, 24, 54, 767 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 770 },
			["Clivv|spineshatter"] = { 24, 11, 77, 824 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 845 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 1056 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 1055 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 996 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 996 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 1015 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 1015 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 993 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 993 },
			["Elumge|spineshatter"] = { 6, 4, -8, 812 },
			["Intent|spineshatter"] = { 6, 4, 1, 812 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 998 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 984 },
			["Ggs|spineshatter"] = { 5, 4, -11, 1004 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 1050 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 824 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 984 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 1051 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 824 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 934 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 1083 },
			["Icehell|spineshatter"] = { 3, 0, 3, 1083 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 1004 },
			["Brubru|spineshatter"] = { 1, 1, 0, 1004 },
			["Doko|spineshatter"] = { 2, 0, 21, 1030 },
			["Lolish|spineshatter"] = { 1, 1, 10, 1004 },
			["Walida|spineshatter"] = { 2, 0, 21, 1030 },
			["Mblol|spineshatter"] = { 1, 0, 6, 1004 },
		},
	},
}

