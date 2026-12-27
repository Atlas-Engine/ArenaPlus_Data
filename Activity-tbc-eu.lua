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
	built = 1798329562,
	builtText = "2026-12-26 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 14, 13, 43, 44 },
			["Grimroll|thunderstrike"] = { 14, 13, 47, 44 },
			["Clivv|spineshatter"] = { 17, 4, 80, 44 },
			["Elumge|spineshatter"] = { 6, 4, -8, 33 },
			["Intent|spineshatter"] = { 6, 4, 1, 33 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 44 },
			["Izabelyrg|spineshatter"] = { 1, 0, 19, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 14, 13, 43, 44 },
			["Grimroll|thunderstrike"] = { 14, 13, 47, 44 },
			["Clivv|spineshatter"] = { 17, 4, 80, 44 },
			["Daisyqt|spineshatter"] = { 17, 4, 80, 65 },
			["Elumge|spineshatter"] = { 6, 4, -8, 33 },
			["Intent|spineshatter"] = { 6, 4, 1, 33 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 44 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 154 },
			["Izabelyrg|spineshatter"] = { 1, 0, 19, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 26, 24, 41, 44 },
			["Grimroll|thunderstrike"] = { 26, 24, 56, 44 },
			["Clivv|spineshatter"] = { 24, 11, 77, 44 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 65 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 276 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 275 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 216 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 216 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 235 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 235 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 213 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 214 },
			["Elumge|spineshatter"] = { 6, 4, -8, 33 },
			["Intent|spineshatter"] = { 6, 4, 1, 33 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 218 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 205 },
			["Ggs|spineshatter"] = { 5, 4, -11, 224 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 271 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 44 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 204 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 271 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 44 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 154 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 303 },
			["Icehell|spineshatter"] = { 3, 0, 3, 303 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 224 },
			["Brubru|spineshatter"] = { 1, 1, 0, 224 },
			["Doko|spineshatter"] = { 2, 0, 21, 250 },
			["Lolish|spineshatter"] = { 1, 1, 10, 224 },
			["Walida|spineshatter"] = { 2, 0, 21, 250 },
			["Mblol|spineshatter"] = { 1, 0, 6, 224 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 26, 24, 41, 44 },
			["Grimroll|thunderstrike"] = { 26, 24, 56, 44 },
			["Clivv|spineshatter"] = { 24, 11, 77, 44 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 65 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 276 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 275 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 216 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 216 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 235 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 235 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 213 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 214 },
			["Elumge|spineshatter"] = { 6, 4, -8, 33 },
			["Intent|spineshatter"] = { 6, 4, 1, 33 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 218 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 205 },
			["Ggs|spineshatter"] = { 5, 4, -11, 224 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 271 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 44 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 204 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 271 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 44 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 154 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 303 },
			["Icehell|spineshatter"] = { 3, 0, 3, 303 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 224 },
			["Brubru|spineshatter"] = { 1, 1, 0, 224 },
			["Doko|spineshatter"] = { 2, 0, 21, 250 },
			["Lolish|spineshatter"] = { 1, 1, 10, 224 },
			["Walida|spineshatter"] = { 2, 0, 21, 250 },
			["Mblol|spineshatter"] = { 1, 0, 6, 224 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 26, 24, 41, 44 },
			["Grimroll|thunderstrike"] = { 26, 24, 56, 44 },
			["Clivv|spineshatter"] = { 24, 11, 77, 44 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 65 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 276 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 275 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 216 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 216 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 235 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 235 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 213 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 214 },
			["Elumge|spineshatter"] = { 6, 4, -8, 33 },
			["Intent|spineshatter"] = { 6, 4, 1, 33 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 218 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 205 },
			["Ggs|spineshatter"] = { 5, 4, -11, 224 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 271 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 44 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 204 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 271 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 44 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 154 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 303 },
			["Icehell|spineshatter"] = { 3, 0, 3, 303 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 224 },
			["Brubru|spineshatter"] = { 1, 1, 0, 224 },
			["Doko|spineshatter"] = { 2, 0, 21, 250 },
			["Lolish|spineshatter"] = { 1, 1, 10, 224 },
			["Walida|spineshatter"] = { 2, 0, 21, 250 },
			["Mblol|spineshatter"] = { 1, 0, 6, 224 },
		},
	},
}

