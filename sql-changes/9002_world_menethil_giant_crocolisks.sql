-- SPDX-License-Identifier: AGPL-3.0-only
-- SPDX-FileCopyrightText: 2026 Zapgun

-- 9002: Wetlands — restores the missing Menethil lake cluster of Giant
-- Wetlands Crocolisks for quest 471 "Apprentice's Duties".
--
-- World database.
--
-- The base Classic reference data used by this world has only the 13 northern
-- Sundown Marsh/Saltspray Glen spawns of entry 2089. Questie's Era/Forever NPC
-- corrections add six more around map coordinates 16.6-18.7, 57.8-61.6 in the
-- lake/marsh east and southeast of Menethil Harbour, matching contemporary
-- Wowhead comments. Those six were absent here while ordinary Wetlands
-- Crocolisks occupied the same water.
--
-- X/Y below are the Questie map pins converted to world coordinates. Z is the
-- server's own terrain height at each point (the spawn points are underwater,
-- as expected for crocolisks in this lake). Orientation 0 and the exact depth
-- within the water column are inferred; all other spawn fields mirror the
-- existing Giant Wetlands Crocolisk rows. VerifiedBuild -1 marks these as
-- fork-local spawn rows.
--
-- New rows only (guids 91005003-91005008 — verified free). No backup table
-- needed; undo deletes by guid. Safe to run again.

INSERT IGNORE INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(91005003, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3793.85, -1085.07, -28.03, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, -1),
(91005004, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3740.88, -1107.38, -42.82, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, -1),
(91005005, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3815.65, -1164.80, -14.07, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, -1),
(91005006, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3780.61, -1145.80, -29.16, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, -1),
(91005007, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3821.16, -1121.42, -12.40, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, -1),
(91005008, 2089, 0, 0, 0, '0', 0, 0, 0, -1, 0, 0, -3845.72, -1077.22,  -5.27, 0, 300, 10, 0, NULL, 1, NULL, NULL, NULL, NULL, '', NULL, -1);

-- Put them in the same normal outdoor-combat spawn group as the existing
-- giant crocolisks and the ordinary crocolisks already in this lake.
INSERT IGNORE INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(901036, 0, 91005003),
(901036, 0, 91005004),
(901036, 0, 91005005),
(901036, 0, 91005006),
(901036, 0, 91005007),
(901036, 0, 91005008);

-- Undo:
--   DELETE FROM spawn_group WHERE groupId = 901036 AND spawnType = 0 AND spawnId BETWEEN 91005003 AND 91005008;
--   DELETE FROM creature WHERE guid BETWEEN 91005003 AND 91005008;
