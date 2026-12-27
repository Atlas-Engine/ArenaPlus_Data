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
	built = 1798347561,
	builtText = "2026-12-26 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 15, 13, 56, 287 },
			["Grimroll|thunderstrike"] = { 15, 13, 60, 290 },
			["Clivv|spineshatter"] = { 17, 4, 80, 344 },
			["Elumge|spineshatter"] = { 6, 4, -8, 333 },
			["Intent|spineshatter"] = { 6, 4, 1, 333 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 344 },
			["Izabelyrg|spineshatter"] = { 1, 0, 19, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 27, 24, 54, 287 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 290 },
			["Clivv|spineshatter"] = { 24, 11, 77, 344 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 365 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 576 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 575 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 516 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 516 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 535 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 535 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 513 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 514 },
			["Elumge|spineshatter"] = { 6, 4, -8, 333 },
			["Intent|spineshatter"] = { 6, 4, 1, 333 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 518 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 504 },
			["Ggs|spineshatter"] = { 5, 4, -11, 524 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 570 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 344 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 504 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 571 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 344 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 454 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 603 },
			["Icehell|spineshatter"] = { 3, 0, 3, 603 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 524 },
			["Brubru|spineshatter"] = { 1, 1, 0, 524 },
			["Doko|spineshatter"] = { 2, 0, 21, 550 },
			["Lolish|spineshatter"] = { 1, 1, 10, 524 },
			["Walida|spineshatter"] = { 2, 0, 21, 550 },
			["Mblol|spineshatter"] = { 1, 0, 6, 524 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 27, 24, 54, 287 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 290 },
			["Clivv|spineshatter"] = { 24, 11, 77, 344 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 365 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 576 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 575 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 516 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 516 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 535 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 535 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 513 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 514 },
			["Elumge|spineshatter"] = { 6, 4, -8, 333 },
			["Intent|spineshatter"] = { 6, 4, 1, 333 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 518 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 504 },
			["Ggs|spineshatter"] = { 5, 4, -11, 524 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 570 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 344 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 504 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 571 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 344 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 454 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 603 },
			["Icehell|spineshatter"] = { 3, 0, 3, 603 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 524 },
			["Brubru|spineshatter"] = { 1, 1, 0, 524 },
			["Doko|spineshatter"] = { 2, 0, 21, 550 },
			["Lolish|spineshatter"] = { 1, 1, 10, 524 },
			["Walida|spineshatter"] = { 2, 0, 21, 550 },
			["Mblol|spineshatter"] = { 1, 0, 6, 524 },
		},
	},
}

