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
	built = 1798387157,
	builtText = "2026-12-27 10:59 AM",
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
			["Corness|thunderstrike"] = { 27, 24, 54, 947 },
			["Grimroll|thunderstrike"] = { 27, 24, 69, 950 },
			["Clivv|spineshatter"] = { 24, 11, 77, 1004 },
			["Daisyqt|spineshatter"] = { 24, 11, 77, 1025 },
			["Nosoxx|thunderstrike"] = { 8, 8, -36, 1236 },
			["Tchiin|thunderstrike"] = { 8, 8, -59, 1235 },
			["Bernadotte|thunderstrike"] = { 6, 8, -12, 1176 },
			["Monstertilin|thunderstrike"] = { 6, 8, -12, 1176 },
			["Kiirbylølz|thunderstrike"] = { 6, 6, 9, 1195 },
			["Skillexe|thunderstrike"] = { 6, 6, -2, 1195 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -33, 1173 },
			["Milevabog|spineshatter"] = { 5, 6, -12, 1173 },
			["Elumge|spineshatter"] = { 6, 4, -8, 992 },
			["Intent|spineshatter"] = { 6, 4, 1, 992 },
			["Xiaohong|spineshatter"] = { 4, 6, -7, 1178 },
			["Alisanne|spineshatter"] = { 8, 1, 35, 1164 },
			["Ggs|spineshatter"] = { 5, 4, -11, 1184 },
			["Hanmeimei|spineshatter"] = { 6, 3, 4, 1230 },
			["Izabelyrg|spineshatter"] = { 3, 6, -32, 1004 },
			["Sheezlong|spineshatter"] = { 8, 1, 35, 1164 },
			["Trongodx|spineshatter"] = { 6, 3, 9, 1231 },
			["Crowxx|spineshatter"] = { 0, 5, -90, 1004 },
			["Darkmid|spineshatter"] = { 0, 3, -46, 1114 },
			["Elizondax|spineshatter"] = { 3, 0, 3, 1263 },
			["Icehell|spineshatter"] = { 3, 0, 3, 1263 },
			["Bloodgar|thunderstrike"] = { 1, 1, -4, 1184 },
			["Brubru|spineshatter"] = { 1, 1, 0, 1184 },
			["Doko|spineshatter"] = { 2, 0, 21, 1210 },
			["Lolish|spineshatter"] = { 1, 1, 10, 1184 },
			["Walida|spineshatter"] = { 2, 0, 21, 1210 },
			["Mblol|spineshatter"] = { 1, 0, 6, 1184 },
		},
	},
}

