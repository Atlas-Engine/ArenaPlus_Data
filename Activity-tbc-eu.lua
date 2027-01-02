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
	built = 1798883967,
	builtText = "2027-01-02 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 22, 50, 556 },
			["Daisyqt|spineshatter"] = { 19, 22, 50, 556 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 629 },
			["Zeby|spineshatter"] = { 12, 14, -34, 629 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 516 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 526 },
			["Schurkelade|spineshatter"] = { 12, 8, -17, 510 },
			["Drainèr|spineshatter"] = { 8, 10, -34, 524 },
			["Xnatry|spineshatter"] = { 8, 9, -28, 525 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 617 },
			["Guzimir|spineshatter"] = { 6, 8, -13, 579 },
			["Mblol|spineshatter"] = { 6, 8, 1, 580 },
			["Rahelxøxø|spineshatter"] = { 12, 2, -33, 524 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 621 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 620 },
			["Anla|spineshatter"] = { 7, 5, 19, 554 },
			["Fbiopenop|spineshatter"] = { 6, 5, 55, 603 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 625 },
			["Oînk|spineshatter"] = { 6, 4, -44, 620 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 645 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 715 },
			["Málte|spineshatter"] = { 2, 4, -41, 716 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 551 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 645 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 645 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 645 },
			["Qusy|spineshatter"] = { 1, 1, 3, 699 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 556 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 556 },
			["Mblol|spineshatter"] = { 19, 18, 36, 580 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 814 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 813 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 579 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 629 },
			["Zeby|spineshatter"] = { 13, 15, -35, 629 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 524 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 516 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 526 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 524 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 510 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 525 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 603 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 617 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 621 },
			["Quernx|spineshatter"] = { 9, 4, 34, 1039 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 1038 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 620 },
			["Anla|spineshatter"] = { 7, 5, 19, 554 },
			["Praysx|spineshatter"] = { 6, 6, -70, 900 },
			["Qusy|spineshatter"] = { 7, 5, 78, 699 },
			["Scratm|spineshatter"] = { 6, 6, -35, 898 },
			["Driljr|spineshatter"] = { 6, 5, -40, 789 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 625 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 747 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 792 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 792 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 748 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 876 },
			["Oînk|spineshatter"] = { 6, 4, -44, 620 },
			["Leekar|spineshatter"] = { 6, 3, 51, 825 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 645 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 715 },
			["Évident|spineshatter"] = { 6, 0, 31, 757 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 750 },
			["Málte|spineshatter"] = { 2, 4, -41, 716 },
			["Derssia|spineshatter"] = { 2, 3, -36, 807 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 551 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 755 },
			["Màlte|spineshatter"] = { 1, 2, -24, 754 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 645 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 645 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 1182 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 645 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 726 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 1150 },
			["Brubru|spineshatter"] = { 0, 1, -17, 1157 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 645 },
			["Maviax|spineshatter"] = { 1, 0, 8, 1005 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 1126 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 1005 },
			["Syztem|spineshatter"] = { 0, 1, -14, 1118 },
		},
	},
}

