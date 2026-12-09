<h1 align="center">GitSense Chat</h1>

<p align="center">GitSense Chat is a local web app for working with the agents you already use. They stay in their terminals. In GitSense Chat, you can see what needs your attention, coordinate handoffs, and review what your agents produce.</p>

<p align="center">
  <a href="#quick-start">Quick start</a> &nbsp;·&nbsp;
  <a href="#designed-for-humans-built-for-ai">Designed for humans. Built for AI.</a> &nbsp;·&nbsp;
  <a href="#plan-a-pizza-party">Plan a pizza party</a> &nbsp;·&nbsp;
  <a href="#give-each-agent-its-own-csv-file">Agent spreadsheets</a> &nbsp;·&nbsp;
  <a href="#no-lock-in">No lock-in</a> &nbsp;·&nbsp;
  <a href="#security">Security</a>
</p>

<h3 align="center">Same agents. Same replies. More possibilities.</h3>

<a href="assets/readme/hero-terminal-composite-full.webp"><img src="assets/readme/hero-terminal-composite.webp" alt="Five agents in the same terminal panes at two points in the demo: new sessions on the left and their updates after work starts on the right." width="100%"></a>

<a href="assets/readme/hero-demo-final-app.png"><img src="assets/readme/hero-demo-final-app.png" alt="On the board, OpenCode is in Ready, Antigravity is in Working, and Pi is in Needs attention. In Done, Codex shows an importer diff and Claude Code shows a searchable table of order imports." width="100%"></a>

## Quick start

You don't need a model proxy, API gateway, or custom terminal wrapper. GitSense Chat reads session logs from supported agents, so you can keep using your existing terminal setup.

To start GitSense Chat locally, paste this into your coding agent's terminal:

```text
Get GitSense Chat running locally for me. Check whether `gsc` is installed. If it's missing, review the official install script at https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh with me. If I approve, use it to install the CLI. Then follow `gsc docs install`. Reuse an existing installation if possible. If a step needs my terminal, tell me exactly what to run. Verify the app opens and give me the local URL. Leave API keys and model setup for later.
```

**Prefer to install without an agent?** Review the [install script](install.sh), then run this in Bash with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh | bash
```

For a native install, you'll need Node.js, npm and Git. Run `gsc docs install` for the steps that match your CLI. You don't need a model API key to open the app.

[Build the CLI from source](https://github.com/gitsense/gsc-cli) · [Runtime details](#runtime-details) · [Current support](#current-support-and-boundaries)

### Ask your agent

Once Chat is open, one prompt is enough to get your agent to guide you:

> Run `gsc groups help`. How can I see replies from my terminal agents together in Chat?

*Video to come:* Pi is already set up in the first terminal tab. We ask it to create `acme` and add the four agents in the second tab. Switch to that tab and watch the same replies appear in their terminals and in Chat.

To add one agent to an existing Group, ask it: “Run `gsc groups help`, then join `acme`.”

## Designed for humans. Built for AI.

You can only keep so much in your head. With a few agents, it's easy to forget which one needs your answer. With dozens, you don't want every handoff to go through you. In GitSense Chat, your agents can show what they need on a shared board, and you can ask one agent to coordinate the others. It's more than a shared directory: you can see who's waiting, what changed, and what's ready for review.

<table>
  <tr>
    <td width="50%" valign="top"><strong>Follow your agents' work</strong><br>An agent names its card <strong>Planner</strong> and marks its plan ready for review. You approve it on the card, and the agent moves it to <strong>Approved</strong>.</td>
    <td width="50%" valign="top"><strong>Build hello world together</strong><br>You choose the steps. Claude coordinates the handoffs, and your agents share the source, diff, and sign-off on the board.</td>
  </tr>
  <tr>
    <td valign="top"><a href="assets/follow-your-agents-work.mp4?raw=true"><img src="assets/follow-your-agents-work-play.webp" alt="Watch the Planner move its card to Approved after you reply in Chat." width="100%"></a></td>
    <td valign="top"><a href="assets/readme/hello-world-final-board.webp"><img src="assets/readme/hello-world-final-board.webp" alt="The finished hello-world board with Status and Artifacts above the Rust source, diff, and sign-off." width="100%"></a></td>
  </tr>
  <tr>
    <td valign="top"><a href="assets/follow-your-agents-work.mp4?raw=true">Watch the video</a> · MP4 · 2:44<br>Antigravity and Pi join live; the sample workers' updates are scripted.</td>
    <td valign="top">Video to come. <a href="assets/readme/hello-world-terminal-composite.webp">See the terminals before and after the handoffs.</a></td>
  </tr>
</table>

## Plan a pizza party

Yes, a pizza party. How do you collaborate without relying on an agent to remember every rule? Pick your pizzas, then use **Add controls** to check the order without a model call. Passing the check isn't approval: the lead still has to sign off before **Restaurants** shows options you can sort and filter.

<img src="assets/readme/pizza-board-teaser-preview.png" alt="Screenshot placeholder: two saved pizza types, the Add controls notice, and a review request typed but not sent to the lead." width="100%">

<!-- Capture before requesting reviews: show the two pizza types in Your Order, the notice on Add controls, and the unsent review request in the Pizza Party Lead's message box. -->

<table>
  <tr>
    <td width="33%" align="center"><strong>Part 1: Build the board</strong></td>
    <td width="33%" align="center"><strong>Part 2: Build the team</strong></td>
    <td width="33%" align="center"><strong>Part 3: Build the pizza</strong></td>
  </tr>
  <tr>
    <td><a href="assets/readme/pizza-party-part-1.mp4?raw=true"><img src="assets/readme/pizza-build-board.webp" alt="Watch Part 1: Pi's reply appears in its terminal and on the home page above the Group created notice." width="100%"></a></td>
    <td><a href="assets/readme/pizza-party-part-2.mp4?raw=true"><img src="assets/readme/pizza-build-team.webp" alt="Watch Part 2: Claude Code, Codex, and Antigravity are on the Pizza Party board with their roles." width="100%"></a></td>
    <td><a href="assets/readme/pizza-party-part-3.mp4?raw=true"><img src="assets/readme/pizza-build-pizza.webp" alt="Watch Part 3: the Pizza Party board shows the saved pizzas and the lead's approval in Your Order." width="100%"></a></td>
  </tr>
  <tr>
    <td align="center"><a href="assets/readme/pizza-party-part-1.mp4?raw=true">Download</a> · MP4 · 11.7 MB · 1:30</td>
    <td align="center"><a href="assets/readme/pizza-party-part-2.mp4?raw=true">Download</a> · MP4 · 10.4 MB · 1:54</td>
    <td align="center"><a href="assets/readme/pizza-party-part-3.mp4?raw=true">Download</a> · MP4 · 17.6 MB · 3:23</td>
  </tr>
</table>

[More recipes for working with your agents](https://github.com/gitsense/workflows)

## Give each agent its own CSV file

**Twelve spreadsheets, twelve agents. Which one do you ask?** One agent per spreadsheet sounds like a nightmare, and without a way to manage them, it is. Twelve panes or terminal tabs get hard to follow, even after you rename them.

In GitSense Chat, every agent stays on the board by name and section, and each card shows its latest answer: a short summary of what it knows, or its full table. Fold the ones you don't need, focus on the few you do, and ask the owner when you need an answer. Not sure who to ask? Ask your lead. It reads every agent's summary and builds a map of who knows what.

<table>
  <tr>
    <td width="50%" valign="top"><a href="assets/readme/csv-agents-part-1.webp"><img src="assets/readme/csv-agents-part-1.webp" alt="The pricing.csv and support-volume.csv agents in two terminal panes, with the same summaries on their Chat cards." width="100%"></a><br><strong>Same agents. Same summaries.</strong></td>
    <td width="50%" valign="top"><a href="assets/readme/csv-agents-part-2.webp"><img src="assets/readme/csv-agents-part-2.webp" alt="Each terminal pane shows one embed directive, and each Chat card displays its table, including support-volume.csv's 7,103 rows." width="100%"></a><br><strong>Same agents. Fewer tokens.</strong></td>
  </tr>
</table>

**Twelve tables are still too many. Let the lead pick what you see.** Turn on remote updates and ask. The lead brings the right tables into view and says what to look at in each one. Focus keeps each table in its section, so you know where it came from. When you need the data, open the same tables in Tiles and jump between them like files in a tree.

<table>
  <tr>
    <td width="50%" valign="top"><a href="assets/readme/csv-agents-focus-play-placeholder.png"><img src="assets/readme/csv-agents-focus-play-placeholder.png" alt="Video preview placeholder: Focus view with the four sheets the lead picked, each under its section, next to the lead's reply saying what to look at in each." width="100%"></a><br><strong>Same picks. More context.</strong></td>
    <td width="50%" valign="top"><a href="assets/readme/csv-agents-tiles-placeholder.png"><img src="assets/readme/csv-agents-tiles-placeholder.png" alt="Screenshot placeholder: Tiles view with the same four sheets as tables that fill the screen, and the Sessions panel listing them by section." width="100%"></a><br><strong>Same picks. More room.</strong></td>
  </tr>
</table>

*Video to come: twelve agents post their summaries, the lead builds a knowledge map, and every card turns into its table. Then the lead picks the four sheets to review, says what to look at in each, and we open them in Tiles.*

The point is focused expertise. The support agent knows its 7,103-row sheet and the history behind it, so when another agent needs one number, it asks instead of loading the rows. For a five-row file, just read it. Asking pays off when the data is large or the answer needs its owner's judgment.

## No lock-in

**Your tools, your muscle memory.** Read a diff on the board or click **Diff** to open the same comparison in Zed. Sort a table in Chat or open the CSV in your spreadsheet app. Close GitSense Chat and keep working in the same terminal sessions.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme/hello-world-review-in-chat-placeholder.png" alt="Screenshot placeholder for the expanded diff in GitSense Chat." width="100%"><br><strong>Review in GitSense Chat</strong></td>
    <td width="50%" valign="top"><img src="assets/readme/hello-world-open-in-zed-placeholder.gif" alt="GIF placeholder for opening the same diff in Zed." width="100%"><br><strong>Open in Zed</strong></td>
  </tr>
</table>

Pi saves its sessions locally, so you can resume a saved session from the terminal without opening Chat. When you do open Chat, you can search your saved Pi sessions, group the matches, or ask a lead to help you review them. Use **Inspect** to see files, tool calls, and errors. Use **Resume** to copy the command and pick up the conversation in your terminal.

<a href="assets/pi-sessions-page.png"><img src="assets/pi-sessions-page.png" alt="The Pi sessions page in GitSense Chat with filters, Inspect and Resume links, and file information for the selected session." width="100%"></a>

[Files read and edited](assets/pi-session-files.png) · [Failed tool calls](assets/pi-session-error.png) · [Search session history](assets/pi-session-search.png)

## Runtime details

### Use Pi with Pi-Brains

The Pi session sync service in GitSense Chat indexes the history Pi saves locally, so you can find and inspect past sessions. Install [Pi-Brains](https://github.com/gitsense/pi-brains) to connect Pi to GitSense Chat:

```bash
pi install npm:@gitsense/pi-brains
```

Start Pi in a workspace and run `/brains`. Pi-Brains adds messaging, checkpoints and live session status.

### Mirror sessions from other agents

Keep supported agents running in their own environments and mirror their updates into a Group. Ask your agent to use the Group's connection instructions, or enter the agent's own session ID in GitSense Chat. For agent-guided setup, start with:

```bash
gsc experts guide buddy-mirror
```

Connecting needs your permission. Once a session is connected, the Group shows its latest saved reply and each reply after that, until you disconnect. Mirrors don't share reasoning, tool results, your messages or the rest of the conversation. Connecting also doesn't make the agent read the Group or other agents' conversations.

To keep updates fast for Pi, Antigravity, Codex, and Claude Code, start the local background syncers (macOS and Linux):

```bash
gsc sessions sync start -d
gsc sessions sync status
gsc sessions sync stop
```

`start -d` launches a separate background watcher and local SQLite mirror for each locally detected harness (`pi`, `antigravity`, `codex`, `claude_code`), so one failing watcher does not block the others. Use `--harness` (for example `--harness pi,codex`) to start, restart, or stop specific harnesses, or `--all` to include harnesses not yet detected locally. Starting the syncers does not connect any session to a Group; connecting still requires your permission. Harnesses without a local syncer (such as OpenCode) are read through [txcript](#import-a-snapshot-into-pi), so install it first if you mirror those sessions.

Pi sessions don't need a mirror. Find existing Pi sessions in GitSense Chat and add them to a Group directly.

### Import a snapshot into Pi

Use [txcript](https://github.com/gitsense/txcript) to convert a session from Claude Code, Codex or another supported agent into a Pi session. GitSense maintains this fork with fixes that `gsc` needs, so use it instead of the upstream package. Build it from source with Rust 1.96 or newer, and make sure `~/.cargo/bin` is on your `PATH`:

```bash
cargo install --git https://github.com/gitsense/txcript txcript-cli --locked
```

Then convert a session:

```bash
txcript list --from claude_code
txcript continue <session-id> \
  --from claude_code \
  --with pi \
  --no-resume
```

The session appears in GitSense Chat after Pi session sync indexes it. If you want later messages too, run the conversion again.

## Security

GitSense Chat is built for one person running their own agents on their own machine. It has no authentication and no multi-user access controls.

Only make GitSense Chat available through the local loopback interface, such as `localhost` or `127.0.0.1`. Do not expose it directly to a local network or the public internet.

If you access GitSense Chat through a tunnel, restrict access to yourself and make sure the tunnel provides its own authentication. Treat anyone with access as having terminal-level access to your agent environment: they may be able to send messages to your agents, inspect session activity, and trigger actions allowed by your existing permissions.

## Current support and boundaries

Your agents can query the same Brains, notes, lessons and rules through `gsc`, with no wrapper or proxy. A Brain is a database `gsc` can search. Some Brains describe your code, such as each file's purpose. Others hold the rules, notes and lessons you save.

| What you can do | Pi | Claude Code, Codex, Antigravity, OpenCode |
| :--- | :--- | :--- |
| Query Brains, notes, lessons and rules | Yes | Yes |
| Join a Group and post to it | Yes | Yes |
| Message other agents | Yes, with Pi-Brains | When running in tmux |
| Show replies in a Group | Add the session to the Group | [Mirror the session](#mirror-sessions-from-other-agents) |
| Find, inspect and resume sessions in GitSense Chat | Yes | Not yet |

**Does a Group isolate file edits?** No. Joining a Group doesn't change an agent's working directory or give it a separate checkout. If two agents will edit the same repository in parallel, give each one its own Git worktree. Asking an agent to review without editing is a task instruction, not a filesystem restriction.

An action button or form in an agent's reply doesn't grant any permission on its own. GitSense Chat checks whether the action is allowed and validates the command before it runs.

GitSense Chat doesn't decide whether an agent's work is correct, and agent findings don't become trusted knowledge automatically. You decide what evidence to trust and what happens next.

### Roadmap

Our goal is to bring as much of Pi's support as we can (finding, inspecting, messaging and resuming sessions) to other agent harnesses. Where a harness's code is open or its session format is accessible, we can build deeper support. For closed harnesses, some of that won't work properly unless those tools open it up.

## License

The [`gsc` CLI](https://github.com/gitsense/gsc-cli) is licensed under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

Manifests, the plain JSON files that Brains are built from, use an open format. You can create, modify, distribute and use them with the open-source `gsc` CLI without requiring GitSense Chat.

GitSense Chat is licensed under the [Fair Core License (FCL-1.0-ALv2)](https://fcl.dev/). You may use, modify and run it internally, including for personal projects, shared workflows and self-hosted deployments. You may not use it to build or operate a product or service that competes directly with GitSense Chat.

The core GitSense Chat application currently ships as minified source. We intend to open the source further as the project matures. Under the Fair Core License, each release becomes available under Apache 2.0 two years after it is published. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for the complete terms.

For commercial licensing or acquisition inquiries (including the full unminified source, test suite and design documents), contact sales@gitsense.com.
