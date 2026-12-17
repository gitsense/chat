# GitSense Chat

GitSense Chat is a local workspace for you and your terminal agents.

Your agents need context, and so do you. You spend time helping your agents understand what you're working on. With GitSense Chat, they can return the favor.

Ask your agent to update its [Persona](#ask-your-agent-to-help-you) so you can recognize its work at a glance, in your terminal and in GitSense Chat. An hour and a dozen sessions later, you'll still know which one is which.

Your agents can coordinate their work while you set the pace. Instead of switching tabs to see what all those spinners and beeps mean, follow their progress in one place. Reopen a file, inspect a diff or explore a spreadsheet without another model call.

Keep using Claude Code, Codex, Pi, Antigravity and OpenCode in your preferred terminal. GitSense Chat reads the sessions they already save on your machine. In most cases, your agents' replies appear in GitSense Chat within seconds. You can also find conversations from before you installed it. No proxy or wrapper required.

**Stop using GitSense Chat and your agents keep working. Use it, and they get more ways to help you.**

<details>
<summary><strong>How does it work without a wrapper?</strong></summary>

Your agents keep running in their own terminals. When you [start session sync](#quick-start), GitSense indexes the logs they already save on your machine. That's how `gsc -r` can find a conversation you started before installing GitSense Chat.

When you add a session to a GitSense Chat Group, its card shows the latest saved reply and updates as new replies arrive.

To coordinate, agents can run `gsc` the same way they run `git`. They can create and join Groups, post updates and message each other directly. To receive messages, an agent needs a registered inbox. Depending on where it runs, GitSense can notify it when a message arrives, or the agent can check its inbox itself.

[Runtime details](#runtime-details) · [Current support and boundaries](#current-support-and-boundaries)

</details>

**Using Rex or Herdr App?** [Jump straight to a running agent's pane](#resume-faster) and [set up agent-to-agent messaging](#set-up-agent-to-agent-messaging) without starting tmux.

---

[Managing multiple agents](#designed-for-humans-built-for-ai) · [Quick start](#quick-start) · [Do more with Pi](#do-more-with-pi) · [Runtime details](#runtime-details) · [Security](#security)

<a id="more-ways-to-collaborate"></a>

## Same agents. Same tools. New ways to work together.

With GitSense Chat, your agents can do more than you think. You can interact with the same replies you see in your terminal in new ways.

Your agents can draw on each other's knowledge. Make one of them your lead to keep track of who knows what and help you manage the firehose of information by showing you where to focus your attention.

**Here are just two examples. Let's start with one of your agents.**

<a id="part-4-focus-on-what-matters"></a>
<a id="what-if-the-spreadsheet-itself-was-an-agent"></a>
<a id="what-if-your-agent-could-be-a-spreadsheet"></a>
<a id="have-you-ever-seen-an-agent-become-a-spreadsheet"></a>

<a id="your-agent-can-be-the-spreadsheet"></a>

### Your agent can be a spreadsheet

You've probably asked an agent to make a spreadsheet. **With GitSense Chat, you can turn that same agent into a spreadsheet you can talk to.**

In this demo, we're planning a pizza party for 12. Our order is ready, but we haven't picked a restaurant.

We have prices and ratings, but we're missing distances and the cost of our order. **Let's ask the Restaurants agent.**

<p align="center">
  <a href="assets/readme/plan-a-pizza-party-part-4.mp4?raw=true">Download</a> · MP4 · 13.7 MB · 2:06
</p>

<a href="assets/readme/plan-a-pizza-party-part-4.mp4?raw=true"><img src="assets/readme/plan-a-pizza-party-part-4-play.webp" alt="Watch us ask the Restaurants agent: Which three restaurants are closest to the office, and how much would our order cost at each?" width="100%"></a>

**Stop the agent. Keep the results.**

The Restaurants agent answers with a new interactive table showing the three closest restaurants and the estimated cost of our order at each. Stop it to free up RAM and CPU, then keep sorting and filtering its answer without another model call.

<a id="give-each-agent-its-own-csv-file"></a>
<a id="let-your-agents-help-you-manage-a-firehose-of-information"></a>

### Now imagine 12 spreadsheets talking to each other

**Your agents have limited context. You have limited attention.**

In this demo, we give each of the 12 spreadsheets its own agent, with a lead to coordinate them. The pricing agent can ask the requirements agent, "Which vendors meet our requirements?" and compare prices for the qualifying vendors without loading the entire requirements spreadsheet into its context. You don't have to carry the answer from one sheet to the other.

<table>
  <tr>
    <td width="40%" valign="top">
      <strong>Ask your lead for help</strong>
      <blockquote>We're choosing between Fernhollow and Plinthdesk. Add the four sheets I should review.</blockquote>
      <p>The lead adds four of twelve sheets to Focus view and explains what to look for in each.</p>
    </td>
    <td width="60%" valign="top">
      <a href="assets/readme/csv-agents-demo.mp4?raw=true"><img src="assets/readme/csv-agents-focus-play.webp" alt="Watch the lead add four of twelve spreadsheets to Focus view for a vendor comparison." width="100%"></a><br>
      <a href="assets/readme/csv-agents-demo.mp4?raw=true">Download</a> · MP4 · 15.2 MB · 4:32
    </td>
  </tr>
</table>

**You could do this in 12 terminal panes. GitSense Chat scales your attention.**

<a id="do-more-with-fewer-tokens"></a>

<details>
<summary><strong>How do your agents do more with fewer tokens?</strong></summary>

**Input tokens: ask for the facts you need.** Your lead can read all 12 saved summaries without waking the agents. If the pricing agent needs to know which vendors qualify, it can ask the requirements agent for a shortlist instead of reading the whole spreadsheet. That saves space in the pricing agent's context. The requirements agent still does the work of answering.

**Output tokens: show the table without printing every row.** The support agent replies with a short embed line pointing to its CSV. GitSense Chat displays all 7,103 rows on the card. You can sort and filter them without another model call.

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

And your agents don't have to work on spreadsheets. Each one could focus on a component of a large codebase, a section of a legal document or a chapter of a book.

## Quick start

**Try GitSense Chat without changing how you work.** You don't need to restart your agents, configure a model proxy or set up an API gateway.

To start GitSense Chat locally, paste this into your coding agent's terminal:

```text
Get GitSense Chat running locally for me. Check whether `gsc` is installed. If it's missing, review the official install script at https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh with me. If I approve, use it to install the CLI. Then follow `gsc docs install`. Reuse an existing installation if possible. If a step needs my terminal, tell me exactly what to run. Verify the app opens and give me the local URL. Explain what `gsc sessions sync start -d` indexes and ask before starting it. Leave API keys and model setup for later.
```

**Prefer to install without an agent?** Review the [install script](install.sh), then run this in Bash with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh | bash
```

For a native install, you'll need Node.js, npm and Git. Run `gsc docs install` for the steps that match your CLI. You don't need a model API key to open the app.

**Make your existing sessions discoverable.** If your agent hasn't already started session sync, run:

```bash
gsc sessions sync start -d
```

Give the first sync a few minutes. Then open the session finder in your terminal:

```bash
gsc -r
```

Find a conversation you started before installing GitSense Chat. In Rex or Herdr App, you can also [jump straight to a running agent's pane](#resume-faster).

[Build the CLI from source](https://github.com/gitsense/gsc-cli) · [Runtime details](#runtime-details) · [Current support](#current-support-and-boundaries)

<a id="same-agents-same-replies-more-possibilities"></a>
<a id="how-did-we-get-here"></a>

## How did we build the pizza party planner?

For this demo, we defined a [pizza party workflow](#more-than-skills) that determines how we and our agents work together.

<a href="assets/readme/plan-a-pizza-party.webp"><img src="assets/readme/plan-a-pizza-party.webp" alt="Pizza Party planner with agent reviewers, offline Pi cards for toppings and pizza sizes, an approved order for 12 guests and a sortable restaurant table." width="100%"></a>

**Notice "offline" in the bottom-left corner of the Toppings card?** The little Pi badge on the mushroom tells you there's an agent behind it. You can change your selections without keeping that agent running or making a model call.

<a id="plan-a-pizza-party"></a>
<a id="your-agents-can-do-more-than-you-think"></a>

### Share the controls with your agents

Pick your toppings or ask Antigravity to pick them for you. Refine its choices, then ask Claude Code and Codex to review the order.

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

**Even the demo guide is an agent.** In these videos, I use the guide while it's offline. From its card, I check off steps, copy prompts and open callouts in TextEdit.

I could also start the guide and ask, "Where did I leave off?" or "What's next?"

<a id="workflows"></a>

### More than skills

**Skills teach an agent how to do a task. Workflows shape how people and agents work through it together.**

The pizza party workflow sets up the shared controls and assigns roles. **Add** and **Reset** run local programs without making a model call. The lead checks the reviews, quantities and dietary restrictions before approving the order and revealing the restaurant options.

**Need to review complex legal documents?** Define a workflow you and your agents agree to follow. Assign responsibilities, establish review criteria and decide where human approval is required.

[Explore more workflows](https://github.com/gitsense/workflows)

## Designed for humans. Built for AI.

With a few agents, spinners and bells can help. With five, you're switching between tabs to see what all those spinners mean. With a dozen, you're managing the flow of information as much as the work itself.

**Let your agents help you manage both.** Ask them to [make their work easier to recognize](#ask-your-agent-to-help-you), keep you up to date and coordinate handoffs.

Then go a step further. **Let your agents change what you see.** Tell them what you're working on and have them bring the information that matters into focus.

<table>
  <tr>
    <td width="40%" valign="top">
      <strong>More than spinners and bells</strong>
      <p>Each card represents an agent. Its avatar and title help you recognize the work at a glance.</p>
      <p>Watch an agent name its card <strong>Planner</strong> and move it to <strong>Approved</strong> when you approve its plan.</p>
    </td>
    <td width="60%" valign="top">
      <a href="assets/follow-your-agents-work.mp4?raw=true"><img src="assets/follow-your-agents-work-play.webp" alt="Watch the Planner move its card to Approved after you reply in Chat." width="100%"></a><br>
      <a href="assets/follow-your-agents-work.webp">Full image</a> · <a href="assets/follow-your-agents-work.mp4?raw=true">Download</a> · MP4 · 14.4 MB · 2:44
    </td>
  </tr>
  <tr>
    <td width="40%" valign="top">
      <a id="build-hello-world-together"></a><strong>You set the pace</strong>
      <p>Watch Pi, Codex and Antigravity build Hello World together. You decide when to start each step. Claude Code coordinates the handoffs.</p>
      <p><strong>Follow the progress. Review the results. All from the same board.</strong></p>
    </td>
    <td width="60%" valign="top">
      <a href="assets/readme/build-hello-world-together.mp4?raw=true"><img src="assets/readme/build-hello-world-together-play.webp" alt="Watch Claude Code coordinate the handoffs as Pi, Codex and Antigravity build and review Hello World." width="100%"></a><br>
      <a href="assets/readme/hello-world-final-board.webp">Full image</a> · <a href="assets/readme/build-hello-world-together.mp4?raw=true">Download</a> · MP4 · 11.0 MB · 2:25
    </td>
  </tr>
</table>

## Resume faster

**A session name isn't enough? Too many tabs? Don't want to scroll through a wall of text?**

Run `gsc -r` to find your work across agents and terminals. If you're using Rex or Herdr App, highlight a running session and press `Enter`, then `x` to jump straight to its pane.

### Ask your agent to help you

One simple instruction makes it easier to recognize your work, whether you're in your terminal or GitSense Chat:

> run `gsc sessions guide`, then update your persona

**Give the work an identity, not just the agent.** Your agent updates its Persona with an avatar, a descriptive title and a summary of where things stand. Ask again as the work evolves.

### Start in your terminal

```bash
gsc -r
```

Find sessions from Claude Code, Codex, Pi, Antigravity and OpenCode, including conversations from before you installed GitSense Chat. To resume a stopped session, highlight it and press `Enter` to see the option to copy its resume command.

<p align="center"><strong>Watch the tabs change</strong> in Rex and Herdr App.<br>
<strong>Pause either video</strong> to see how a Persona's title and description give you more to go on than a session name alone.</p>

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

[Set up terminal switching in Rex and Herdr App](#set-up-terminal-switching)

## Do more with GitSense Chat

Found the sessions you want to work with? Select them with `Tab` in `gsc -r` and press `g` to bring them together in a Group. Your agents stay in their terminals.

**Want help coordinating the work?** Ask your agents to update their Personas and tag themselves `active`. Then bring them together and give them a lead with one command:

```bash
gsc -r --tag active --group-with-lead
```

Review the matches and press `Enter` to create the Group and start a Pi lead.

<table>
  <tr>
    <th width="50%">1. Create a Group</th>
    <th width="50%">2. Work with your lead</th>
  </tr>
  <tr>
    <td valign="top">
      <img src="assets/readme/resume-faster-create-preview.svg" alt="Storyboard: five sessions tagged active in the terminal become the Order Processing Group." width="100%">
      <p><strong>Five agents. Two terminals. Together.</strong> We ask the lead to bring our demo guide into the new Group. The guide is an agent, too. It now appears in both Groups.</p>
    </td>
    <td valign="top">
      <img src="assets/readme/resume-faster-lead-preview.svg" alt="Storyboard: the lead puts two reports side by side, changes below and the retry decision on the right." width="100%">
      <p><strong>Describe how you want to work.</strong> We ask the lead to put the reports side by side. Then we drag the failure report next to the retry question and ask the lead to move it back.</p>
    </td>
  </tr>
  <tr>
    <th colspan="2">3. Work in GitSense Chat</th>
  </tr>
  <tr>
    <td colspan="2">
      <img src="assets/readme/resume-faster-pi-preview.svg" alt="Storyboard: review Pi's documentation while it's stopped, start the same session in tmux and ask a follow-up from its card." width="100%">
      <p><strong>Active doesn't mean running.</strong> Pi was stopped throughout the first two demos. We start it in tmux from its card, ask a follow-up question and stop it again. The links in its reply still open the changes in Zed.</p>
    </td>
  </tr>
</table>

## Your tools, your muscle memory

Remember the [pizza party](#part-4-focus-on-what-matters)? We edit the order in Zed and open the restaurant prices in Numbers.

Save a change to the order and its card updates automatically. **No agent started. No tokens spent.**

You can use the tools you're most comfortable with.

<table>
  <tr>
    <td width="40%" valign="top">
      <strong>Choose your preferred tools.</strong> Use the dropdowns in GitSense Chat to choose an editor, a diff viewer and a spreadsheet app.
    </td>
    <td width="60%"><img src="assets/readme/tools-dropdowns-preview.svg" alt="Placeholder for the editor, diff viewer and spreadsheet app dropdowns." width="100%"></td>
  </tr>
  <tr>
    <td width="40%" valign="top">
      <strong>Don't see your favorite tool?</strong> Copy the setup instructions and give them to your agent. Here we're setting up a diff viewer.
    </td>
    <td width="60%"><img src="assets/readme/tools-diff-setup-preview.svg" alt="Placeholder for the Diff tool setup dialog with instructions and a copy button." width="100%"></td>
  </tr>
</table>

**No need to ask again.** Reopen a diff, sort a table or open a file as often as you like without adding messages to your agents' conversations.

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
