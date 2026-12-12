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
	built = 1797076762,
	builtText = "2026-12-12 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 5, 9, -24, 682 },
			["Sustanøn|spineshatter"] = { 5, 9, -24, 682 },
			["Пиноккио|anniversary"] = { 9, 5, -1, 646 },
			["Сократ|anniversary"] = { 9, 5, -1, 618 },
			["Clivv|spineshatter"] = { 6, 3, 53, 669 },
			["Daisyqt|spineshatter"] = { 6, 3, 53, 663 },
			["Meramoon|spineshatter"] = { 7, 1, 26, 695 },
			["Tomatohead|spineshatter"] = { 7, 1, 17, 704 },
			["Skullords|spineshatter"] = { 2, 3, -17, 657 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 24, 20, 111, 669 },
			["Daisyqt|spineshatter"] = { 24, 20, 111, 663 },
			["Orcabrina|spineshatter"] = { 12, 20, -11, 682 },
			["Sustanøn|spineshatter"] = { 12, 20, -11, 682 },
			["Skullords|spineshatter"] = { 6, 11, -97, 657 },
			["Tomatohead|spineshatter"] = { 14, 2, 31, 704 },
			["Пиноккио|anniversary"] = { 11, 5, 18, 646 },
			["Сократ|anniversary"] = { 11, 5, 18, 618 },
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 821 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 888 },
			["Meramoon|spineshatter"] = { 12, 1, 58, 695 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 1080 },
			["Séntti|spineshatter"] = { 4, 2, 2, 945 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 804 },
			["Oldp|spineshatter"] = { 0, 3, -31, 765 },
			["Izcall|spineshatter"] = { 0, 2, -34, 765 },
			["Krankalda|spineshatter"] = { 2, 0, 5, 765 },
			["Lejonidas|spineshatter"] = { 2, 0, 5, 765 },
			["Ouietnon|spineshatter"] = { 0, 2, -23, 765 },
		},
	},
}

