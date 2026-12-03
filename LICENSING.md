# Licensing

This repository is a mixed-licence codebase.

- **Upstream work** — TrinityCore, agatho's PlayerbotV2, ike3/cmangos
  playerbots, VMaNGOS, Karrz's WoW Forever Bots and other contributors' work —
  keeps its original licences. See `COPYING` and `NOTICE.md`; most of it is
  GPL-2.0 or GPL-2.0-or-later.
- **Files authored by Zapgun** are licensed under the **GNU Affero General
  Public License v3.0 only** (the full text is in `LICENSES/AGPL-3.0-only.txt`).
  They carry `SPDX-License-Identifier: AGPL-3.0-only` in a header comment.
  Files that cannot carry comment headers are listed below instead.
- **Modifications inside upstream files** are licensed under the same terms as
  the file being modified. Nothing here relicenses anyone else's work; all
  upstream copyright and licence notices stay in force.

Files without comment syntax that are covered by the AGPL grant above:

- `tools/wde-definitions/quest_template_master.json`
- `tools/wde-definitions/quest_objectives_master.json`
- `tools/wde-definitions/quest_offer_reward_master.json`
- `tools/wde-definitions/quest_request_items_master.json`

Patches in `patches/` are diffs against GPL-licensed upstream sources and
remain under the licence of the files they patch.

Practical effect: the AGPL-licensed files may be copied, modified and shared
under AGPL-3.0-only terms — including the requirement that users interacting
with a modified version over a network (for example, players on a game
server) are offered its complete corresponding source.
