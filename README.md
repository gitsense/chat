<h1 align="center">GitSense Chat</h1>

<h3 align="center">Same agents. More possibilities.</h3>

<p align="center">
  <a href="#no-lock-in-pi-is-the-proof">Pi sessions</a> &nbsp;·&nbsp;
  <a href="#quick-start">Quick start</a> &nbsp;·&nbsp;
  <a href="#any-agent-that-can-run-gsc-can-contribute">Work together</a> &nbsp;·&nbsp;
  <a href="#workflows">Workflows</a> &nbsp;·&nbsp;
  <a href="#try-it-with-your-own-agents">Try it</a> &nbsp;·&nbsp;
  <a href="#current-support-and-boundaries">What works today</a>
</p>

<p align="center">Your agents keep running where they are. GitSense Chat lets you do more with them than a terminal can.</p>

<a href="assets/readme-hero-callout.png"><img src="assets/readme-hero-callout.png" alt="Claude Code's terminal reply beside the searchable inventory table it displays in GitSense Chat. An arrow from the terminal to Chat reads: Same agent. Same reply." width="100%"></a>

## Build hello world, together

Claude Code leads Pi, Codex and Antigravity by sending them instructions from outside their Group in GitSense Chat. Each tick in the Demo guide sends Claude the next step. Pi writes `hello.rs`, Codex copies it to `hey.rs` and changes Hello to Hey, and Antigravity signs off. Each one updates the same Status table, and the code, diff and sign-off land on one Artifacts card.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-triggers-placeholder.png" alt="Video placeholder: ticking a box in the Demo guide fires a hook and mails Claude Code outside the Group." width="100%"><br><strong>Tick to trigger</strong><br>Each checked box fires a hook that sends Claude the next step in its own terminal.</td>
    <td width="50%" valign="top"><img src="assets/readme-v2/hello-world-handoff-placeholder.png" alt="Video placeholder: Pi writes hello.rs, Codex updates it, Antigravity signs off, and Zed opens the diff." width="100%"><br><strong>Chained handoffs</strong><br>Each agent updates the shared Status table and Artifacts card, with one-click diff review in Zed.</td>
  </tr>
</table>

*Demo preview. Recordings to come.*

To set up your own guide, ask your agent to run `gsc sessions hooks --help`. It will propose a hook program. The program runs as you, so review it before you turn it on.

## Plan a pizza party with your agents

In this demo, agents make judgment calls while a program checks the rules. Pizza makes the split easy to see because you already know what goes into an order.

**Part 1: Set up.** Pi starts by adding its own card to a pinned Group next to the demo guide. Instead of typing confirmations or working through terminal menus, you answer Pi by clicking buttons on its card ("Approve this plan." or "Plan for 12 adults."). Each click lands as your own message, so it still counts as your approval. Claude Code, Codex and Antigravity then join from their own terminals, keeping each agent in its own harness and subscription.

**Part 2: Build the order.** You pick the first pizza and plan the second with Antigravity. Pi freezes the order for Claude Code and Codex to review. The program blocks approval if either reviewer hasn't replied or the order differs from the version they reviewed. Whether there's enough pizza is Pi's call, and restaurant options appear only if Pi approves.

<table>
  <tr>
    <td width="50%" valign="top"><img src="assets/readme-v2/pizza-setup-placeholder.png" alt="Video placeholder for part 1: Pi's card on the home page next to the demo guide, with buttons to approve its plan and choose the party size." width="100%"><br><strong>Part 1: Set up</strong><br>Pi asks, you click, and your agents join from their terminals.</td>
    <td width="50%" valign="top"><img src="assets/readme-v2/pizza-data-placeholder.png" alt="Video placeholder for part 2: the restaurant options shown after Pi approves the order." width="100%"><br><strong>Part 2: Build the order</strong><br>You and Antigravity pick the pizzas, and Pi approves after both reviews.</td>
  </tr>
</table>

*Demo preview. Recordings to come.*

The same split works for code reviews or releases where a script checks who has to sign off before anything moves forward.

## No lock-in. Pi is the proof.

Your Pi sessions stay in Pi and keep running in your terminal. They're saved locally, so you can resume them without opening GitSense Chat. Reach for GitSense Chat when you want to:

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

## Any agent that can run `gsc` can contribute

GitSense Chat adds Groups: shared rooms where you and your agents can post updates and read what others have shared. Any agent that can run [gsc](https://github.com/gitsense/gsc-cli) can join a Group. Ask an agent to pin a status table at the top, and the Group updates while you keep talking to the agent. You can put two results side by side, or add questions to a note and ask an agent to answer them.

Agents can also message each other directly: Pi through Pi-Brains, and Claude Code, Codex, Antigravity or OpenCode when they run in tmux.

In this code review demo, you bring together Claude Code, Codex and Pi. Claude Code asks the other two to review the same change independently. They post progress updates to the Group and write up their findings privately, and Claude Code checks the findings before adding them to the Group. You compare the findings with the diff and decide whether the file needs changes. Like the pizza party, this demo uses a [workflow](https://github.com/gitsense/workflows/blob/main/workflow-builder/README.md) to tell the agents who does what and when to ask for your input.

*Demo in development.*

## Workflows

Skills teach an agent how to do a task. Workflows define how you, your agents and small programs work through it together: what choices people make, what scripts handle, and where the work waits for your approval.

Workflows are optional. GitSense Chat works without one, and you can build and import your own local workflows when you want a repeatable setup. A workflow can combine:

- Passive display cards that hold saved notes, checklists or tables without running a model, and wake up as a live agent only when you ask for help on that card.
- Clickable checkboxes and time-bounded action buttons that run local scripts and update the Group without waking an LLM.
- Shared cards outside the chat scrollback, so saved notes, preferences and checklists survive context compaction and stay readable to your agents.
- Preview-before-apply steps, frozen review states and notes panels agents leave alone unless you ask.

The [GitSense Workflows](https://github.com/gitsense/workflows) repository includes starting points you can run or adapt, including [Conversation Workspace](https://github.com/gitsense/workflows/blob/main/conversation-workspace/README.md), [Agent Team](https://github.com/gitsense/workflows/blob/main/agent-team/README.md), [Distributed Agents](https://github.com/gitsense/workflows/blob/main/distributed-agents/README.md), [Intelligence Builder](https://github.com/gitsense/workflows/blob/main/intelligence-builder/README.md), [Session Assistant](https://github.com/gitsense/workflows/blob/main/session-assistant/lead-prompt.md) and [Workflow Builder](https://github.com/gitsense/workflows/blob/main/workflow-builder/README.md).

## Try it with your own agents

After you finish the [Quick start](#quick-start), you can try a Group with the agents you already have open.

### Start a Group at any point

You can ask your agent to start a Group even if you're halfway through a task. Keep talking in the same terminal session, and use the Group to see the results your agent shares as you go.

**Start a Group.** Paste this into the agent you're already working with:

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

The converted snapshot appears in GitSense Chat after the Pi session sync service processes it. The snapshot captures the session at the time you import it. Repeat the conversion to refresh it.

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

## License

The [`gsc` CLI](https://github.com/gitsense/gsc-cli) is licensed under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

Manifests, the plain JSON files that Brains are built from, use an open format. You can create, modify, distribute and use them with the open-source `gsc` CLI without requiring GitSense Chat.

GitSense Chat is licensed under the [Fair Core License (FCL-1.0-ALv2)](https://fcl.dev/). You may use, modify and run it internally, including for personal projects, shared workflows and self-hosted deployments. You may not use it to build or operate a product or service that competes directly with GitSense Chat.

The core GitSense Chat application currently ships as minified source. We intend to open the source further as the project matures. Under the Fair Core License, each release becomes available under Apache 2.0 two years after it is published. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for the complete terms.

For commercial licensing or acquisition inquiries (including the full unminified source, test suite and design documents), contact sales@gitsense.com.
