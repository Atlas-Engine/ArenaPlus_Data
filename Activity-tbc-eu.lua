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
	built = 1798340357,
	builtText = "2026-12-26 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 1, 0, 13, 167 },
			["Grimroll|thunderstrike"] = { 1, 0, 13, 170 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 15, 13, 56, 167 },
			["Grimroll|thunderstrike"] = { 15, 13, 60, 170 },
			["Clivv|spineshatter"] = { 17, 4, 80, 224 },
			["Daisyqt|spineshatter"] = { 17, 4, 80, 245 },
			["Elumge|spineshatter"] = { 6, 4, -8, 212 },
			["Intent|spineshatter"] = { 6, 4, 1, 212 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 224 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 334 },
			["Izabelyrg|spineshatter"] = { 1, 0, 19, 224 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 27, 24, 54, 167 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 170 },
			["Clivv|spineshatter"] = { 24, 11, 77, 224 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 245 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 456 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 455 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 396 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 396 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 415 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 415 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 393 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 393 },
			["Elumge|spineshatter"] = { 6, 4, -8, 212 },
			["Intent|spineshatter"] = { 6, 4, 1, 212 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 398 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 384 },
			["Ggs|spineshatter"] = { 5, 4, -11, 404 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 450 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 224 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 384 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 451 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 224 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 334 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 483 },
			["Icehell|spineshatter"] = { 3, 0, 3, 483 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 404 },
			["Brubru|spineshatter"] = { 1, 1, 0, 404 },
			["Doko|spineshatter"] = { 2, 0, 21, 430 },
			["Lolish|spineshatter"] = { 1, 1, 10, 404 },
			["Walida|spineshatter"] = { 2, 0, 21, 430 },
			["Mblol|spineshatter"] = { 1, 0, 6, 404 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 27, 24, 54, 167 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 170 },
			["Clivv|spineshatter"] = { 24, 11, 77, 224 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 245 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 456 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 455 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 396 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 396 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 415 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 415 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 393 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 393 },
			["Elumge|spineshatter"] = { 6, 4, -8, 212 },
			["Intent|spineshatter"] = { 6, 4, 1, 212 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 398 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 384 },
			["Ggs|spineshatter"] = { 5, 4, -11, 404 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 450 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 224 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 384 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 451 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 224 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 334 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 483 },
			["Icehell|spineshatter"] = { 3, 0, 3, 483 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 404 },
			["Brubru|spineshatter"] = { 1, 1, 0, 404 },
			["Doko|spineshatter"] = { 2, 0, 21, 430 },
			["Lolish|spineshatter"] = { 1, 1, 10, 404 },
			["Walida|spineshatter"] = { 2, 0, 21, 430 },
			["Mblol|spineshatter"] = { 1, 0, 6, 404 },
		},
	},
}

