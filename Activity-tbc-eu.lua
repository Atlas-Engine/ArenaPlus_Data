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
	built = 1798887553,
	builtText = "2027-01-02 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 22, 50, 616 },
			["Daisyqt|spineshatter"] = { 19, 22, 50, 615 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 689 },
			["Zeby|spineshatter"] = { 12, 14, -34, 689 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 575 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 586 },
			["Drainèr|spineshatter"] = { 8, 10, -34, 583 },
			["Xnatry|spineshatter"] = { 8, 9, -28, 585 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 676 },
			["Guzimir|spineshatter"] = { 6, 8, -13, 639 },
			["Mblol|spineshatter"] = { 6, 8, 1, 639 },
			["Rahelxøxø|spineshatter"] = { 12, 2, -33, 584 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 681 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 680 },
			["Anla|spineshatter"] = { 7, 5, 19, 614 },
			["Fbiopenop|spineshatter"] = { 6, 5, 55, 662 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 684 },
			["Schurkelade|spineshatter"] = { 6, 5, -29, 570 },
			["Oînk|spineshatter"] = { 6, 4, -44, 680 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 705 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 610 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 705 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 705 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 705 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 26, 32, 36, 616 },
			["Daisyqt|spineshatter"] = { 26, 32, 36, 615 },
			["Mblol|spineshatter"] = { 19, 18, 36, 639 },
			["Nimmsi|thunderstrike"] = { 22, 13, 44, 873 },
			["Phukkhislife|thunderstrike"] = { 22, 13, 44, 873 },
			["Guzimir|spineshatter"] = { 16, 13, 39, 639 },
			["Íspøvéð|spineshatter"] = { 13, 15, -14, 689 },
			["Zeby|spineshatter"] = { 13, 15, -35, 689 },
			["Rahelxøxø|spineshatter"] = { 18, 7, -66, 584 },
			["Mykaratist|spineshatter"] = { 16, 7, 237, 575 },
			["Rickypeepee|spineshatter"] = { 16, 7, 110, 586 },
			["Drainèr|spineshatter"] = { 10, 12, -49, 583 },
			["Schurkelade|spineshatter"] = { 12, 9, -36, 570 },
			["Xnatry|spineshatter"] = { 9, 11, -53, 585 },
			["Fbiopenop|spineshatter"] = { 9, 9, 5, 662 },
			["Taurenglory|spineshatter"] = { 9, 6, 110, 676 },
			["Meramoon|spineshatter"] = { 6, 7, -49, 681 },
			["Quernx|spineshatter"] = { 9, 4, 34, 1099 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 1097 },
			["Tomatohead|spineshatter"] = { 6, 7, -49, 680 },
			["Anla|spineshatter"] = { 7, 5, 19, 614 },
			["Praysx|spineshatter"] = { 6, 6, -70, 960 },
			["Qusy|spineshatter"] = { 7, 5, 78, 759 },
			["Scratm|spineshatter"] = { 6, 6, -35, 958 },
			["Driljr|spineshatter"] = { 6, 5, -40, 849 },
			["Lexingtón|spineshatter"] = { 6, 5, 2, 684 },
			["Davedosx|spineshatter"] = { 5, 5, -33, 807 },
			["Ilovejade|spineshatter"] = { 3, 7, -46, 852 },
			["Invinciblexx|spineshatter"] = { 3, 7, -46, 852 },
			["Milkywetspot|spineshatter"] = { 5, 5, -24, 807 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 936 },
			["Oînk|spineshatter"] = { 6, 4, -44, 680 },
			["Leekar|spineshatter"] = { 6, 3, 51, 885 },
			["Anlaa|spineshatter"] = { 5, 2, 50, 705 },
			["Crabzxtrapzx|spineshatter"] = { 2, 4, -36, 774 },
			["Évident|spineshatter"] = { 6, 0, 31, 817 },
			["Ironrambo|spineshatter"] = { 6, 0, 31, 810 },
			["Málte|spineshatter"] = { 2, 4, -41, 776 },
			["Derssia|spineshatter"] = { 2, 3, -36, 866 },
			["Aziegødx|spineshatter"] = { 3, 1, 18, 610 },
			["Crabzx|spineshatter"] = { 1, 2, -12, 814 },
			["Màlte|spineshatter"] = { 1, 2, -24, 814 },
			["Darkmid|spineshatter"] = { 1, 1, 5, 705 },
			["Hangaa|spineshatter"] = { 0, 2, -23, 705 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 1242 },
			["Obeesi|spineshatter"] = { 1, 1, -6, 705 },
			["Temuworldles|spineshatter"] = { 1, 1, 2, 786 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 1210 },
			["Brubru|spineshatter"] = { 0, 1, -17, 1216 },
			["Mâdàrá|spineshatter"] = { 0, 1, -9, 705 },
			["Maviax|spineshatter"] = { 1, 0, 8, 1065 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 1186 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 1065 },
			["Syztem|spineshatter"] = { 0, 1, -14, 1178 },
		},
	},
}

