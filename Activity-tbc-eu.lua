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
	built = 1797501556,
	builtText = "2026-12-17 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 9, 10, 15, 657 },
			["Clivv|spineshatter"] = { 10, 9, 27, 612 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 613 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 645 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 663 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 663 },
			["Casperle|spineshatter"] = { 8, 2, 39, 576 },
			["Koeter|spineshatter"] = { 8, 2, 21, 590 },
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 678 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 605 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 605 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 588 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 678 },
			["Brubru|spineshatter"] = { 10, 12, -8, 657 },
			["Clivv|spineshatter"] = { 10, 9, 27, 612 },
			["Daisyqt|spineshatter"] = { 10, 9, 27, 613 },
			["Geilegrânny|spineshatter"] = { 8, 9, -46, 645 },
			["Bananagram|spineshatter"] = { 10, 6, 30, 663 },
			["Jaguár|spineshatter"] = { 10, 6, 23, 663 },
			["Aespo|spineshatter"] = { 7, 3, -30, 726 },
			["Casperle|spineshatter"] = { 8, 2, 39, 576 },
			["Koeter|spineshatter"] = { 8, 2, 21, 590 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 726 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 833 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 827 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 827 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 818 },
			["Furrywurry|spineshatter"] = { 2, 3, 4, 605 },
			["Henchlex|spineshatter"] = { 2, 3, -6, 605 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 1032 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 741 },
			["Dadincoffin|thunderstrike"] = { 0, 1, -4, 588 },
			["Dungdang|thunderstrike"] = { 0, 1, -4, 465 },
			["Skullords|spineshatter"] = { 1, 0, 10, 825 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 734 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 1045 },
		},
	},
}

