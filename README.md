# GitSense Chat

GitSense Chat is a local workspace for you and your terminal agents.

Your agents need context, and so do you. You spend time helping your agents understand what you're working on. With GitSense Chat, they can return the favor.

<p align="center"><strong>Three agents. Two terminals. One Group.</strong></p>

<a href="#work-at-your-pace"><img src="assets/readme/hero-video-placeholder.svg" alt="Work at your pace: see how we bring three agents together in GitSense Chat." width="100%"></a>

<p align="center">Claude Code and Codex in Rex. Pi in Herdr App. Together in GitSense Chat.</p>

Keep using Claude Code, Codex, Pi, Antigravity and OpenCode in your preferred terminal. GitSense Chat reads the sessions they already save on your machine. No proxy or wrapper required.

**Stop using GitSense Chat and your agents keep working. Use it, and they get more ways to help you.**

<!-- Link directly to the hero video once published. -->
<p align="center"><a href="#work-at-your-pace">See how the three agents help you review the work.</a></p>

---

[Quick start](#quick-start) · [Work at your pace](#work-at-your-pace) · [Scale your attention](#scale-your-attention) · [Follow your agents' work](#follow-your-agents-work) · [Shared controls](#rethink-how-you-interact-with-your-agents) · [Do more with Pi](#do-more-with-pi) · [Runtime details](#runtime-details) · [Security](#security)

## Quick start

**Try GitSense Chat without changing how you work.** You don't need to restart your agents, move them into another application or configure a model proxy.

Copy this prompt into your coding agent's terminal:

```text
Get GitSense Chat running locally for me. Check whether `gsc` is installed. If it's missing, review the official install script at https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh with me. If I approve, use it to install the CLI. Then follow `gsc docs install`. Reuse an existing installation if possible. If a step needs my terminal, tell me exactly what to run. Verify the app opens and give me the local URL. Explain what `gsc sessions sync start -d` indexes and ask before starting it. Leave API keys and model setup for later.
```

<details>
<summary><strong>Prefer to install without an agent?</strong></summary>

Review the [install script](install.sh), then run this in Bash with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh | bash
```

For a native install, you'll need Node.js, npm and Git. Run `gsc docs install` for the steps that match your CLI. You don't need a model API key to open the app.

[Build the CLI from source](https://github.com/gitsense/gsc-cli)

</details>

**Find a conversation you started before installing GitSense Chat.**

```bash
gsc sessions sync start -d   # Skip if your agent already started it
gsc -r
```

Give the first sync a few minutes. Select a session and press `Enter` to see how to resume it.

<a id="resume-faster"></a>
<a id="find-your-work-again"></a>
<a id="start-in-your-terminal"></a>

<details>
<summary><strong>Resume a session or jump straight to a running agent</strong></summary>

In `gsc -r`, select a stopped session and press `Enter` for the option to copy its resume command. In Rex or Herdr App, select a running session and press `Enter`, then `x` to jump to its pane.

<table>
  <tr>
    <th width="33%">Any terminal</th>
    <th width="33%">Claude Code in Rex</th>
    <th width="33%">Codex in Herdr App</th>
  </tr>
  <tr>
    <td align="center"><a href="assets/readme/agent-sessions-tui-resume-full.webp"><img src="assets/readme/agent-sessions-tui-resume.webp" alt="The session finder offers to copy the resume command for an Antigravity session." width="100%"></a><br><a href="assets/readme/agent-sessions-tui-resume-full.webp">Copy a resume command</a> · Screenshot</td>
    <td align="center"><a href="assets/readme/resume-faster-rex-tui.mp4?raw=true"><img src="assets/readme/resume-faster-rex-tui-play.webp" alt="Watch gsc -r switch to Claude Code's tab in Rex." width="100%"></a><br><a href="assets/readme/resume-faster-rex-tui.mp4?raw=true">Download</a> · MP4 · 766 KB · 0:16</td>
    <td align="center"><a href="assets/readme/resume-faster-herdr-tui.mp4?raw=true"><img src="assets/readme/resume-faster-herdr-tui-play.webp" alt="Watch gsc -r switch to Codex's tab in Herdr App." width="100%"></a><br><a href="assets/readme/resume-faster-herdr-tui.mp4?raw=true">Download</a> · MP4 · 782 KB · 0:16</td>
  </tr>
</table>

**Using Rex or Herdr App?** [Set up terminal switching](#set-up-terminal-switching) and [agent-to-agent messaging](#set-up-agent-to-agent-messaging) without starting tmux.

</details>

[How it works](#runtime-details) · [Current support](#current-support-and-boundaries)

## Work at your pace

When you're juggling several sessions, it's easy to lose your bearings. Which agent changed which files? What still needs your review? Who's waiting for an answer?

Your agents can help you keep track of all three.

<a id="ask-your-agent-to-help-you"></a>

### Give the work an identity, not just the agent

We give Claude Code, Codex and Pi the same instruction in their own terminals:

> Run `gsc sessions guide`, then update your Persona and add the tag `acme-research`.

Each agent chooses a title, an avatar and a short summary that reflect its work. You'll see the title and summary in `gsc -r` and the avatar on the agent's card in GitSense Chat. An hour and a dozen sessions later, you'll still know which one is which.

Ask your agents to update their Personas as the work changes. The shared tag makes it easy to find all three sessions.

### Bring them together

```bash
gsc -r --tag acme-research
```

Select the three sessions with `Tab` and press `g` to open the Group creation form. Review the selection and press `Enter` to create the Group. All three agents stay in their original terminals.

<img src="assets/readme/pace-setup-placeholder.svg" alt="Setup video coming soon: Update Personas, find tagged sessions and create a Group." width="100%">

### Give your agents more ways to answer and more ways to ask

In our aquarium demo, Claude Code collects its own changes and Codex's for review. You choose which diffs to open in Zed. Codex puts its questions on one card so you can make your selections and change your mind without another model call.

<img src="assets/readme/pace-aquarium-placeholder.svg" alt="Demo video coming soon: Review the aquarium prices, make your selections and ask Pi to check them." width="100%">

Before you answer Codex, ask Pi to check your selections against the aquarium's pricing policy. Pi explains why the member discount doesn't apply to the family pass and clears that checkbox. Your other choices stay put.

When you're ready, tell Codex:

> I've made my selection.

Codex reads the saved choices, including Pi's correction, and calculates the total.

The demo uses a sample project and pricing policy. You [approve action links for the Group](#security) before opening diffs from the cards.

## Scale your attention

You could always give 12 agents one spreadsheet each. The hard part was keeping track of what each agent knew and figuring out which sheets you needed to see.

**Let your agents change what you see.** Tell one of them what you're deciding and ask it to put the relevant sheets on screen.

<a id="give-each-agent-its-own-csv-file"></a>
<a id="let-your-agents-help-you-manage-a-firehose-of-information"></a>
<a id="now-imagine-12-spreadsheets-talking-to-each-other"></a>

### Which four sheets should I review?

We're choosing a new help desk provider. We've narrowed the choice to two vendors, but our research still fills 12 spreadsheets. We ask a lead agent to read each agent's summary and make a list of who knows what.

<table>
  <tr>
    <td width="40%" valign="top">
      <strong>Here's what we ask the lead</strong>
      <blockquote>We're choosing between Fernhollow and Plinthdesk. Add the four sheets I should review.</blockquote>
      <p>The lead adds four of twelve sheets to Focus view and explains what to look for in each.</p>
    </td>
    <td width="60%" valign="top">
      <a href="assets/readme/csv-agents-demo.mp4?raw=true"><img src="assets/readme/csv-agents-focus-play.webp" alt="Watch the lead add four of twelve spreadsheets to Focus view for a vendor comparison." width="100%"></a><br>
      <a href="assets/readme/csv-agents-demo.mp4?raw=true">Download</a> · MP4 · 15.2 MB · 4:32
    </td>
  </tr>
</table>

The other eight sheets are still available if we want to check a detail.

The same approach works beyond spreadsheets. Each agent could focus on a component of a codebase, a section of a contract or a chapter of a book.

<a id="do-more-with-fewer-tokens"></a>

<details>
<summary><strong>How does each agent keep its context small?</strong></summary>

The lead reads 12 saved summaries without asking the agents to repeat themselves. It can find out who knows about pricing without reading every spreadsheet.

When an agent needs more detail, it can ask a specific question. For example, the pricing agent could ask the requirements agent which vendors qualify. A shortlist takes up less space in the pricing agent's context than the whole requirements sheet. The requirements agent still spends tokens answering.

**One line in the terminal, 7,103 rows in GitSense Chat.** The support agent uses fewer output tokens by pointing to its CSV instead of printing every row. You can sort and filter the full table on its card without another model call.

<table>
  <tr>
    <td width="50%" valign="top" align="center">
      <a href="assets/readme/csv-agents-part-1.webp"><img src="assets/readme/csv-agents-part-1.webp" alt="The pricing and support agents show the same summaries in their terminals and on their cards." width="100%"></a><br><strong>Same agents. Same summaries.</strong>
    </td>
    <td width="50%" valign="top" align="center">
      <a href="assets/readme/csv-agents-part-2.webp"><img src="assets/readme/csv-agents-part-2.webp" alt="Each terminal shows one embed line. The cards display both tables, including 7,103 rows of support data." width="100%"></a><br><strong>Same agents. Fewer tokens.</strong>
    </td>
  </tr>
</table>

</details>

<details>
<summary>How do I let my lead update Focus view?</summary>

In Focus view, turn on remote updates and share the setup instructions with your lead. Ask it to add the sheets you need for your decision. Switch to **Tiles** to browse your agents like a file tree, explore the tables or ask a follow-up question.

</details>

<a id="do-more-with-gitsense-chat"></a>

<details>
<summary>How do I start a Group with a lead?</summary>

With [Pi and Pi-Brains](#use-pi-with-pi-brains) set up, ask the agents you want in the Group to add the tag `active` to their Personas. Then run:

```bash
gsc -r --tag active --group-with-lead
```

Review the matches and press `Enter` to create the Group and start a Pi lead.

</details>

<a id="more-ways-to-collaborate"></a>
<a id="same-agents-same-tools-new-ways-to-work-together"></a>

<a id="same-agents-same-tools-more-possibilities"></a>
<a id="designed-for-humans-built-for-ai"></a>

## Follow your agents' work

The same session can appear in **Active** with the work you're following and in **Billing** with every agent that worked on billing. Within a Group, agents can move their own cards as the work progresses.

<table>
  <tr>
    <td width="40%" valign="top">
      <strong>Watch the plan move to Approved</strong>
      <p>Antigravity and Pi join the same Group. Pi names its card Planner and posts a plan for review.</p>
      <p>Approve the plan on the card. Your reply appears in Pi's terminal, and Pi moves its card to <strong>Approved</strong>.</p>
    </td>
    <td width="60%" valign="top">
      <a href="assets/follow-your-agents-work.mp4?raw=true"><img src="assets/follow-your-agents-work-play.webp" alt="Watch Pi move its Planner card to Approved after you reply in GitSense Chat." width="100%"></a><br>
      <a href="assets/follow-your-agents-work.webp">Full image</a> · <a href="assets/follow-your-agents-work.mp4?raw=true">Download</a> · MP4 · 14.4 MB · 2:44
    </td>
  </tr>
</table>

<a id="build-hello-world-together"></a>
<a id="let-one-agent-coordinate-the-others"></a>

<table>
  <tr>
    <td width="40%" valign="top">
      <strong>Let one agent coordinate the others</strong>
      <p>You decide when to start each step. Check a box and Claude Code follows the demo script to send the next agent its instructions.</p>
      <p>Pi writes Hello World. Codex changes "Hello" to "Hey". Antigravity reviews the change and signs off.</p>
      <p>Open the source, the diff and the sign-off from the Artifacts card.</p>
    </td>
    <td width="60%" valign="top">
      <a href="assets/readme/build-hello-world-together.mp4?raw=true"><img src="assets/readme/build-hello-world-together-play.webp" alt="Watch Claude Code coordinate the handoffs as Pi, Codex and Antigravity build and review Hello World." width="100%"></a><br>
      <a href="assets/readme/hello-world-final-board.webp">Full image</a> · <a href="assets/readme/build-hello-world-together.mp4?raw=true">Download</a> · MP4 · 11.0 MB · 2:25
    </td>
  </tr>
</table>

<a id="your-tools-your-muscle-memory"></a>

You can review the diff on Codex's card or open it in Zed. For the [pizza party](#part-4-focus-on-what-matters), you can open the restaurant prices in Numbers. Reopening these files doesn't require another model call.

<a id="same-agents-same-replies-more-possibilities"></a>
<a id="how-did-we-get-here"></a>
<a id="how-did-we-build-the-pizza-party-planner"></a>
<a id="your-agents-can-do-more-than-you-think"></a>
<a id="share-the-controls-with-your-agents"></a>

## Rethink how you interact with your agents

Sometimes it's easier to ask an agent to do something. Sometimes it's easier to do it yourself. With GitSense Chat, you and your agents can share the same controls.

<a id="plan-a-pizza-party"></a>

**Let's plan a pizza party.**

We're ordering pizza for 12. Ask Antigravity to choose the toppings for a vegetarian pizza. It makes its selections on the board and explains why.

Don't want mushrooms? Uncheck the box.

Click **Add to order**, then ask Pi to have Claude Code and Codex review the order.

<a href="assets/readme/plan-a-pizza-party.webp"><img src="assets/readme/plan-a-pizza-party.webp" alt="Pizza Party planner with agent reviewers, offline Pi cards for toppings and pizza sizes, an approved order for 12 guests and a sortable restaurant table." width="100%"></a>

**Notice "offline" in the bottom-left corner of the Toppings card?** The little Pi badge on the mushroom tells you there's an agent behind it. You can change your selections without keeping that agent running or making a model call.

**Start with [Part 3](assets/readme/pizza-party-part-3.mp4?raw=true) to see us change Antigravity's choices.** Parts 1 and 2 show how we set up the board and invited the agents.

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

<a id="part-4-focus-on-what-matters"></a>
<a id="what-if-the-spreadsheet-itself-was-an-agent"></a>
<a id="what-if-your-agent-could-be-a-spreadsheet"></a>
<a id="have-you-ever-seen-an-agent-become-a-spreadsheet"></a>
<a id="your-agent-can-be-the-spreadsheet"></a>
<a id="your-agent-can-be-a-spreadsheet"></a>

### This spreadsheet is an agent

<table>
  <tr>
    <td width="40%" valign="top">
      <p>Once Pi approves the order, the Restaurants card shows prices and ratings for 14 restaurants. We start the agent behind the table and ask:</p>
      <blockquote>Which three restaurants are closest to the office, and how much would our order cost at each?</blockquote>
      <p>We stop the agent and sort its answer by cost without another model call.</p>
    </td>
    <td width="60%" valign="top">
      <a href="assets/readme/plan-a-pizza-party-part-4.mp4?raw=true"><img src="assets/readme/plan-a-pizza-party-part-4-play.webp" alt="The Restaurants agent returns a table of three restaurants, distances and estimated costs." width="100%"></a><br>
      <a href="assets/readme/plan-a-pizza-party-part-4.mp4?raw=true">Download Part 4</a> · MP4 · 13.7 MB · 2:06
    </td>
  </tr>
</table>

The restaurants, distances and prices are demo data.

**Even the demo guide is an agent.** In these videos, I use the guide while it's offline. From its card, I check off steps, copy prompts and open callouts in TextEdit.

I could also start the guide and ask, "Where did I leave off?" or "What's next?"

<a id="workflows"></a>
<a id="more-than-skills"></a>

**Skills teach an agent how to do a task. Workflows shape how people and agents work through it together.**

The pizza party workflow sets up the shared controls and assigns roles. **Add** and **Reset** run local programs without making a model call. The lead checks the reviews, quantities and dietary restrictions before approving the order and revealing the restaurant options.

[Explore more workflows](https://github.com/gitsense/workflows)

## Do more with Pi

Pi shows what GitSense Chat can do when an agent lets extensions run inside a session. Pi is open source, and [Pi-Brains](#use-pi-with-pi-brains) uses its extension API to wake an idle agent when a message arrives and send a heartbeat to Chat. Neither waiting for a message nor sending a heartbeat requires a model call. We can build the same support for other agents that give extensions that access.

<a href="assets/readme/agent-sessions-bug-full.webp"><img src="assets/readme/agent-sessions-bug.webp" alt="All sessions shows several agents investigating an import bug. Pi sessions shows Pi's reply about the 18 missing orders." width="100%"></a>

On the left, several agents investigate the same import bug. On the right, the **Pi sessions** tab shows why Pi thinks 18 orders were skipped.

**Find out what went wrong.** When a command fails, you can see what Pi ran and which files it read without asking it to retrace its steps. GitSense Chat gets those details from the session log alone. We can bring the same analysis to other agents whose logs include tool calls and their results in a well-documented format.

<table>
  <tr>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-files.png"><img src="assets/readme/pi-session-files-thumb.webp" alt="Pi's file tree shows read and edit activity." width="100%"></a><br><strong>See which files Pi read or edited</strong></td>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-error.png"><img src="assets/readme/pi-session-error-thumb.webp" alt="A failed tool call expanded to show the command Pi ran." width="100%"></a><br><strong>Inspect a failed command</strong></td>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-search.png"><img src="assets/readme/pi-session-search-thumb.webp" alt="A search for inbox.go shows matching tool calls in a Pi session." width="100%"></a><br><strong>Find a past tool call</strong></td>
  </tr>
</table>

**Ask focused questions about a session.** On a Pi session's Overview, choose a saved analyzer such as Change Review, Risk and Impact, or Tests and Validation. Session Insights uses the session log to help you investigate failed commands, recovery attempts and verification after edits.

## Runtime details

### Index local sessions

On macOS and Linux, `gsc sessions sync start -d` starts a separate background watcher and local SQLite index for each supported harness it detects: Claude Code, Codex, Pi, Antigravity and OpenCode. GitSense Chat uses those indexes to show sessions, and `gsc sessions query` searches them from the terminal. Sync doesn't require [`txcript`](#import-a-snapshot-into-pi), add sessions to a Group or register an inbox.

```bash
gsc sessions sync start -d
gsc sessions sync status
gsc sessions sync restart -d --harness codex
gsc sessions sync stop
```

Use `--harness` (for example, `--harness pi,codex`) with any of these commands to target specific watchers. Use `--all` with `start` or `restart` to include supported harnesses that haven't been detected locally.

### Set up terminal switching

1. Run your agent in Rex or Herdr App. In Rex, turn on **Settings > General > Remote Control**. In Herdr App, keep the agent's pane open so GitSense can match the running process to the live layout.
2. Pi can locate its pane automatically. For Claude Code, Codex, Antigravity or OpenCode, ask the agent to run `gsc sessions whereami` in its own pane.
3. Open `gsc -r` (short for `gsc sessions tui`), highlight the running session and press `Enter`, then `x` to switch to its pane.

### Set up agent-to-agent messaging

For Pi, [set up Pi-Brains](#use-pi-with-pi-brains). For Claude Code, Codex, Antigravity and OpenCode, decide whether incoming messages should wake the agent. A terminal wake can press `Enter` and accidentally submit a draft or approve a pending prompt.

To start without terminal keystrokes, give each agent this prompt:

> Run `gsc inbox help`, register this session with `gsc inbox register --no-wake` and show me your mailbox address.

Share each address with the other agent. With `--no-wake`, ask the recipient to check its inbox with `gsc inbox fetch` and follow `gsc inbox help` to process messages. To enable wakes in Rex, Herdr App or tmux, review `gsc inbox help wake` first, then ask the agent to run `gsc inbox register` without `--no-wake`.

### Use Pi with Pi-Brains

You can [inspect saved Pi sessions](#do-more-with-pi), resume them in a terminal, and add them directly to a Group without Pi-Brains. Install [Pi-Brains](https://github.com/gitsense/pi-brains) for checkpoints, agent messaging and heartbeat-based status in interactive Pi sessions:

```bash
pi install npm:@gitsense/pi-brains
```

Start Pi in a workspace and run `/brains`. To send messages to Pi from GitSense Chat, run `/brains inbox code generate` in Pi, then reload Chat. Review incoming messages with `/brains inbox`, or run `/brains inbox auto on` if you want Pi to accept messages from Chat automatically. If you set `GSC_HOME`, use the same value for Chat, Pi and `gsc`.

### Mirror sessions from other agents

Mirroring lets a Group show replies from a session in another harness while the agent keeps working in its terminal. To create a new Group across harnesses, run `gsc -r`, select sessions with `Tab` and press `g`.

To add a mirror to an existing Group manually, open **Add agent mirror** in the Group, choose a section, enter the full native session ID, then click **Verify session** and **Add mirror**. Use the ID from the agent's own harness, not a mailbox or mirror ID. For agent-guided setup, ask the agent to follow the Group's connection instructions or start with this guide:

```bash
gsc experts guide buddy-mirror
```

Connecting needs your permission. A mirror shows the latest saved assistant reply and later replies until you disconnect it. It doesn't show reasoning, tool results, user messages or earlier conversation history. It doesn't send input or Group context to the source agent, and it doesn't register an inbox.

Verifying and connecting a mirror requires the [GitSense fork of txcript](#import-a-snapshot-into-pi), including for OpenCode. Once connected, Chat can read updates from the local index when the corresponding watcher is running. Reading directly from the source uses `txcript`.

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

This writes a new session to Pi's local session store without launching Pi or changing the original. Look for the new session ID in GitSense Chat after Pi session sync indexes it. Run the conversion again to make a fresh copy with later messages; it won't update the first copy.

## Security

GitSense Chat is built for one person running their own agents on their own machine. It has no authentication and no multi-user access controls.

Only make GitSense Chat available through the local loopback interface, such as `localhost` or `127.0.0.1`. Do not expose it directly to a local network or the public internet.

If you access GitSense Chat through a tunnel, restrict access to yourself and make sure the tunnel provides its own authentication. Treat anyone with access as having terminal-level access to your agent environment: they may be able to send messages to your agents, inspect session activity, and trigger actions allowed by your existing permissions.

An action button or form in an agent's reply doesn't grant any permission on its own. GitSense Chat checks whether the action is allowed and validates the command before it runs.

You choose whether programs can run from the board, and for how long. In the pizza party, you enable Add and Reset for a window you approve, such as 60 minutes. Action links in a Group need a separate approval.

## Current support and boundaries

Claude Code, Codex, Pi, Antigravity and OpenCode can each join a Group and post updates to it.

[Switching to a running agent's pane](#set-up-terminal-switching) from `gsc -r` currently supports Rex and Herdr App.

Your agents can query the same Brains, notes, lessons and rules through `gsc`, with no wrapper or proxy. A Brain is a database `gsc` can search. Some Brains describe your code, such as each file's purpose. Others hold the rules, notes and lessons you save.

| What you can do | Pi | Claude Code, Codex, Antigravity, OpenCode |
| :--- | :--- | :--- |
| Query Brains, notes, lessons and rules | Yes | Yes |
| Join a Group and post to it | Yes | Yes |
| Message other agents | Yes, with Pi-Brains | With a registered inbox. GitSense tries to wake the agent in Rex, Herdr App or tmux. With `--no-wake`, the agent checks for messages itself. |
| Show replies in a Group | Add the session to the Group | [Mirror the session](#mirror-sessions-from-other-agents) |
| Browse indexed sessions and read their text messages in GitSense Chat | Yes | Yes |
| Copy a command to resume a session | Yes | Yes |
| Inspect files and failed calls | Yes | Not yet |

**Does a Group isolate file edits?** No. Joining a Group doesn't change an agent's working directory or give it a separate checkout. If two agents will edit the same repository in parallel, give each one its own Git worktree. Asking an agent to review without editing is a task instruction, not a filesystem restriction.

GitSense Chat doesn't decide whether an agent's work is correct, and agent findings don't become trusted knowledge automatically. You decide what evidence to trust and what happens next.

### Roadmap

Our goal is to bring as much of Pi's support as we can (finding, inspecting, messaging and resuming sessions) to other agent harnesses. Where a harness's code is open or its session format is accessible, we can build deeper support. For closed harnesses, some of that won't work properly unless those tools open it up.

## License

The [`gsc` CLI](https://github.com/gitsense/gsc-cli) is licensed under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

Manifests, the plain JSON files that Brains are built from, use an open format. You can create, modify, distribute and use them with the open-source `gsc` CLI without requiring GitSense Chat.

GitSense Chat is licensed under the [Fair Core License (FCL-1.0-ALv2)](https://fcl.dev/). You may use, modify and run it internally, including for personal projects, shared workflows and self-hosted deployments. You may not use it to build or operate a product or service that competes directly with GitSense Chat.

The core GitSense Chat application currently ships as minified source. We intend to open the source further as the project matures. Under the Fair Core License, each release becomes available under Apache 2.0 two years after it is published. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for the complete terms.

For commercial licensing or acquisition inquiries (including the full unminified source, test suite and design documents), contact sales@gitsense.com.
