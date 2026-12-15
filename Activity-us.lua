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
	built = 1797357591,
	builtText = "2026-12-15 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 0, 2, 0, 217 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bigf|arugal-au"] = { 13, 11, 165, 544 },
			["Jimcramer|raden"] = { 13, 11, 14, 496 },
			["Nurfmedk|raden"] = { 12, 10, -11, 556 },
			["Reckology|raden"] = { 12, 10, 8, 556 },
			["Musician|raden"] = { 12, 8, 19, 583 },
			["Stealurgirl|raden"] = { 12, 8, 19, 582 },
			["Juliuscaesar|pagle"] = { 10, 9, 190, 397 },
			["Statticw|arugal-au"] = { 9, 9, -22, 552 },
			["Røach|raden"] = { 8, 9, 6, 672 },
			["Spongethroby|pagle"] = { 8, 9, -5, 671 },
			["Anytips|pagle"] = { 5, 6, -12, 655 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 217 },
			["Slumpbucks|raden"] = { 5, 4, 12, 701 },
			["Drogon|immerseus"] = { 4, 3, 17, 715 },
			["Tharealnerds|pagle"] = { 4, 3, 12, 713 },
			["Chotter|pagle"] = { 3, 3, 41, 618 },
			["Deathundeath|pagle"] = { 2, 4, 18, 634 },
			["Saintarmor|pagle"] = { 2, 4, 7, 577 },
			["Guanyîn|raden"] = { 1, 4, -26, 541 },
			["Radendznuts|raden"] = { 1, 4, -23, 540 },
			["Reckington|raden"] = { 5, 0, 20, 522 },
			["Skeletonzx|galakras"] = { 5, 0, 10, 397 },
			["Tortaslayer|raden"] = { 5, 0, 24, 521 },
			["Holidayhamii|pagle"] = { 1, 3, 12, 658 },
			["Huntardspec|raden"] = { 1, 3, 1, 708 },
			["Lukew|pagle"] = { 1, 3, -16, 679 },
			["Slumpfoo|raden"] = { 1, 3, -12, 680 },
			["Theweave|raden"] = { 2, 2, -17, 715 },
			["Rockmejalala|nazgrim"] = { 0, 3, -6, 577 },
			["Møønzx|galakras"] = { 2, 0, 4, 397 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 397 },
			["Slumplord|raden"] = { 0, 2, -12, 609 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 577 },
			["Bilbonsaquet|raden"] = { 1, 0, 20, 707 },
			["Champlock|raden"] = { 0, 1, -10, 716 },
			["Stattic|arugal-au"] = { 1, 0, 10, 702 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 27, 18, 24, 583 },
			["Stealurgirl|raden"] = { 27, 18, 24, 582 },
			["Jimcramer|raden"] = { 16, 17, -17, 496 },
			["Nurfmedk|raden"] = { 19, 14, 16, 556 },
			["Reckology|raden"] = { 19, 14, 52, 556 },
			["Bigf|arugal-au"] = { 13, 11, 165, 544 },
			["Spongethroby|pagle"] = { 9, 13, -30, 671 },
			["Drogon|immerseus"] = { 12, 9, 55, 715 },
			["Juliuscaesar|pagle"] = { 12, 9, 235, 397 },
			["Statticw|arugal-au"] = { 12, 9, 14, 552 },
			["Tharealnerds|pagle"] = { 12, 9, 41, 713 },
			["Lukew|pagle"] = { 7, 13, -53, 679 },
			["Slumpfoo|raden"] = { 7, 13, -32, 680 },
			["Røach|raden"] = { 9, 9, 20, 672 },
			["Pablosanchez|raden"] = { 4, 10, -101, 773 },
			["Skeletonzx|galakras"] = { 14, 0, 43, 397 },
			["Saintarmor|pagle"] = { 7, 6, 16, 577 },
			["Blunttraumah|immerseus"] = { 6, 6, 6, 726 },
			["Çlix|pagle"] = { 6, 6, 38, 725 },
			["Mondozen|raden"] = { 4, 8, -24, 777 },
			["Omnixide|raden"] = { 4, 8, -9, 757 },
			["Anytips|pagle"] = { 5, 6, -12, 655 },
			["Holidayhamii|pagle"] = { 4, 7, 54, 658 },
			["Reckington|raden"] = { 11, 0, 44, 522 },
			["Tortaslayer|raden"] = { 11, 0, 54, 521 },
			["Bamboi|pagle"] = { 6, 4, 11, 819 },
			["Sponsor|raden"] = { 8, 2, 25, 791 },
			["Verbzy|raden"] = { 6, 4, 92, 820 },
			["Youcutebb|raden"] = { 8, 2, 30, 791 },
			["Pzychoze|lei-shen"] = { 0, 9, 0, 217 },
			["Slumpbucks|raden"] = { 5, 4, 12, 701 },
			["Spongeboby|pagle"] = { 3, 6, -24, 788 },
			["Champmage|raden"] = { 4, 4, -28, 927 },
			["Nazmirr|pagle"] = { 4, 4, -8, 1152 },
			["Rockmejalala|nazgrim"] = { 3, 5, 4, 577 },
			["Drgspit|pagle"] = { 3, 4, 17, 860 },
			["Jizzyreincar|raden"] = { 7, 0, 42, 1315 },
			["Saintjuan|raden"] = { 2, 5, -15, 757 },
			["Theweave|raden"] = { 3, 4, -36, 715 },
			["Windstorm|raden"] = { 2, 5, -44, 840 },
			["Chotter|pagle"] = { 3, 3, 41, 618 },
			["Deathundeath|pagle"] = { 2, 4, 18, 634 },
			["Defeated|raden"] = { 3, 3, -11, 757 },
			["Menotsmart|raden"] = { 3, 3, 51, 772 },
			["Guanyîn|raden"] = { 1, 4, -26, 541 },
			["Huntardspec|raden"] = { 2, 3, 14, 708 },
			["Ohmsnothing|galakras"] = { 0, 5, -12, 894 },
			["Peakedintbc|pagle"] = { 1, 4, -18, 842 },
			["Radendznuts|raden"] = { 1, 4, -23, 540 },
			["Cazzakzak|pagle"] = { 0, 4, 0, 780 },
			["Dankenstein|lei-shen"] = { 2, 2, 2, 720 },
			["Roach|raden"] = { 0, 4, -38, 760 },
			["Carnilumen|pagle"] = { 3, 0, 32, 757 },
			["Plum|raden"] = { 2, 1, 10, 784 },
			["Bilbonsaquet|raden"] = { 2, 0, 41, 707 },
			["Cornflakes|raden"] = { 0, 2, 0, 842 },
			["Ganggangg|immerseus"] = { 2, 0, 28, 757 },
			["Ironheart|lei-shen"] = { 2, 0, 35, 1017 },
			["Laritza|lei-shen"] = { 2, 0, 14, 937 },
			["Leddyx|pagle"] = { 2, 0, 26, 757 },
			["Magdalenia|pagle"] = { 0, 2, -23, 842 },
			["Møønzx|galakras"] = { 2, 0, 4, 397 },
			["Poizøønzx|galakras"] = { 2, 0, 4, 397 },
			["Slumplord|raden"] = { 0, 2, -12, 609 },
			["Stattic|arugal-au"] = { 2, 0, 19, 702 },
			["Suxatheals|pagle"] = { 0, 2, -4, 937 },
			["Ynweaver|nazgrim"] = { 2, 0, 23, 577 },
			["Champlock|raden"] = { 0, 1, -10, 716 },
			["Chumpele|raden"] = { 0, 1, -11, 775 },
			["Hewters|lei-shen"] = { 1, 0, 8, 937 },
			["Hifukface|raden"] = { 1, 0, 5, 1051 },
		},
	},
}

