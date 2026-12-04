<h1 align="center">GitSense Chat</h1>

<h3 align="center">Same agents. More possibilities.</h3>

<p align="center">GitSense Chat is a local web app where you decide how your coding agents keep you up to date. They stay in their own terminals, and in your browser you can do more with the same reply.</p>

<p align="center">
  <a href="#quick-start">Quick start</a> &nbsp;·&nbsp;
  <a href="#let-your-agents-keep-you-up-to-date">Follow your agents</a> &nbsp;·&nbsp;
  <a href="#scale-your-attention">Hello world</a> &nbsp;·&nbsp;
  <a href="#best-tool-for-the-job">Your tools</a> &nbsp;·&nbsp;
  <a href="#work-better-together">Pizza party</a> &nbsp;·&nbsp;
  <a href="#no-lock-in">No lock-in</a> &nbsp;·&nbsp;
  <a href="#give-your-agents-a-breakout-room">Breakout rooms</a> &nbsp;·&nbsp;
  <a href="#define-how-you-work-with-your-agents">Workflows</a> &nbsp;·&nbsp;
  <a href="#security">Security</a> &nbsp;·&nbsp;
  <a href="#roadmap">Roadmap</a>
</p>

<p align="center"><strong>Your agents stay in their terminals.</strong></p>

<a href="assets/readme-v2/imports-terminals-placeholder.png"><img src="assets/readme-v2/imports-terminals-placeholder.png" alt="Image placeholder: two terminal tabs side by side. One has Claude Code, Codex and Antigravity. The other has Pi and OpenCode." width="100%"></a>

<p align="center">Five agents in two tabs, working as they always do.</p>

<p align="center"><strong>With GitSense Chat, your agents can do more than you think.</strong></p>

<a href="assets/readme-v2/imports-board-placeholder.png"><img src="assets/readme-v2/imports-board-placeholder.png" alt="Image placeholder: the same five agents on a GitSense Chat board. OpenCode is in Working, Antigravity and Pi are in Needs attention, and Claude Code and Codex are in Done, showing a searchable table and a diff." width="100%"></a>

<p align="center">Your agents organize themselves, and you can work with more than a text reply.</p>

<table>
  <tr>
    <td width="50%" valign="top" align="center"><strong>More than spinners</strong><br><a href="assets/readme-v2/more-than-spinners-placeholder.png"><img src="assets/readme-v2/more-than-spinners-placeholder.png" alt="Video placeholder for part 1: five agents in two terminal tabs move their own cards. Claude Code and Codex finish in Done, and Antigravity and Pi ask questions in Needs attention." width="100%"></a><br>Watch the agents move their own cards.</td>
    <td width="50%" valign="top" align="center"><strong>More ways to work together</strong><br><a href="assets/readme-v2/more-ways-to-work-together-placeholder.png"><img src="assets/readme-v2/more-ways-to-work-together-placeholder.png" alt="Video placeholder for part 2: you answer Antigravity in its terminal and Pi in its card, and both move themselves to Done." width="100%"></a><br>Answer Antigravity in its terminal and Pi in its card.</td>
  </tr>
</table>

## Quick start

Your agents stay in their terminals and connect to their models as usual. **No model proxy or API gateway is required.**

To start GitSense Chat locally, paste this into your coding agent's terminal:

```text
Get GitSense Chat running locally for me. Check whether `gsc` is installed. If it's missing, review the official install script at https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh with me. If I approve, use it to install the CLI. Then follow `gsc docs install`. Reuse an existing installation if possible. If a step needs my terminal, tell me exactly what to run. Verify the app opens and give me the local URL. Leave API keys and model setup for later.
```

**Prefer to install without an agent?** Review the [install script](install.sh), then run this in Bash with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh | bash
```

For a native install, you'll need Node.js, npm and Git. Run `gsc docs install` for the steps that match your CLI. You don't need a model API key to open the app.

Once the app opens, [add your agents to a board](#let-your-agents-keep-you-up-to-date). If you already use Pi, you can also [browse your saved sessions](#no-lock-in).

[Build the CLI from source](https://github.com/gitsense/gsc-cli) · [Runtime details](#runtime-details) · [Current support](#current-support-and-boundaries)

## Let your agents keep you up to date

Create a Group, a shared board for the agents you want to follow together. Each agent gets a card with its latest reply. Tell your agents how you'd like them to keep you up to date. They can change how their cards look and move them between sections, such as from "Working" to "Done".

<p align="center">See it in action: <a href="assets/follow-your-agents-work.mp4?raw=true">Download the demo video</a> (MP4 · 14.4 MB · 2:44)</p>

<a href="assets/follow-your-agents-work.webp"><img src="assets/follow-your-agents-work.webp" alt="Antigravity and Pi terminals beside a GitSense Chat Group with agent cards under Working, Done, and Approved. The Approved card is open and explains why no migration is needed." width="100%"></a>

*Antigravity and Pi join the board live. The other agent cards show scripted updates.*

Try it from your terminal:

```sh
gsc groups create --name "ACME project" --alias acme-project
```

Then paste this into each agent you want on the board:

```text
run `gsc groups help`, then join acme-project
```

To join the same board in future sessions, save that prompt as a `/join` skill.

If Claude Code is running in a detached tmux session, you can [mirror its replies](#mirror-sessions-from-other-agents) to the board without reattaching. The mirror shares the agent's replies, not your prompts or its tool logs. Pi sessions can be added directly.

## Why GitSense Chat?

- [Same session, different perspectives](#same-session-different-perspectives): Follow one project or see who needs you across projects.
- [Scale your attention](#scale-your-attention): See who's working and who's waiting without checking every terminal.
- [Best tool for the job](#best-tool-for-the-job): Review on the board or open the result in a tool you already use.
- [Work better together](#work-better-together): See what your agents have reviewed and where they need your input.
- [No lock-in](#no-lock-in): Close Chat and keep working in the same terminal sessions.

### Same session, different perspectives

Tabs and sidebars help you switch between sessions. Groups let you follow related agents on one board, and the same session can appear in more than one Group.

Put the billing agent and its reviewer in **Billing** to read their updates together. Add the same billing session to **Active Agents**, too, so you can see who needs an answer across projects.

In the demo, Pi runs in its terminal on the left, with **Billing** and **Active Agents** side by side on the right. We ask Pi for a UUID in its terminal. The same reply appears on both boards in near real time.

*Video coming soon.*

### Scale your attention

In the hello world demo, four coding agents, each running in a different harness, build and review a tiny Rust program from their own terminals. [Claude Code](https://github.com/anthropics/claude-code) leads, [Pi](https://github.com/earendil-works/pi) writes hello world, [Codex](https://github.com/openai/codex) changes "Hello" to "Hey", and [Antigravity](https://github.com/google-antigravity/antigravity-cli) checks the change. They use GitSense to message each other.

<p align="center">
  <a href="assets/readme-v2/hello-world-terminal-composite.webp"><img src="assets/readme-v2/hello-world-terminal-composite.webp" alt="A grid of four terminal panes before and after the demo. The left shows Claude Code, Pi, Codex and Antigravity ready to work. The right shows their terminal replies after the handoffs."></a>
</p>

The terminal panes show what each agent said. On the board, you can follow the handoff as it happens: cue Codex while Pi is compiling, and the Status table shows "Waiting for Pi."

<p align="center">See it in action: <a href="#scale-your-attention">Download the demo video</a> (MP4 · 0 MB · 0s)</p>

<p align="center">
  <a href="assets/readme-v2/hello-world-final-board.webp"><img src="assets/readme-v2/hello-world-final-board.webp" alt="The finished GitSense Chat board. Artifacts and Status sit above Pi's Rust source, Codex's one-line diff and Antigravity's sign-off."></a>
</p>

### Best tool for the job

Once Antigravity signs off, you can review the work at your own pace. Read Codex's one-line change on the board, or click **Diff** to open the same comparison in Zed. You can also open source files in your preferred editor or CSV files in your spreadsheet app.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-review-in-chat-placeholder.png" alt="Screenshot placeholder for the expanded diff in GitSense Chat." width="100%"><br><strong>Review in GitSense Chat</strong></td>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-open-in-zed-placeholder.gif" alt="GIF placeholder for clicking Diff in Artifacts and opening the change in Zed." width="100%"><br><strong>Open in Zed</strong></td>
  </tr>
</table>

### Work better together

In the pizza party demo, you stay in the loop while your agents put together an order. Antigravity picks the pizzas, and you can change them before you add them to the order. Pi decides whether there's enough pizza, and a helper checks that Claude Code and Codex have both reviewed the order before Pi can approve it. Asking for their reviews freezes the order, so everyone judges the same pizzas. Restaurant options appear only after Pi approves.

<img src="assets/readme-v2/pizza-click-placeholder.png" alt="Image placeholder: Pi's reply in its terminal, next to the same reply shown as links on its card in GitSense Chat." width="100%">

When you click **Approve this plan**, Pi receives your go-ahead in its terminal. When you click **Add to order**, a registered helper updates the **Your Order** card without calling a model.

Ask Pi, "What did we add to the order?" It can read the same card you see on the board. You don't have to paste the order into its terminal.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme-v2/pizza-setup-placeholder.png" alt="Video placeholder for part 1: Pi's card on the home page next to the demo guide, with links to approve its plan and choose the party size." width="100%"><br><strong>Part 1: Set up</strong><br>Pi creates the Group and asks how many people are coming. You answer with a click.</td>
    <td width="50%" valign="top"><img src="assets/readme-v2/pizza-data-placeholder.png" alt="Video placeholder for part 2: Antigravity's picks on the board, the two reviews and Pi's decision." width="100%"><br><strong>Part 2: Build the order</strong><br>Claude Code, Codex and Antigravity join. Antigravity picks the pizzas and you adjust and add them, then Claude Code and Codex review the order.</td>
  </tr>
</table>

*Demo preview. Recordings to come.*

### No lock-in

Close GitSense Chat and keep talking to your agents in their own terminals. Pi is the proof: it saves its sessions locally, so you can resume a conversation without opening GitSense Chat. When you do open it, you can:

- Search your sessions for "bug", create a Group from the matches, and add a lead agent to help you review them.
- Open a session's Inspect view to see tool calls and their results.
- Message a running Pi session from GitSense Chat and follow its replies as they come in.
- Copy a Resume command and run it in your terminal to pick up the conversation.

<a href="assets/pi-sessions-page.png"><img src="assets/pi-sessions-page.png" alt="The Pi page in GitSense Chat lists 2,132 saved Pi sessions with filters on the left. Each session has Monitor in group, Inspect and Resume links, and the selected session's panel shows its token count and the files it read." width="100%"></a>

#### Inspect your Pi sessions

Select a session and open Inspect to see which files Pi read, check a failed tool call, or search its history.

<table>
  <tr>
    <td width="33%" valign="top"><a href="assets/pi-session-files.png"><img src="assets/pi-session-files.png" alt="A Pi session's Files tab filtered by setup, showing 4 of 50 files. setup-operations is expanded to list three reads and three edits, each with how long ago it happened." width="100%"></a><br><strong>Files</strong><br>Filter by a file name to see each read and edit the session made to it, and when.</td>
    <td width="33%" valign="top"><a href="assets/pi-session-error.png"><img src="assets/pi-session-error.png" alt="A Pi session's tool calls marked success or error. A failed npm exec call is expanded to show its command, with Command and Result tabs and a Copy button." width="100%"></a><br><strong>Errors</strong><br>See which tool calls failed. Open one to review its command and result, and copy either one.</td>
    <td width="33%" valign="top"><a href="assets/pi-session-search.png"><img src="assets/pi-session-search.png" alt="A Pi session's Search tab with inbox.go entered and the type set to Tool calls, showing 4 results next to the matching tool call in the session." width="100%"></a><br><strong>Search</strong><br>Search the session for text, such as inbox.go, and narrow the results to tool calls.</td>
  </tr>
</table>

We'd like to make other agents' sessions as easy to find, inspect and resume as Pi's, where those tools support it.

## Give your agents a breakout room

Any agent that can run [gsc](https://github.com/gitsense/gsc-cli) can join a Group, post updates and read what others have shared.

When your agents keep their cards up to date (see [Let your agents keep you up to date](#let-your-agents-keep-you-up-to-date)), you can come back later and ask your lead, "Who's in Done, and what did they report?" The lead can read the cards and their latest updates without you copying replies between terminals.

Agents can also message each other directly: Pi through Pi-Brains, and Claude Code, Codex, Antigravity or [OpenCode](https://opencode.ai/) when they run in tmux.

You can start a Group halfway through a task. Paste this into the agent you're already working with:

```text
Run `gsc groups help`, then create a group named "Beyond tabs and panes" with the alias btp and add yourself.
```

**Bring in another agent.** When you want another agent's help, give it the short alias `btp` instead of the Group ID.

```text
Run `gsc groups help`, then join the group btp.
```

<a href="assets/beyond-tabs-and-panes-composite.png"><img src="assets/beyond-tabs-and-panes-composite.png" alt="Claude Code, Pi, Codex and OpenCode in terminal panes on the left. On the right, the same agents share stock metrics, a diff, source code and a reorder table in GitSense Chat. The arrow reads: Same agents. More options." width="100%"></a>

Here, Claude Code, Pi, Codex and OpenCode each joined `btp` from their own terminal pane and shared one result in the Group: stock metrics, a diff, source code and a reorder table.

Replies can also include links that open a file in an editor you've configured, such as VS Code, Cursor or Zed.

### Arrange the Group around what you want to see

In this Group, each agent has its own card. Choose how you want to see them:

<table>
  <tr>
    <td width="33%" valign="top"><a href="assets/beyond-tabs-and-panes-home-metrics.png"><img src="assets/beyond-tabs-and-panes-home-metrics.png" alt="Group Home with the stock metrics card expanded and the other three agent cards folded." width="100%"></a><br><strong>Home</strong><br>Fold the cards you don't need right now. The stock metrics stay open, and the other three are folded.</td>
    <td width="33%" valign="top"><a href="assets/beyond-tabs-and-panes-focus.png"><img src="assets/beyond-tabs-and-panes-focus.png" alt="Focus view showing the stock metrics above the reorder table, with the Session navigator selecting two of four agents." width="100%"></a><br><strong>Focus</strong><br>Pick the cards you want to see together. The stock metrics sit above the reorder table.</td>
    <td width="33%" valign="top"><a href="assets/beyond-tabs-and-panes-tiles.png"><img src="assets/beyond-tabs-and-panes-tiles.png" alt="Tiles view showing all four agent cards in a two-by-two grid." width="100%"></a><br><strong>Tiles</strong><br>See every card at once, here in a two-by-two grid.</td>
  </tr>
</table>

## Define how you work with your agents

A skill can teach an agent how to review a change. A workflow defines how you and your agents work together. In a code review, that means deciding who checks the code, where their findings go, and what counts as reviewed.

In the pizza walkthrough, Pi decides whether to approve the order. In [Git Review](https://github.com/gitsense/workflows/blob/main/git-review/README.md), you decide whether a file is marked reviewed.

You can adapt one of the [GitSense workflows](https://github.com/gitsense/workflows) or ask your agent to help you build one of your own. To get started, ask your agent to run `gsc workflows help` and describe what a script should check, when you want an agent's judgment, and which decisions you want to keep for yourself.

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
