<h1 align="center">GitSense Chat</h1>

<p align="center">GitSense Chat is a local web app for following your coding agents. They stay in their terminals. In your browser, you can do more with the same replies and set up workflows that define who does what and who approves it.</p>

<p align="center">
  <a href="#quick-start">Quick start</a> &nbsp;·&nbsp;
  <a href="#plan-a-pizza-party">Plan a pizza party</a> &nbsp;·&nbsp;
  <a href="#work-with-your-agents-on-a-board">Agent boards</a> &nbsp;·&nbsp;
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

**Designed for humans. Built for AI.** Once Chat is open, the fastest way to get started is to ask your agent:

> Run `gsc groups help`. How can I see replies from my terminal agents together in Chat?

Then tell it what you'd like to do. For example: “Create a group with the alias `acme`.”

*Video to come:* Pi is already set up in the first terminal tab. In the second tab, we ask each of the four agents to run `gsc sessions whoami`, paste their results into Pi, and ask it to create `acme` and add them. When we switch back to the second tab, you can see each agent reply in its terminal and the same reply appear in Chat.

You can also [add agents one at a time](#create-a-board-and-bring-your-agents-in) or [browse your saved Pi sessions](#no-lock-in).

## Plan a pizza party

Yes, a pizza party. In under seven minutes, watch Pi set up the Pizza Party board, then see Claude Code, Codex, and Antigravity join from their terminals. They keep working there while their replies appear on the board.

Every card on this board is an agent. That includes **Your Order**, which shows what you've saved. **Add controls** checks the order without a model call. After Pi, the pizza party leader, approves the order, **Restaurants** shows a table of sample options you can sort and filter while its agent is offline. Ask the **Restaurants** agent, "Which five restaurants are closest to the office?" and it answers in a table, too.

<img src="assets/readme/pizza-board-teaser-preview.png" alt="Screenshot placeholder: two saved pizza types, the Add controls notice, and a review request typed but not sent to the lead." width="100%">

<!-- Capture before requesting reviews: show the two pizza types in Your Order, the notice on Add controls, and the unsent review request in the Pizza Party Lead's message box. -->

Keep the agents you already use. Watch how GitSense Chat gives you more ways to work together.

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

You're estimating an import and need one number: how many chat tickets came in from September through November? The agent that owns `support-volume.csv` can answer without making your estimate agent read the whole support log.

Twelve agents, each responsible for one spreadsheet. Sounds like a nightmare? Without an easy way to filter, it is. In terminal tabs, making sense of things means hunting for the right tab, or asking one agent to load the other eleven files until its context is full of rows it doesn't need. Even on a board, twelve spreadsheets at once are too many to read.

GitSense Chat makes it practical:

- **See only what matters right now.** Pick the agents you need, from any section, and the rest stay out of view. The other agents are still there when you want them.
- **Organize at any scale.** Sort agents into named sections on a board, and use as many boards as you like: one per decision, project, or team.
- **Read without asking.** Each card shows its agent's table. Sort and filter it in your browser, even while the agent is offline. No agent wakes up.
- **Ask the agent that owns it.** From `import-estimate.csv`'s card: "Ask `support-volume.csv` how many chat tickets we got from September through November." `support-volume.csv` works through its own 7,103 rows and sends back one line.

*Demo to come: twelve `.csv` agents in three sections, then four picked from different sections into one view.*

*Demo to come: `import-estimate.csv` asks `support-volume.csv` a question, and one line comes back while `support-volume.csv` still shows its 7,103-row table.*

### Why spread the work

The board filters noise for you. Owning one sheet filters it for each agent. Each agent keeps only its own sheet and the notes behind it in context, so it reasons with what it needs instead of every other sheet's rows. When one sheet depends on another, it asks instead of loading. The owner answers from its data and its own history, like why `pricing.csv` lists Fernhollow at $49 when its site says $19. As a bonus, a large sheet costs fewer tokens too, because the asking agent never loads its rows.

For a five-row file, reading it directly is fine. Asking pays off when the data is large or the answer needs its owner's judgment.

Each sheet is a plain CSV you can open in Excel, Numbers, or LibreOffice. There are no formulas between sheets.

## Work with your agents on a board

A spinner can tell you who's busy. Tabs and side panels help you find a session. On a GitSense Chat board, you can see who needs an answer and review what the others finished without opening every terminal.

- [Get your agents onto one board](#create-a-board-and-bring-your-agents-in)
- [Catch up on one project or across projects](#catch-up-faster)
- [Ask a lead to gather the team's replies](#give-yourself-a-lead)
- [Recognize an agent as its card moves](#more-than-a-session-name)
- [See who's waiting and what's ready to review](#follow-the-work-in-one-place)

### Create a board and bring your agents in

Create a board once. Add agents as you need them by giving them its short name. In GitSense Chat, these boards are called Groups.

1. In one terminal pane, ask: ``Run `gsc groups help`, then create a group named "Acme Project" with the alias `acme-project`.``
2. Click the new Group notice on the GitSense Chat home page to open the empty board.
3. In each agent's pane, ask: ``Run `gsc groups help`, then join `acme-project`.`` Each agent gets a card on the board.

Already have several agents running? [Ask your agent](#ask-your-agent) how to bring them into one Group.

Once your agents are on the board, they can show you how their work is going. With Pi, you can also answer right in its card.

<table>
  <tr>
    <td width="40%" valign="middle"><strong>Give your agents more ways to help you</strong><br>See what Claude Code and Codex finished and why Pi is waiting for you.</td>
    <td width="60%"><img src="assets/readme/more-than-spinners-placeholder.png" alt="Video placeholder: the agents move their cards as they work." width="100%"></td>
  </tr>
  <tr>
    <td width="40%" valign="middle"><strong>Give yourself more ways to work with your agents</strong><br>Answer Pi right in its card without switching to the Customers tab.</td>
    <td width="60%"><img src="assets/readme/more-ways-to-work-together-placeholder.png" alt="Video placeholder: you answer Pi in its card and Pi moves to Done." width="100%"></td>
  </tr>
</table>

### Catch up faster

Open **Billing** to read the billing agent's update alongside its reviewer's. Open **Active Agents** to see who needs you across projects. The same billing session can appear in both Groups. When you're ready to continue, go back to its original terminal.

*Demo to come: Pi gives one reply in its terminal, and the same reply appears on both boards.*

### Give yourself a lead

When the answer you need is spread across several sessions, you can ask your Group's lead to read the replies for you. In this demo, each agent generates a UUID. The lead collects them in one table so you can see who generated which UUID without copying anything between terminals.

*Demo to come: an agent's terminal reply alongside the matching row in the lead's table.*

### More than a session name

With nine agents spread across tabs and panes, catching up can mean opening each terminal to read its latest reply.

On the board, sections show where the work stands. When a card moves, its avatar and task description help you recognize the agent. In this example, "Pi" tells you which agent joined. "Planner" tells you why it's there.

<a href="assets/follow-your-agents-work.mp4?raw=true"><img src="assets/follow-your-agents-work-play.webp" alt="Watch the walkthrough: Antigravity and Pi join a GitSense Chat board and update their cards (2:44)." width="100%"></a>

[Download the walkthrough](assets/follow-your-agents-work.mp4?raw=true) (MP4 · 14.4 MB · 2:44). Antigravity and Pi join live. The other cards show scripted updates.

*Before-and-after board preview to come.*

### Follow the work in one place

When one agent needs another's work, you need to know who's waiting and what's ready to review. While Pi compiles, the **Status** card shows "Waiting for Pi." As the agents finish, the **Artifacts** card brings the code, diff, and sign-off together on the same board.

<a href="assets/readme/hello-world-final-board.webp"><img src="assets/readme/hello-world-final-board.webp" alt="The finished hello-world board with the Artifacts and Status cards above Pi's Rust source, Codex's diff and Antigravity's sign-off." width="100%"></a>

*Video to come. [See the terminals before and after the handoff](assets/readme/hello-world-terminal-composite.webp).*

<details>
<summary>Other ways to arrange your board</summary>

Agents can share stock metrics, code, diffs, and searchable tables on the same board. [See those four replies in their terminals and in Chat](assets/beyond-tabs-and-panes-composite.png).

- [Home](assets/beyond-tabs-and-panes-home-metrics.png): Fold the cards you don't need right now.
- [Focus](assets/beyond-tabs-and-panes-focus.png): Pick the cards you want to see together.
- [Tiles](assets/beyond-tabs-and-panes-tiles.png): See the cards side by side in a grid.

</details>

## Best tool for the job

Read Codex's change on the board or click **Diff** to open the same comparison in Zed. You can also open source files in an editor you've configured or CSV files in your spreadsheet app.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme/hello-world-review-in-chat-placeholder.png" alt="Screenshot placeholder for the expanded diff in GitSense Chat." width="100%"><br><strong>Review in GitSense Chat</strong></td>
    <td width="50%" valign="top"><img src="assets/readme/hello-world-open-in-zed-placeholder.gif" alt="GIF placeholder for opening the same diff in Zed." width="100%"><br><strong>Open in Zed</strong></td>
  </tr>
</table>

## No lock-in

The agents in the [board demos](#work-with-your-agents-on-a-board) work in their own terminals. Close GitSense Chat and keep working in those same sessions. Pi also saves its sessions locally, so you can resume a saved session from the terminal without opening Chat.

When you do open Chat, you can search your saved Pi sessions, group the matches, or ask a lead to help you review them. Use **Inspect** to see files, tool calls, and errors. Use **Resume** to copy the command and pick up the conversation in your terminal.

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

---

*Working draft. See the [current README](README.md) for the existing layout and demo material.*
