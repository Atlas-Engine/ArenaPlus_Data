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
	built = 1797055235,
	builtText = "2026-12-12 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 9, 12, 83, 588 },
			["Ягаа|flamegor"] = { 9, 12, 83, 588 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 619 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 617 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 644 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 662 },
			["Commitment|shekzeer"] = { 9, 1, 62, 433 },
			["Hapless|everlook"] = { 5, 4, 14, 502 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 588 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 588 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 502 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 520 },
			["Umbrás|auberdine"] = { 5, 3, 61, 662 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 588 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 554 },
			["Bachna|shekzeer"] = { 2, 3, 16, 647 },
			["Ineo|shekzeer"] = { 2, 3, -4, 681 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 703 },
			["Huanita|shekzeer"] = { 2, 2, -1, 638 },
			["Lemurians|garalon"] = { 1, 3, -4, 710 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 638 },
			["Савона|flamegor"] = { 1, 3, -21, 695 },
			["Betix|shekzeer"] = { 0, 3, -13, 467 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 408 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 553 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 489 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 408 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 489 },
			["Gódx|shekzeer"] = { 1, 1, -3, 568 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 567 },
			["Karnex|shekzeer"] = { 1, 1, 0, 408 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 472 },
			["Liajin|shekzeer"] = { 1, 1, 3, 567 },
			["Mists|shekzeer"] = { 2, 0, 4, 652 },
			["Tenex|norushen"] = { 0, 2, -2, 468 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 408 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 408 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 506 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 694 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 694 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 507 },
			["Хишнык|flamegor"] = { 0, 1, 0, 588 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 588 },
			["Ягаа|flamegor"] = { 13, 13, 133, 588 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 619 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 617 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 644 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 662 },
			["Commitment|shekzeer"] = { 9, 1, 62, 433 },
			["Hapless|everlook"] = { 5, 4, 14, 502 },
			["Lemurians|garalon"] = { 2, 7, -30, 710 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 588 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 588 },
			["Seera|shekzeer"] = { 5, 4, 11, 736 },
			["Sharral|norushen"] = { 5, 4, 9, 740 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 502 },
			["Ceendare|auberdine"] = { 0, 8, -10, 770 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 520 },
			["Umbrás|auberdine"] = { 5, 3, 61, 662 },
			["Прокнула|flamegor"] = { 8, 0, 29, 768 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 843 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 588 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 554 },
			["Bachna|shekzeer"] = { 2, 3, 16, 647 },
			["Ineo|shekzeer"] = { 2, 3, -4, 681 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 782 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 703 },
			["Huanita|shekzeer"] = { 2, 2, -1, 638 },
			["Sangore|auberdine"] = { 0, 4, -11, 768 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 638 },
			["Савона|flamegor"] = { 1, 3, -21, 695 },
			["Хишнык|flamegor"] = { 2, 2, 20, 588 },
			["Ябо|flamegor"] = { 2, 2, 20, 768 },
			["Betix|shekzeer"] = { 0, 3, -13, 467 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 408 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 786 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 553 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 489 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 408 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 489 },
			["Gódx|shekzeer"] = { 1, 1, -3, 568 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 567 },
			["Karnex|shekzeer"] = { 1, 1, 0, 408 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 472 },
			["Liajin|shekzeer"] = { 1, 1, 3, 567 },
			["Mists|shekzeer"] = { 2, 0, 4, 652 },
			["Tenex|norushen"] = { 0, 2, -2, 468 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 768 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 408 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 408 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 506 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 694 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 694 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 507 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 994 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 966 },
			["Kream|shekzeer"] = { 2, 2, 192, 768 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 995 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 995 },
		},
	},
}

