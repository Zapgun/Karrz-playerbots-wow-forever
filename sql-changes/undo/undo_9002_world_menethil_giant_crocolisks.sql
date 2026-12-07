-- SPDX-License-Identifier: AGPL-3.0-only
-- SPDX-FileCopyrightText: 2026 Zapgun

DELETE FROM `spawn_group` WHERE `groupId`=901036 AND `spawnType`=0 AND `spawnId` BETWEEN 91005003 AND 91005008;
DELETE FROM `creature` WHERE `guid` BETWEEN 91005003 AND 91005008;
