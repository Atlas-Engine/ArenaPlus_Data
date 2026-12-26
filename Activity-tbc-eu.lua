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
	built = 1798322363,
	builtText = "2026-12-26 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Darkmid|spineshatter"] = { 0, 3, -46, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 12, 11, -2, 104 },
			["Grimroll|thunderstrike"] = { 12, 11, 9, 104 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 156 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 155 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 96 },
			["Clivv|spineshatter"] = { 7, 7, -3, 104 },
			["Daisyqt|spineshatter"] = { 7, 7, -3, 104 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 96 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 115 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 115 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 93 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 94 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 98 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 85 },
			["Ggs|spineshatter"] = { 5, 4, -11, 104 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 151 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 84 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 151 },
			["Izabelyrg|spineshatter"] = { 2, 6, -51, 104 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 34 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 104 },
			["Brubru|spineshatter"] = { 1, 1, 0, 104 },
			["Doko|spineshatter"] = { 2, 0, 21, 130 },
			["Lolish|spineshatter"] = { 1, 1, 10, 104 },
			["Walida|spineshatter"] = { 2, 0, 21, 130 },
			["Mblol|spineshatter"] = { 1, 0, 6, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 12, 11, -2, 104 },
			["Grimroll|thunderstrike"] = { 12, 11, 9, 104 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 156 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 155 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 96 },
			["Clivv|spineshatter"] = { 7, 7, -3, 104 },
			["Daisyqt|spineshatter"] = { 7, 7, -3, 104 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 96 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 115 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 115 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 93 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 94 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 98 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 85 },
			["Ggs|spineshatter"] = { 5, 4, -11, 104 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 151 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 84 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 151 },
			["Izabelyrg|spineshatter"] = { 2, 6, -51, 104 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 34 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 183 },
			["Icehell|spineshatter"] = { 3, 0, 3, 183 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 104 },
			["Brubru|spineshatter"] = { 1, 1, 0, 104 },
			["Doko|spineshatter"] = { 2, 0, 21, 130 },
			["Lolish|spineshatter"] = { 1, 1, 10, 104 },
			["Walida|spineshatter"] = { 2, 0, 21, 130 },
			["Mblol|spineshatter"] = { 1, 0, 6, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Corness|thunderstrike"] = { 12, 11, -2, 104 },
			["Grimroll|thunderstrike"] = { 12, 11, 9, 104 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 156 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 155 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 96 },
			["Clivv|spineshatter"] = { 7, 7, -3, 104 },
			["Daisyqt|spineshatter"] = { 7, 7, -3, 104 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 96 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 115 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 115 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 93 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 94 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 98 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 85 },
			["Ggs|spineshatter"] = { 5, 4, -11, 104 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 151 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 84 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 151 },
			["Izabelyrg|spineshatter"] = { 2, 6, -51, 104 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 34 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 183 },
			["Icehell|spineshatter"] = { 3, 0, 3, 183 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 104 },
			["Brubru|spineshatter"] = { 1, 1, 0, 104 },
			["Doko|spineshatter"] = { 2, 0, 21, 130 },
			["Lolish|spineshatter"] = { 1, 1, 10, 104 },
			["Walida|spineshatter"] = { 2, 0, 21, 130 },
			["Mblol|spineshatter"] = { 1, 0, 6, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 10, 13, -35, 104 },
			["Corness|thunderstrike"] = { 12, 11, -2, 104 },
			["Daisyqt|spineshatter"] = { 10, 13, -35, 104 },
			["Grimroll|thunderstrike"] = { 12, 11, 9, 104 },
			["Mblol|spineshatter"] = { 15, 1, 88, 104 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 156 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 155 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 96 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 96 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 115 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 115 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 93 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 94 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 98 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 85 },
			["Ggs|spineshatter"] = { 5, 4, -11, 104 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 151 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 84 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 151 },
			["Izabelyrg|spineshatter"] = { 2, 6, -51, 104 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 34 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 183 },
			["Icehell|spineshatter"] = { 3, 0, 3, 183 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 104 },
			["Brubru|spineshatter"] = { 1, 1, 0, 104 },
			["Doko|spineshatter"] = { 2, 0, 21, 130 },
			["Lolish|spineshatter"] = { 1, 1, 10, 104 },
			["Walida|spineshatter"] = { 2, 0, 21, 130 },
		},
	},
}

