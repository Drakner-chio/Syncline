# Syncline

## Unreleased
- The Syncline strip no longer overlaps RestedXP's flight timer: while the timer runs, the strip moves below it (with skins like EUI-RestedXP, where the timer hangs out of the guide window).

## 0.22.13
- The addon now shows up in its own category in the AddOn list, together with the author's other addons.

## 0.22.12
- The login message now points to /sl help for the list of commands (/sl alone opens the group window).
- The tooltip of "Skip step" now says that it skips your own current step.
- Smaller wording fixes in the German texts.

## 0.22.11
- Guide list updated (new RestedXP guides).

## 0.22.10
- Raid groups: Syncline pauses there – no guide sync, no skips or pulls, nothing is sent – and acts as if there were no group. Levelling with six or more (which the game makes a raid)? Switch on "Sync in raid groups too" in the settings, or /sl raid.

## 0.22.9
- Guide list updated (new RestedXP guides).

## 0.22.8
- Guide list updated (new RestedXP guides).

## 0.22.7
- Guide list updated (new RestedXP guides).

## 0.22.5
- Guide list updated (new RestedXP guides).

## 0.22.4
- The changelog and the description are now in English. Nothing changes in the game.

## 0.22.3
- Fix: moving a card in the group window could fail ("attempt to perform arithmetic on global 'GAP'"). The gap between cards was only known further down in the code, but the drop line needed it while dragging.

## 0.22.2
- Windows stack cleanly: next to another addon's window (e.g. Sideline), text and buttons of one showed through the other. Now the window you click, open or drag comes to the front as a whole.

## 0.22.1
- "Everyone is done with …" still came too early: when a member's status was unknown for a moment (after /reload, a loading screen or a zone change), they dropped out of "everyone". Now everyone in the group who has Syncline counts (a known status, or progress sent before); whoever hasn't reported the quest as complete isn't done.
- The message comes only once per quest.

## 0.22.0
- An interface for other addons (`SynclineAPI`): an addon can send and receive group messages through Syncline, show its own card in the group window and its own lines in the strip at the RestedXP window (in Syncline's look, switchable in the views and the cog menu), and ask who leads, who is in the group and which guide is running. Sideline is the first to use it. Older Syncline versions ignore these messages; the protocol stays the same.
- "Everyone is done with …" came too early: only players who had the quest in their current step were counted, so anyone further back in the guide fell out. Now everyone in the group with Syncline in the group guide counts; whoever hasn't reported the quest as complete isn't done.
- "Everyone is done" comes without a sound.

## 0.21.2
- "Pull to my step" and skips landed on the wrong step for the others (or did nothing), and the member list showed wrong distances ("=" while 14 steps apart): RestedXP builds guides from parts and includes sections of other guides (#include, e.g. Gadgetzan). Their steps keep their own guide's numbering; Syncline assumed rising line numbers and stopped at the first included step. Now every step is first looked up exactly (included ones too), and only otherwise among the guide's own steps.
- A member with another version of the guide uses the step number for skips and pulls instead of the line, which means nothing in their version.

## 0.21.1
- Update notice: the download link is reliably in the box to copy (in 0.19/0.20 the box in Blizzard's popup stayed empty on the new clients) and also in the chat line. The link goes straight to curseforge.com/wow/addons/syncline.

## 0.21.0
- Fix: "Syncline tried to call the protected function PurchaseBankTab()" (and the same with other confirm windows of the game). Syncline asked its questions in Blizzard's popup windows and left traces on them; when the game used the same window for a purchase afterwards, it was blocked. Syncline now has question windows of its own in its own look (take the guide, suggestion, skip, skip request, step, route settings, abandon warning, update with link) and no longer touches Blizzard's popups. Several questions stack below each other.
- The update notice in the middle of the screen is now Syncline's own text instead of the game's raid warning frame.
- Tests make sure Syncline doesn't use Blizzard's popups.

## 0.20.2
- Missing quests: steps RestedXP only does under a condition no longer count – turn-ins "only if you have the quest" (.isOnQuest, skipIfMissing) and steps that only apply once another quest is turned in or complete. Such optional quests used to show up as missing.
- The tooltip of missing quests explains better what is meant.

## 0.20.1
- Fix: "[ADDON_ACTION_FORBIDDEN] Syncline tried to call the protected function SpellStopCasting()" when pressing Escape. Since 0.19.0 the update notice assigned Blizzard's global popup table; the game menu reads it on Escape and was blocked. A test now makes sure Syncline writes no globals of the game.

## 0.20.0
- Group window in columns: 1, 2 or 3 columns, in the view menu, separately for leading and for being a member. Until you move something, Syncline spreads the cards over the columns in their order so the columns come out about the same height. Drag any card – the guide card too – by its title to another column or place; a line shows where it lands. "Reset" goes back to the automatic layout. The buttons span the full width at the bottom.
- Fix: wrong step distances ("-101" or "101 steps behind" while only one apart). With another version of the same guide (matched by its quests), the other player's line numbers don't fit yours. Syncline now only works out distances within the same guide file and shows none otherwise.

## 0.19.0
- Update notice: when someone in the group has a newer Syncline, Syncline says so loudly – big text in the middle of the screen with a warning sound, a red chat line and a window with the download link to copy. Again every 15 minutes, after every login and when you join a group, until you have updated; in combat it waits. The group window and the strip show a red note meanwhile (click it for the link).
- For this, everyone sends their version with their status. This works from this version on; older versions are still told apart by the protocol as "newer/old Syncline".
- Guide list updated (new RestedXP guides).

## 0.18.0
- Fix: "another guide" though it was the same. Syncline recognises a guide by an id from its guide list or, for imported Forever guides, by a fingerprint of its quests. When two players had different kinds of id for the same guide (another client language, another guide folder), it counted as another guide. Now what counts is whether both mean the same guide on your client. Fingerprints are compared both ways.
- Buttons in the strip are easier to read: no outline on buttons, and the text colour follows the brightness of the accent colour (dark on light, white on dark).
- Member list: with "another guide", hovering shows the full guide name.

## 0.17.3
- Fix: Lua error in the slack meter ("attempt to perform boolean test on a secret boolean value", Slack.lua:50). WoW Forever sometimes returns the AFK status as a protected value. Also guarded: range at group steps, "am I the leader?" and "is that me?".

## 0.17.2
- Long quest names no longer cut off the progress: if it doesn't fit next to the name, it goes on a line of its own below. In the strip at the RestedXP window and in the "Quest progress" card. Short quests stay on one line.

## 0.17.1
- The strip's cog menu opens where there is room – down or up, right or left – and always stays on screen. It used to stick out at the top when the strip sat above the guide window.
- The view menu in the group window stays on screen too.

## 0.17.0
- The strip recognises RestedXP skins in general: when a skin makes RestedXP's window invisible and draws its own, the strip docks to that one. Known: EUI-RestedXP, FUI-RestedXP, BeautifulRestedXP; plus any skin whose window hangs on RestedXP's (that's how LiteTweaks works too). If the skin's window hangs by its bottom edge, the strip goes on top. Skins that only repaint RestedXP's window (ElvUI-style) need nothing.
- A window of its own: "Mode: Own window" in the cog menu or the settings. The strip then stands free, can be dragged by its header and set in width. Without a RestedXP window it becomes a window of its own by itself.
- The look follows your skin, docked or free: EllesmereUI (with EUI-RestedXP's card settings), ElvUI (font, background, border, value colour), otherwise RestedXP's active theme (background, accent, font – also themes that skin addons register with RestedXP). "Look: Syncline" switches to Syncline's own look.

## 0.16.0
- The strip at the RestedXP window works with EUI-RestedXP: when its reskin is active (Frameless, Timeline, Compact, Zygor, 8-Bit, Rail), it docks to EUI's window instead of RestedXP's invisible one underneath. It takes over its scale and idle fading and sits below the target and item boxes EUI glues under its window. If EUI grows upwards, it sits on top.
- EllesmereUI look whenever EllesmereUI runs: its font with an outline, the dark step card with a hairline border (opacity from your EUI settings), "SYNCLINE" in the colour of "STEP 1", buttons in the EUI accent colour. Switchable to "Syncline" under "Look" in the cog menu.

## 0.15.0
- A Syncline strip at the RestedXP window: hangs right below (or above) the guide window, just as wide, and moves, scales and hides with it. Works with RestedXP's classic window and the new V2 interface.
- Lines: group at a glance (with the most important problems), group step, quest progress, quests not accepted and missing, hearthstone and flight paths, share quests (click to share), experience, slack meter, plus small buttons (Skip / To me, or Request skip / Get guide). Each line only shows when it has something to say.
- The cog on the strip sets which lines it shows, and its position: Auto, Below, Above. Auto puts it on top when RestedXP grows upwards. Switch it on and off in the settings under "At the RestedXP window". A click on its header opens the group window.

## 0.14.0
- New group window: big guide name, a progress bar with a mark for every player (the leader white, everyone else in class colour; hover to see who is where), your role at the top right.
- Views, separately for leading and for being a member: Full, Quests, Compact and Custom. Switch them with "View" in the window's header or in the settings. Switching a single section on or off makes it your custom view. Default: Full for the leader, Compact for members.
- "Group at a glance" instead of the full list in Quests and Compact: a dot per player and only what needs attention (another guide, stuck, steps behind, other settings, no Syncline). The leader sees everyone, a member only themselves.
- Cards fold with a click on their title and stay folded.
- Member list with column headers, class colour stripes, a crown for the leader, your own row highlighted, offline players shown.
- Buttons fit the situation: in Compact/Quests a member only gets "Request skip" or "Get guide", the leader "Send guide" only when someone is in another guide.

## 0.13.0
- Quest progress of the group: for the quests of the current step, the group window shows everyone's progress, e.g. "Bob 8/8 · Dani 6/8 · Fluffy 3/8". Once everyone is done, Syncline says "Everyone is done with … – off to turn it in!", with a sound.
- Accept check: whoever didn't accept a quest the guide picked up recently (up to 15 steps back) gets a red notice with a sound right away. The leader hears it once in the chat, and the window shows "not accepted: …" in red.
- Hearthstone and flight paths: when the guide hearths soon, the window shows everyone's hearthstone cooldown and whether it's set where the guide expects it. Plus flight paths the guide flies to soon that someone hasn't got. Matched by RestedXP's hearth location and flight path ids, so independent of the language.
- Group steps: for steps RestedXP marks for groups, the window shows who doesn't have the quest yet and who isn't in range.
- Settings in two columns, with a "Quest helpers" section of its own. Every helper can be switched off on its own.

## 0.12.1
- Fix: bought guides with a chapter number instead of a level range (e.g. "11. The Drowned Capitals" / "11. Die Ertrunkenen Hauptstädte") showed as "another guide" in mixed languages and weren't taken over. The fingerprint now takes the chapter number too, and without a number the quests alone.
- XP per hour shows "–" instead of "0/h" while no XP came in over the last 30 minutes.
- Version display: "v0.12.1" instead of "vv0.12.1" in release builds.

## 0.12.0
- Why can't the step be done? Syncline checks the current step and names the reason:
  - prerequisite quest not turned in yet (with its step)
  - level too low, overlevelled or grey
  - already turned in
  - quest log full
  - quest not in the log
  - objectives still open (with progress, e.g. "Bandits slain: 3/8")

  Your own reason shows in the group window below the group guide. Members show "stuck: …", and the tooltip shows it all. `/sl why` lists the reasons in the chat.
- Share quests: everyone sends which quests their guide still needs from here on and that they lack. The group window shows "Share quests" with the quests from your log that others lack, and for whom. One click on "Share" or "Share all", or `/sl share`.
- Autoshare: `/sl autoshare` shares such quests by itself – not in combat, and the same quest at most once a minute.
- All independent of the language via quest ids, and each can be switched off in the settings.

## 0.11.0
- Missing quests: Syncline goes through your RestedXP guide from the current step and finds quests the guide still wants to do or turn in later that are no longer in your quest log (not turned in and not picked up again earlier in the guide). Each newly missing quest is said once in the chat; `/sl missing` lists them all with their step.
- Warning when abandoning: abandon a quest the guide still needs, and a notice tells you at which step it would be missing. When the guide itself says "abandon" right now, or picks the quest up again before, there's no warning.
- For the group: everyone sends their missing quests along. The group window shows "Missing quests" with everyone who lacks something, e.g. to share.
- Can be switched off in the settings ("Missing quests and warning when abandoning").

## 0.10.0
- XP overview of the group in the group window, for everyone: per member level, a bar with XP (blue), rested XP (light blue) and the XP of quests ready to turn in (green), how much is missing, XP per hour and the time to the next level. If the quests ready to turn in are enough for the level-up, it says "turn in!".
- In each row's tooltip: XP, missing XP, rested XP, XP of quests ready to turn in and of all quests in the log, XP per hour, level-up in … and after turning in.
- Everyone measures their own XP (the game doesn't tell others') and sends it at most every 10 seconds. XP per hour over the last 30 minutes, also across a level-up. Can be switched off in the settings.

## 0.9.0
- Slack meter (leader only): the group window shows how long the group waited for whom – the time someone was behind the leader's step – plus the time per step.
  - A ranking with bars, and a title for the top spot: Flower Picker (from 2 min), Tourist (from 10 min), Snail of the Session (from 30 min).
  - Doesn't count while the leader is in combat or AFK, not in the group guide, or the member is offline.
  - "Post" writes the ranking to the group chat, "Reset" starts over. Whoever is in no group for a minute starts a new session by itself.
  - Members send nothing extra for it; the leader works it out from the steps he gets anyway. Can be switched off in the settings.

## 0.8.0
- Skip check: Syncline shows whether a step can be skipped safely. It reads from the guide which quests the step touches and which follow-up quests hang on them (conditions like "only if quest X is turned in" and quests picked up on turning in, several levels deep).
  - Green "safe to skip": no follow-up quests. Orange: 1–2 follow-up quests. Red: a longer chain.
  - Shown in the group window below the leader's step, in the tooltip of "Skip step" (with all follow-up quests) and in the skip request popup.
  - If follow-up quests hang on the step, Syncline asks the leader once more before skipping it for everyone.

## 0.7.1
- Steps are matched by their line in the guide instead of their number. RestedXP leaves out steps for other classes and races, so each class counts differently (e.g. 58/157 and 58/156). Skip, "Pull to my step", skip requests and the distance display now fit with mixed classes too.
- Whoever lacks the step (another class) lands on the next step they have.
- With an older Syncline version and a different step count, no distance is guessed any more.
- Step text without RestedXP's raw code ("Morg::256891").

## 0.7.0
- RestedXP route settings matched: dungeons, skipping overlevelled steps, group quests, Solo Self Found and the EXP rate decide which steps a guide has. The leader sends his settings with the guide, and again when he changes them. Members take them over (or are asked), and RestedXP reloads the guide once.
- The group window shows "settings differ" for members with other settings; hover to see which. `/sl status` shows it too.
- New settings: "Take the leader's RestedXP route settings" and "As leader: send my route settings to the group" (both on). New command `/sl route`.
- Professions stay as they are for everyone. An automatic EXP rate isn't compared; it's per player.

## 0.6.2
- "Guide sent to the group" only shows in the leader's chat when he picks a new guide or sends it by hand. When a member asks for the guide (login, reload, loading screen), Syncline answers quietly.
- Several members asking shortly after each other get one answer.
- Loading screens where the group is briefly "gone" no longer make members ask the leader again.

## 0.6.1
- RestedXP's paid Forever guides (e.g. "43-44 Riverglades II") are now recognised across client languages. Everyone imports them in their own language, and the names differ ("43-44 Flusslande II"). Syncline recognises them by the level range in the name and the quests in the steps.
- Fix: player names in the form "Name Realm" (with a space) are recognised.
- "You don't have that guide" comes only once instead of several times.

## 0.6.0
- New name: GuideSync becomes **Syncline**. The command is now `/sl` (or `/syncline`).
- Everyone in the group needs Syncline: GuideSync and Syncline don't see each other.
- Settings start fresh (defaults); GuideSync can be deleted afterwards.

## 0.5.0
- Steps: the group window shows each player's step and how far ahead of or behind the leader they are (green "=", orange behind, blue ahead). At the top, the leader's step with its text.
- Leader: "Skip step" skips his current step for everyone who is at it. "Pull to my step" brings everyone in the group guide to his step.
- Members: "Request skip" asks the leader to skip your step for everyone. The leader gets a popup with the step's text.
- New commands `/sl skip` and `/sl pull`, key bindings for skip and the group window.
- New setting: "The leader may skip steps and pull me along". With "Ask first", a popup comes first here too.
- Works together with 0.4.0; only the step features need 0.5.0 for everyone.

## 0.4.0
- Logo (also in the addon list and the chat).
- Group window (`/sl` or a left click on the minimap button): group guide, who is in which guide, buttons to send, get and suggest.
- Settings (`/sl options`, a right click on the minimap button, or Esc → Options → AddOns → Syncline): sync on/off, switch right away or ask first, offer to suggest, window size, lock windows, minimap button.
- Minimap button (draggable, with a tooltip: group guide and how many are in it) and an entry in the minimap's addon menu.
- `/sl` now opens the window; the list in the chat is `/sl status`.

## 0.3.1
- Fix (since 0.2.1): members no longer got the leader's guide. Finding the leader read names from the group list, and the Forever/Midnight client hands some of them out as secret values. The leader is now recognised directly by the sender.
- Errors while handling a message no longer get lost quietly (visible in the chat with `/sl debug`).

## 0.3.0
- Suggest a guide: members suggest their guide to the leader (`/sl suggest`). The leader gets a popup, and with "Take it" everyone switches.
- Whoever picks another guide themselves is asked whether to suggest it to the leader.
- If the leader declines, the one who suggested it gets a message.

## 0.2.1
- Fix: `/sl` showed group members with Syncline as "no Syncline" when the client gives names with the realm. The same problem would have hidden the leader on other realms.
- `/sl` now shows "old Syncline version" when someone has another version.
- `/sl debug` shows every message received, `/sl version` your own version.

## 0.2.0
- German and English clients in one group: RestedXP names the WoW Forever guides differently per language. Syncline now recognises the same guide in all languages (German, English, French, Spanish, Portuguese, Chinese).
- Guides Syncline doesn't know are looked up by group and name, if need be by name alone.
- New message format: everyone in the group needs 0.2.0.

## 0.1.0
- First version: the group leader picks a RestedXP guide, and everyone in the group loads it too.
- Waits during combat and loads afterwards; asks first if you like (`/sl ask`).
- `/sl` shows who is in which guide.
