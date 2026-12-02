<h1 align="center">GitSense Chat</h1>

<h3 align="center">Same agents. More possibilities.</h3>

<p align="center">GitSense Chat is a local web app that gives your coding agents a breakout room. They stay in their own terminals, but in your browser the same reply can be more than text.</p>

<p align="center">
  <a href="#follow-your-agents-work">Follow your agents</a> &nbsp;·&nbsp;
  <a href="#quick-start">Quick start</a> &nbsp;·&nbsp;
  <a href="#build-hello-world-together">Hello world</a> &nbsp;·&nbsp;
  <a href="#plan-a-pizza-party-with-your-agents">Pizza party</a> &nbsp;·&nbsp;
  <a href="#beyond-review-this-code">Git Review</a> &nbsp;·&nbsp;
  <a href="#no-lock-in-pi-is-the-proof">No lock-in</a> &nbsp;·&nbsp;
  <a href="#give-your-agents-a-breakout-room">Breakout rooms</a> &nbsp;·&nbsp;
  <a href="#define-how-you-work-with-your-agents">Workflows</a> &nbsp;·&nbsp;
  <a href="#security">Security</a> &nbsp;·&nbsp;
  <a href="#roadmap">Roadmap</a>
</p>

<a href="assets/readme-hero-callout.webp"><img src="assets/readme-hero-callout.webp" alt="Claude Code's terminal reply beside the searchable inventory table it displays in GitSense Chat. An arrow from the terminal to Chat reads: Same agent. Same reply." width="100%"></a>

## Follow your agents' work

Four terminals fit on one screen in a 2x2 grid. Add a fifth and you start switching between tabs. A spinner in a side panel tells you who is busy or stopped, but not where the work stands, and a progress line like "3 of 5 files reviewed" scrolls off the terminal on the next turn.

GitSense Chat gives you and your agents a shared board called a Group to keep that line in place. If you ask, an agent can join a Group, update its card as it works and move the card when its state changes. Fold the cards to see where things stand, and open one to read the details. Your agents can read the same board.

The video starts where the image does: a new Pi session in a terminal on the left, and on the right a Group with seven other sessions, like you'd have with agents running in seven terminals. Their updates are scripted for the demo. With one line, Pi joins the Group. You then ask it to make the card its own, and when you approve its plan from the card, it moves itself to Approved.

<a href="assets/follow-your-agents-work.webp"><img src="assets/follow-your-agents-work.webp" alt="A Pi terminal beside a GitSense Chat Group with agent cards under Working, Done, and Approved. The Approved card is open and explains why no migration is needed." width="100%"></a>

*The Group shows who's working, who's done, and why the migration review was approved.*

Your agents keep running in their own terminals and connect to their models as usual, with no model proxy or API gateway. To add one to the board, start GitSense Chat ([Quick start](#quick-start)), then paste this prompt into the agent, or save it as a `/join` skill to reuse at the start of every session:

```text
Run `gsc groups help`, then join the group with the alias acme-project, or create it if it doesn't exist yet. Give your card a title and avatar I'll recognize, update its description after each step with where you're at, and move it to Done when you finish.
```

## Quick start

Paste this into your coding agent's terminal:

```text
Get GitSense Chat running locally for me. Check whether `gsc` is installed. If it's missing, review the official install script at https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh with me. If I approve, use it to install the CLI. Then follow `gsc docs install`. Reuse an existing installation if possible. If a step needs my terminal, tell me exactly what to run. Verify the app opens and give me the local URL. Leave API keys and model setup for later.
```

**Prefer to install without an agent?** Review the [install script](install.sh), then run this in Bash with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh | bash
```

For a native install, you'll need Node.js, npm and Git. Run `gsc docs install` for the steps that match your CLI. You don't need a model API key to open the app.

Once the app opens, try [creating your first Group](#give-your-agents-a-breakout-room). If you already use Pi, you can also [browse your saved sessions](#no-lock-in-pi-is-the-proof).

[Build the CLI from source](https://github.com/gitsense/gsc-cli) · [Runtime details](#runtime-details) · [Current support](#current-support-and-boundaries)

## Why GitSense Chat?

How you run your agents doesn't change. In the inventory image at the top, Claude Code replies with a `gsc-embed` that points to the inventory. You can search the table in GitSense Chat and keep talking to Claude Code in the same terminal.

Each agent you connect to a Group gets a card that shows its latest reply, so if Claude Code is running in a detached tmux session, you can see what it last said without reattaching.

| [Hello world](#build-hello-world-together) | [Pizza party](#plan-a-pizza-party-with-your-agents) | [Git Review](#beyond-review-this-code) |
|---|---|---|
| Check a box to give Claude Code the next step. | See who has reviewed the order before Pi can approve it. | Compare findings beside the diff while you keep talking to Claude Code in its terminal. |

## Build hello world, together

Every demo needs a hello world. This walkthrough takes four coding agents and you, because the handoffs are the point.

You set the pace. Each box you check in the demo's checklist sends Claude Code the next step, and Claude Code tells [Pi](https://github.com/earendil-works/pi), Codex or [Antigravity](https://antigravity.google/) what to do. Pi writes `hello.rs`, Codex copies it to `hey.rs` and changes Hello to Hey, and Antigravity signs off. Each agent updates the same Status table, and one Artifacts card shows the code, diff and sign-off.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-triggers-placeholder.png" alt="Video placeholder: ticking a box in the Demo guide runs a hook and mails Claude Code outside the Group." width="100%"><br><strong>Tick to trigger</strong><br>Checking a box runs a hook that sends Claude Code the next step in its own terminal.</td>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-handoff-placeholder.png" alt="Video placeholder: Pi writes hello.rs, Codex updates it, Antigravity signs off, and Zed opens the diff." width="100%"><br><strong>Chained handoffs</strong><br>Each agent updates the shared Status table and Artifacts card. In this walkthrough, clicking Diff opens Zed.</td>
  </tr>
</table>

*Demo preview. Recordings to come.*

To set up your own guide, ask your agent to run `gsc sessions hooks --help`. It will propose a hook program. The program runs as you, so review it before you turn it on.

## Plan a pizza party with your agents

Yes, a pizza party. You already know what goes into an order, so it's easy to see which rules a program should check.

In this walkthrough, Antigravity picks the pizzas, and you can change them before you add them to the order. Pi decides whether there's enough pizza, and a helper checks that Claude Code and Codex have both reviewed the order before Pi can approve it. Asking for their reviews freezes the order, so everyone judges the same pizzas. Restaurant options appear only after Pi approves.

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

## Beyond "review this code"

Reviewing code with your agent is nothing new. After it replies, though, you're often scrolling back to find a comment, opening the diff to check it, or explaining the change again to get another opinion.

[Git Review](https://github.com/gitsense/workflows/blob/main/git-review/README.md) is a GitSense Chat workflow in development. It keeps reviewers' findings together by file so you can check them against the diff and ask for another opinion. In the walkthrough, you start it from your agent's terminal:

```text
Run `gsc workflows help`, then start a Git Review workflow for my latest commit. I'll bring in other reviewers as we go.
```

In the demo, you keep talking to Claude Code in its terminal while you use the board to check what the reviewers found.

<img src="assets/readme-v2/git-review-video-placeholder.png" alt="Git Review demo video placeholder." width="100%">

*Video coming soon.*

## No lock-in. Pi is the proof.

Your Pi sessions stay in Pi and keep running in your terminal. They're saved locally, so you can resume them without opening GitSense Chat. In GitSense Chat, you can:

- Search your sessions for "bug", create a Group from the matches, and add a lead agent to help you review them.
- Open a session's Inspect view to see tool calls and their results.
- Message a running Pi session from GitSense Chat and follow its replies as they come in.
- Copy a Resume command and run it in your terminal to pick up the conversation.

<a href="assets/pi-sessions-page.png"><img src="assets/pi-sessions-page.png" alt="The Pi page in GitSense Chat lists 2,132 saved Pi sessions with filters on the left. Each session has Monitor in group, Inspect and Resume links, and the selected session's panel shows its token count and the files it read." width="100%"></a>

### Inspect your Pi sessions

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

When your agents keep their cards up to date (see [Follow your agents' work](#follow-your-agents-work)), you can come back later and ask your lead, "Who's in Done, and what did they report?" The lead can read the cards and their latest updates without you copying replies between terminals.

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

In the pizza walkthrough, Pi decides whether to approve the order. In Git Review, you decide whether a file is marked reviewed.

You can adapt one of the [GitSense workflows](https://github.com/gitsense/workflows) or ask your agent to help you build one of your own. To get started, ask your agent to run `gsc workflows help` and describe what a script should check, when you want an agent's judgment, and which decisions you want to keep for yourself.

## Runtime details

### Use Pi with Pi-Brains

The Pi session sync service in GitSense Chat indexes the history Pi saves locally, so you can find and inspect past sessions. Install [Pi-Brains](https://github.com/gitsense/pi-brains) to connect Pi to GitSense Chat:

```bash
pi install npm:@gitsense/pi-brains
```

Start Pi in a workspace and run `/brains`. Pi-Brains adds messaging, checkpoints and live session status.

### Mirror sessions from other agents

Keep supported agents running in their own environments and mirror their updates into a Group. Mirrors read sessions through [txcript](#import-a-snapshot-into-pi), so install it first. Ask your agent to use the Group's connection instructions, or enter the agent's own session ID in GitSense Chat. For agent-guided setup, start with:

```bash
gsc experts guide buddy-mirror
```

Connecting needs your permission. Once a session is connected, the Group shows its latest saved reply and each reply after that, until you disconnect. Mirrors don't share reasoning, tool results, your messages or the rest of the conversation. Connecting also doesn't make the agent read the Group or other agents' conversations.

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
