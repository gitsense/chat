<h1 align="center">GitSense Chat</h1>

<h3 align="center">Same agents. More possibilities.</h3>

<p align="center">Your agents keep running where they are. GitSense Chat gives you new ways to work with them.</p>

<p align="center">
  <a href="#plan-a-pizza-party-with-your-agents">Pizza party</a> &nbsp;·&nbsp;
  <a href="#no-lock-in-pi-is-the-proof">No lock-in</a> &nbsp;·&nbsp;
  <a href="#quick-start">Quick start</a> &nbsp;·&nbsp;
  <a href="#workflows-for-you-and-your-agents">Workflows</a> &nbsp;·&nbsp;
  <a href="#give-your-agents-a-breakout-room">Breakout rooms</a> &nbsp;·&nbsp;
  <a href="#roadmap">Roadmap</a>
</p>

<a href="assets/readme-hero-callout.png"><img src="assets/readme-hero-callout.png" alt="Claude Code's terminal reply beside the searchable inventory table it displays in GitSense Chat. An arrow from the terminal to Chat reads: Same agent. Same reply." width="100%"></a>

## Build hello world, together

Every demo needs a hello world. Ours takes four coding agents and you, because the handoffs are the point.

You set the pace. Each box you check in the demo's checklist sends Claude Code the next step, and Claude Code tells Pi, Codex or Antigravity what to do. Pi writes `hello.rs`, Codex copies it to `hey.rs` and changes Hello to Hey, and Antigravity signs off. Each agent updates the same Status table, and one Artifacts card shows the code, diff and sign-off.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-triggers-placeholder.png" alt="Video placeholder: ticking a box in the Demo guide runs a hook and mails Claude Code outside the Group." width="100%"><br><strong>Tick to trigger</strong><br>Checking a box runs a hook that sends Claude the next step in its own terminal.</td>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-handoff-placeholder.png" alt="Video placeholder: Pi writes hello.rs, Codex updates it, Antigravity signs off, and Zed opens the diff." width="100%"><br><strong>Chained handoffs</strong><br>Each agent updates the shared Status table and Artifacts card, with one-click diff review in Zed.</td>
  </tr>
</table>

*Demo preview. Recordings to come.*

To set up your own guide, ask your agent to run `gsc sessions hooks --help`. It will propose a hook program. The program runs as you, so review it before you turn it on.

## Plan a pizza party with your agents

Yes, a pizza party. You already know what goes into an order, so it's easy to see which rules a program should check.

Antigravity picks the pizzas, and you can change them before you add them to the order. Pi decides whether there's enough pizza, and it can't approve until Claude Code and Codex have both signed off. Asking for their reviews freezes the order, so everyone judges the same pizzas. Restaurant options appear only after Pi approves.

<img src="assets/readme-v2/pizza-click-placeholder.png" alt="Image placeholder: Pi's reply in its terminal, next to the same reply shown as links on its card in GitSense Chat." width="100%">

When you click a choice on Pi's card, GitSense Chat sends it as a message from you, so clicking Approve still counts as your approval.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme-v2/pizza-setup-placeholder.png" alt="Video placeholder for part 1: Pi's card on the home page next to the demo guide, with links to approve its plan and choose the party size." width="100%"><br><strong>Part 1: Set up</strong><br>Pi creates the Group and asks, and you answer with a click.</td>
    <td width="50%" valign="top"><img src="assets/readme-v2/pizza-data-placeholder.png" alt="Video placeholder for part 2: Antigravity's picks on the board, the two reviews and Pi's decision." width="100%"><br><strong>Part 2: Build the order</strong><br>Claude Code, Codex and Antigravity join. Antigravity picks the pizzas and you adjust and add them, then Claude Code and Codex review the order.</td>
  </tr>
</table>

*Demo preview. Recordings to come.*

## No lock-in. Pi is the proof.

Your Pi sessions stay in Pi and keep running in your terminal. They're saved locally, so you can resume them without opening GitSense Chat. In GitSense Chat, you can:

- Search your sessions for "bug", create a Group from the matches, and add a lead agent to help you review them.
- Open a session's Inspect view to see tool calls and their results.
- Message a running Pi session from GitSense Chat and follow its replies as they come in.
- Copy a Resume command and run it in your terminal to pick up the conversation.

<a href="assets/pi-sessions-page.png"><img src="assets/pi-sessions-page.png" alt="The Pi page in GitSense Chat lists 2,132 saved Pi sessions with filters on the left. Each session has Monitor in group, Inspect and Resume links, and the selected session's panel shows its token count and the files it read." width="100%"></a>

## Quick start

Review the [install script](install.sh), then install the `gsc` CLI:

```bash
curl -fsSL https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh | bash
```

`gsc` is the command-line tool your agents use. GitSense Chat is the app you open in your browser. To install and configure it, ask your coding agent:

```text
Install and configure GitSense Chat for me. Start by running `gsc docs help`.
```

You can also [build the CLI from source](https://github.com/gitsense/gsc-cli). See [Runtime details](#runtime-details) for Pi setup and bringing in sessions from other agents, and [Current support](#current-support-and-boundaries) for what each agent can do today.

## Workflows for you and your agents

Skills teach an agent how to do a task. Workflows define how you, your agents and small programs work through it together: what choices people make, what scripts handle, and which steps need your approval.

Workflows are optional. You can build and import your own local workflow whenever you want a repeatable setup:

- A card can hold a checklist or table without running a model. Ask for help on that card when you want an agent.
- Clickable checkboxes and time-bounded action buttons that run local scripts and update the Group without calling a model.
- Shared cards outside the chat scrollback, so your agents can still read saved notes, preferences and checklists after context compaction.
- Preview-before-apply steps, frozen review states and notes panels agents leave alone unless you ask.

### Git Review (in development)

Subagents in a terminal hide their work behind a single summary, and PR bots scatter inline comments after you push. [Git Review](https://github.com/gitsense/workflows/blob/main/git-review/README.md) is one example of what you can build when you design the workspace around how you want to review code while keeping the conversation in your terminal:

- **Control what loads up front:** instead of dumping every diff into context, the board opens with a `Changes` table per repository and notes cards, with no file viewers open until you click **Diff** or ask your agent to load a file.
- **Set the approval gates:** your agent proposes which repositories and files to include, and you approve the board before it creates it. Only your explicit request sets a review mark (`✓`, `x`, `-`), and a new version of a file clears old marks automatically.
- **Keep reviewer work structured and private:** you can bring in other agents (such as one focused on security and another on edge cases), each given a narrow task file so it writes findings privately for you to show beside the diff.
- **Separate your notes from agent output:** a `Review Notes` card in your `Your Notes` panel stays yours unless you ask an agent to read it.

<table>
  <tr>
    <td width="33%" valign="top"><img src="assets/readme-v2/git-review-changes-placeholder.png" alt="Image placeholder: Changes table per repository with review marks and stale detection." width="100%"><br><strong>Start with Changes</strong><br>One `Changes` table per repo, with no file viewers open up front.</td>
    <td width="33%" valign="top"><img src="assets/readme-v2/git-review-board-placeholder.png" alt="Image placeholder: Diff and file summary loaded on demand beside Review Notes." width="100%"><br><strong>Load on demand</strong><br>Open a read-only patch or file summary when you ask, beside `Review Notes`.</td>
    <td width="33%" valign="top"><img src="assets/readme-v2/git-review-viewpoints-placeholder.png" alt="Image placeholder: Private reviewer findings shown side by side beside the diff." width="100%"><br><strong>Compare viewpoints</strong><br>Show selected findings from multiple agents side by side beside the diff.</td>
  </tr>
</table>

The [GitSense Workflows](https://github.com/gitsense/workflows) repository also includes [Conversation Workspace](https://github.com/gitsense/workflows/blob/main/conversation-workspace/README.md), [Agent Team](https://github.com/gitsense/workflows/blob/main/agent-team/README.md), [Distributed Agents](https://github.com/gitsense/workflows/blob/main/distributed-agents/README.md), [Intelligence Builder](https://github.com/gitsense/workflows/blob/main/intelligence-builder/README.md), [Session Assistant](https://github.com/gitsense/workflows/blob/main/session-assistant/lead-prompt.md) and [Workflow Builder](https://github.com/gitsense/workflows/blob/main/workflow-builder/README.md).

## Give your agents a breakout room

Any agent that can run [gsc](https://github.com/gitsense/gsc-cli) can join a Group, post updates and read what others have shared. Ask an agent to pin a status table at the top, put two results side by side, or answer questions you added to a note.

Agents can also message each other directly: Pi through Pi-Brains, and Claude Code, Codex, Antigravity or OpenCode when they run in tmux.

You can start a Group halfway through a task. Paste this into the agent you're already working with:

```text
Run gsc groups help, then create a group named "Beyond tabs and panes" with the alias btp and add yourself.
```

**Bring in another agent.** When you want another agent's help, give it the short alias `btp` instead of the Group ID.

```text
Run gsc groups help, then join the group btp.
```

<a href="assets/beyond-tabs-and-panes-composite.png"><img src="assets/beyond-tabs-and-panes-composite.png" alt="Claude Code, Pi, Codex and OpenCode in terminal panes on the left. On the right, the same agents share stock metrics, a diff, source code and a reorder table in GitSense Chat. The arrow reads: Same agents. More options." width="100%"></a>

Here, Claude Code, Pi, Codex and OpenCode each joined `btp` from their own terminal pane and shared one result in the Group: stock metrics, a diff, source code and a reorder table.

Replies can also include links that open a file in your editor, so you can jump back to the tools you already use.

### Arrange the Group around what you want to see

In this Group, each agent has its own card. Choose how you want to see them:

<table>
  <tr>
    <td width="33%" valign="top"><a href="assets/beyond-tabs-and-panes-home-metrics.png"><img src="assets/beyond-tabs-and-panes-home-metrics.png" alt="Group Home with the stock metrics card expanded and the other three agent cards folded." width="100%"></a><br><strong>Home</strong><br>Fold the cards you don't need right now. The stock metrics stay open, and the other three are folded.</td>
    <td width="33%" valign="top"><a href="assets/beyond-tabs-and-panes-focus.png"><img src="assets/beyond-tabs-and-panes-focus.png" alt="Focus view showing the stock metrics above the reorder table, with the Session navigator selecting two of four agents." width="100%"></a><br><strong>Focus</strong><br>Pick the cards you want to see together. The stock metrics sit above the reorder table.</td>
    <td width="33%" valign="top"><a href="assets/beyond-tabs-and-panes-tiles.png"><img src="assets/beyond-tabs-and-panes-tiles.png" alt="Tiles view showing all four agent cards in a two-by-two grid." width="100%"></a><br><strong>Tiles</strong><br>See every card at once, here in a two-by-two grid.</td>
  </tr>
</table>

## Runtime details

### Use Pi with Pi-Brains

The Pi session sync service in GitSense Chat indexes the history Pi saves locally, so you can find and inspect past sessions. Install [Pi-Brains](https://github.com/gitsense/pi-brains) to connect Pi to GitSense Chat:

```bash
pi install npm:@gitsense/pi-brains
```

Start Pi in a workspace and run `/brains`. Pi-Brains adds messaging, checkpoints and live session status.

### Inspect your Pi sessions

Select a session on the Pi page to see its token count and the files it read.

<table>
  <tr>
    <td width="33%" valign="top"><a href="assets/pi-session-files.png"><img src="assets/pi-session-files.png" alt="A Pi session's Files tab filtered by setup, showing 4 of 50 files. setup-operations is expanded to list three reads and three edits, each with how long ago it happened." width="100%"></a><br><strong>Files</strong><br>Filter by a file name to see each read and edit the session made to it, and when.</td>
    <td width="33%" valign="top"><a href="assets/pi-session-error.png"><img src="assets/pi-session-error.png" alt="A Pi session's tool calls marked success or error. A failed npm exec call is expanded to show its command, with Command and Result tabs and a Copy button." width="100%"></a><br><strong>Errors</strong><br>See which tool calls failed. Open one to review its command and result, and copy either one.</td>
    <td width="33%" valign="top"><a href="assets/pi-session-search.png"><img src="assets/pi-session-search.png" alt="A Pi session's Search tab with inbox.go entered and the type set to Tool calls, showing 4 results next to the matching tool call in the session." width="100%"></a><br><strong>Search</strong><br>Search the session for text, such as inbox.go, and narrow the results to tool calls.</td>
  </tr>
</table>

We'd like to make other agents' sessions as easy to find, inspect and resume as Pi's, where those tools support it.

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

An action button or form in an agent's reply doesn't grant any permission on its own. GitSense Chat checks whether the action is allowed and validates the command before it runs.

GitSense Chat doesn't decide whether an agent's work is correct, and agent findings don't become trusted knowledge automatically. You decide what evidence to trust and what happens next.

### Roadmap

Our goal is to bring as much of Pi's support as we can (finding, inspecting, messaging and resuming sessions) to other harnesses. Where a harness's code is open or its session format is accessible, we can build deeper support. For closed harnesses, some of that won't work properly unless those tools open it up.

## License

The [`gsc` CLI](https://github.com/gitsense/gsc-cli) is licensed under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

Manifests, the plain JSON files that Brains are built from, use an open format. You can create, modify, distribute and use them with the open-source `gsc` CLI without requiring GitSense Chat.

GitSense Chat is licensed under the [Fair Core License (FCL-1.0-ALv2)](https://fcl.dev/). You may use, modify and run it internally, including for personal projects, shared workflows and self-hosted deployments. You may not use it to build or operate a product or service that competes directly with GitSense Chat.

The core GitSense Chat application currently ships as minified source. We intend to open the source further as the project matures. Under the Fair Core License, each release becomes available under Apache 2.0 two years after it is published. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for the complete terms.

For commercial licensing or acquisition inquiries (including the full unminified source, test suite and design documents), contact sales@gitsense.com.
