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
	built = 1798891158,
	builtText = "2027-01-02 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 7, 7, 42, 676 },
			["Daisyqt|spineshatter"] = { 7, 7, 42, 676 },
			["Rahelxøxø|spineshatter"] = { 12, 2, -33, 644 },
			["Drainèr|spineshatter"] = { 4, 7, -42, 643 },
			["Schurkelade|spineshatter"] = { 6, 5, -29, 630 },
			["Xnatry|spineshatter"] = { 4, 7, -42, 645 },
			["Guzimir|spineshatter"] = { 4, 6, -15, 699 },
			["Mblol|spineshatter"] = { 4, 6, -6, 700 },
			["Mykaratist|spineshatter"] = { 5, 4, 59, 635 },
			["Rickypeepee|spineshatter"] = { 5, 4, 17, 646 },
			["Anla|spineshatter"] = { 4, 3, 17, 674 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 670 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 676 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 676 },
			["Mblol|spineshatter"] = { 19, 18, 36, 700 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 933 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 933 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 699 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 749 },
			["Zeby|spineshatter"] = { 13, 15, -35, 749 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 644 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 635 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 646 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 643 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 630 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 645 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 722 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 736 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 741 },
			["Quernx|spineshatter"] = { 9, 4, 34, 1159 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 1158 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 740 },
			["Anla|spineshatter"] = { 7, 5, 19, 674 },
			["Praysx|spineshatter"] = { 6, 6, -70, 1020 },
			["Qusy|spineshatter"] = { 7, 5, 78, 819 },
			["Scratm|spineshatter"] = { 6, 6, -35, 1018 },
			["Driljr|spineshatter"] = { 6, 5, -40, 909 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 744 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 867 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 912 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 912 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 867 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 996 },
			["Oînk|spineshatter"] = { 6, 4, -44, 740 },
			["Leekar|spineshatter"] = { 6, 3, 51, 945 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 765 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 835 },
			["Évident|spineshatter"] = { 6, 0, 31, 877 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 870 },
			["Málte|spineshatter"] = { 2, 4, -41, 836 },
			["Derssia|spineshatter"] = { 2, 3, -36, 926 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 670 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 874 },
			["Màlte|spineshatter"] = { 1, 2, -24, 874 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 765 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 765 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 1302 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 765 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 846 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 1270 },
			["Brubru|spineshatter"] = { 0, 1, -17, 1276 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 765 },
			["Maviax|spineshatter"] = { 1, 0, 8, 1125 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 1246 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 1125 },
			["Syztem|spineshatter"] = { 0, 1, -14, 1238 },
		},
	},
}

