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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1796147999,
	builtText = "2026-12-01 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møonxz|raden"] = { 0, 3, -9, 48 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møonxz|raden"] = { 0, 3, -9, 48 },
			["Møønzx|galakras"] = { 0, 3, -15, 71 },
			["Aalterego|pagle"] = { 0, 1, -13, 165 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 48 },
			["Sashastorm|pagle"] = { 1, 0, 22, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sifus|pagle"] = { 2, 6, -58, 344 },
			["Møonxz|raden"] = { 0, 3, -9, 48 },
			["Møønzx|galakras"] = { 0, 3, -15, 71 },
			["Aalterego|pagle"] = { 0, 1, -13, 165 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 48 },
			["Sashastorm|pagle"] = { 1, 0, 22, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fctry|raden"] = { 18, 18, 38, 670 },
			["Rëyy|raden"] = { 18, 18, 66, 668 },
			["Pisch|arugal-au"] = { 12, 23, -165, 433 },
			["Sifus|pagle"] = { 12, 23, -117, 344 },
			["Äñtòñçhígûrh|raden"] = { 18, 12, -2, 683 },
			["Virtuoso|raden"] = { 18, 12, -2, 687 },
			["Fingrplay|raden"] = { 6, 18, 115, 618 },
			["Aleves|pagle"] = { 19, 2, 313, 582 },
			["Guanyîn|raden"] = { 8, 11, -31, 600 },
			["Radendznuts|raden"] = { 8, 11, -25, 597 },
			["Sandbunny|pagle"] = { 12, 2, 80, 693 },
			["Tigrexwp|raden"] = { 12, 2, 44, 690 },
			["Nilio|raden"] = { 4, 9, 14, 617 },
			["Bbqwingz|raden"] = { 4, 7, 17, 704 },
			["Codiplay|pagle"] = { 4, 7, -52, 704 },
			["Fabermors|pagle"] = { 2, 9, -19, 524 },
			["Møonxz|raden"] = { 3, 7, -7, 48 },
			["Sashastorm|pagle"] = { 1, 7, 7, 165 },
			["Cconsequence|raden"] = { 4, 1, 46, 668 },
			["Jujubeanz|raden"] = { 4, 1, 21, 678 },
			["Dabddaddy|raden"] = { 3, 1, 24, 486 },
			["Igothis|galakras"] = { 0, 4, -36, 704 },
			["Mòónfirebeam|raden"] = { 3, 1, 8, 487 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 599 },
			["Møønzx|galakras"] = { 0, 3, -15, 71 },
			["Pablosanchez|raden"] = { 2, 1, 17, 704 },
			["Sheerwill|pagle"] = { 1, 2, 3, 536 },
			["Dorsil|galakras"] = { 1, 1, -8, 649 },
			["Livingsteak|galakras"] = { 0, 2, -6, 524 },
			["Aalterego|pagle"] = { 0, 1, -13, 165 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 48 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fctry|raden"] = { 25, 24, 28, 670 },
			["Rëyy|raden"] = { 25, 24, 78, 668 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 683 },
			["Virtuoso|raden"] = { 23, 19, -43, 687 },
			["Pisch|arugal-au"] = { 12, 23, -165, 433 },
			["Sifus|pagle"] = { 12, 23, -117, 344 },
			["Atreyuz|galakras"] = { 18, 16, 34, 767 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 768 },
			["Guanyîn|raden"] = { 11, 16, -51, 600 },
			["Radendznuts|raden"] = { 11, 16, -40, 597 },
			["Fingrplay|raden"] = { 6, 18, 115, 618 },
			["Aleves|pagle"] = { 19, 2, 313, 582 },
			["Sponsorx|raden"] = { 13, 8, 594, 826 },
			["Ecafkcufhi|raden"] = { 8, 12, -41, 884 },
			["Roach|raden"] = { 8, 12, -42, 899 },
			["Drzynphd|raden"] = { 16, 3, -32, 812 },
			["Teatable|raden"] = { 16, 3, -32, 811 },
			["Champmage|raden"] = { 9, 5, 22, 826 },
			["Fabermors|pagle"] = { 2, 12, -27, 524 },
			["Sandbunny|pagle"] = { 12, 2, 80, 693 },
			["Tigrexwp|raden"] = { 12, 2, 44, 690 },
			["Nilio|raden"] = { 4, 9, 14, 617 },
			["Bbqwingz|raden"] = { 4, 7, 17, 704 },
			["Codiplay|pagle"] = { 4, 7, -52, 704 },
			["Echodotx|raden"] = { 5, 6, 22, 796 },
			["Gelonad|raden"] = { 5, 6, 77, 797 },
			["Imperïa|pagle"] = { 7, 4, 5, 905 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 904 },
			["Dabddaddy|raden"] = { 4, 6, 11, 486 },
			["Møonxz|raden"] = { 3, 7, -7, 48 },
			["Tharealnerds|pagle"] = { 7, 3, 17, 732 },
			["Apechamp|raden"] = { 4, 4, 24, 795 },
			["Cnty|pagle"] = { 0, 8, 0, 884 },
			["Sashastorm|pagle"] = { 1, 7, 7, 165 },
			["Sombodee|pagle"] = { 2, 6, -39, 947 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 945 },
			["Drogon|immerseus"] = { 4, 3, 11, 758 },
			["Tamerak|raden"] = { 3, 4, 3, 926 },
			["Bamboi|pagle"] = { 2, 4, 3, 915 },
			["Buckup|pagle"] = { 3, 3, -2, 752 },
			["Cconsequence|raden"] = { 5, 1, 61, 668 },
			["Hifukface|raden"] = { 3, 3, 4, 751 },
			["Horniaf|pagle"] = { 2, 4, 2, 915 },
			["Sheerwill|pagle"] = { 3, 3, 18, 536 },
			["Jujubeanz|raden"] = { 4, 1, 21, 678 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 487 },
			["Donceno|nazgrim"] = { 0, 4, -36, 838 },
			["Euspy|raden"] = { 4, 0, 90, 1029 },
			["Igothis|galakras"] = { 0, 4, -36, 704 },
			["Rettek|raden"] = { 0, 4, 0, 956 },
			["Dankenshroom|lei-shen"] = { 3, 0, 22, 1249 },
			["Garnaby|pagle"] = { 1, 2, 0, 792 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 599 },
			["Møønzx|galakras"] = { 0, 3, -15, 71 },
			["Nf|raden"] = { 2, 1, 15, 819 },
			["Pablosanchez|raden"] = { 2, 1, 17, 704 },
			["Saintarmor|pagle"] = { 1, 2, -7, 781 },
			["Carnilumen|pagle"] = { 0, 2, -6, 884 },
			["Dorsil|galakras"] = { 1, 1, -8, 649 },
			["Jumpercablez|raden"] = { 0, 2, -27, 875 },
			["Livingsteak|galakras"] = { 0, 2, -6, 524 },
			["Plumxo|raden"] = { 2, 0, 20, 994 },
			["Terentino|raden"] = { 2, 0, 36, 977 },
			["Aalterego|pagle"] = { 0, 1, -13, 165 },
			["Dankorbs|pagle"] = { 0, 1, -15, 1074 },
			["Electabuzz|raden"] = { 1, 0, 8, 973 },
			["Hifvckface|raden"] = { 1, 0, 7, 1014 },
			["Lôukî|pagle"] = { 0, 1, -3, 1298 },
			["Poizøønzx|galakras"] = { 0, 1, -12, 48 },
			["Wongers|raden"] = { 0, 1, -11, 795 },
		},
	},
}

