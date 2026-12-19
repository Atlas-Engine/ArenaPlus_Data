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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797670821,
	builtText = "2026-12-19 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 460 },
			["Biggestegoeu|shekzeer"] = { 15, 3, -23, 474 },
			["Challedge|garalon"] = { 7, 9, 20, 623 },
			["Elimia|garalon"] = { 7, 9, 20, 618 },
			["Reginalds|shekzeer"] = { 3, 9, -12, 615 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 615 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 459 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 616 },
			["Thepríest|mirage-raceway"] = { 3, 5, -28, 650 },
			["Lilrooster|shekzeer"] = { 4, 2, -17, 631 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 522 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 623 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 586 },
			["Afrai|norushen"] = { 1, 2, 18, 680 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 406 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 564 },
			["Satåna|shekzeer"] = { 1, 0, 3, 602 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 602 },
		},
		[2] = {
			["Aramorth|mirage-raceway"] = { 13, 6, 19, 635 },
			["Holylax|garalon"] = { 13, 6, 22, 634 },
			["Lazinka|norushen"] = { 10, 6, 13, 586 },
			["Rbgme|norushen"] = { 8, 6, 4, 586 },
			["Screwedup|norushen"] = { 8, 6, 3, 586 },
			["Screwella|firemaw"] = { 0, 7, 0, 586 },
			["Melatonin|everlook"] = { 3, 3, -5, 717 },
			["Longshen|everlook"] = { 0, 5, 0, 675 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 575 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 551 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 579 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 560 },
			["Skorpiys|norushen"] = { 3, 0, 10, 586 },
			["Exhale|hoptallus"] = { 2, 0, 6, 654 },
			["Hekpo|norushen"] = { 0, 2, 0, 586 },
			["Inhale|hoptallus"] = { 0, 2, 0, 634 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 460 },
			["Biggestegoeu|shekzeer"] = { 19, 4, -41, 474 },
			["Challedge|garalon"] = { 8, 10, 25, 623 },
			["Elimia|garalon"] = { 8, 10, 25, 618 },
			["Lilrooster|shekzeer"] = { 9, 7, -11, 631 },
			["Reginalds|shekzeer"] = { 3, 10, -16, 615 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 615 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 459 },
			["Thepríest|mirage-raceway"] = { 5, 5, -23, 650 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 616 },
			["Алыйсокол|flamegor"] = { 5, 2, 20, 766 },
			["Дэрмейстер|flamegor"] = { 0, 6, -29, 745 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 522 },
			["Daddylloyd|garalon"] = { 0, 4, -10, 780 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 623 },
			["Doublecheese|shekzeer"] = { 3, 1, 2, 819 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 586 },
			["Srtx|shekzeer"] = { 3, 1, 4, 800 },
			["Afrai|norushen"] = { 1, 2, 18, 680 },
			["Shockpowé|shekzeer"] = { 0, 3, -12, 850 },
			["Lemurians|garalon"] = { 0, 2, -2, 815 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 406 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 564 },
			["Satåna|shekzeer"] = { 1, 0, 3, 602 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 602 },
		},
		[2] = {
			["Holylax|garalon"] = { 24, 17, 11, 634 },
			["Lazinka|norushen"] = { 21, 17, 3, 586 },
			["Rbgme|norushen"] = { 19, 17, -4, 586 },
			["Screwedup|norushen"] = { 19, 17, -10, 586 },
			["Exhale|hoptallus"] = { 16, 14, -2, 654 },
			["Aramorth|mirage-raceway"] = { 18, 11, 13, 635 },
			["Skorpiys|norushen"] = { 9, 6, -1, 586 },
			["Screwella|firemaw"] = { 0, 7, 0, 586 },
			["Melatonin|everlook"] = { 3, 3, -5, 717 },
			["Longshen|everlook"] = { 0, 5, 0, 675 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 575 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 551 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 579 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 560 },
			["Hekpo|norushen"] = { 0, 2, 0, 586 },
			["Inhale|hoptallus"] = { 0, 2, 0, 634 },
		},
	},
}

