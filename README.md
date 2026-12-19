# GitSense Chat

**Your agents need context, and so do you.**

GitSense Chat gives your agents more ways to help you find their work, understand it and decide what happens next.

It's a local browser workspace for Claude Code, Codex, Pi, Antigravity and OpenCode. Keep using your preferred terminal. GitSense Chat reads the sessions your agents already save on your machine. No proxy or wrapper required.

Use it when you need it, whether your agents are still working or stopped weeks ago. Stop using it and your agents keep working.

<h3 align="center">Give your agents more ways to help you</h3>

<p align="center">We asked six agents across two terminals to tag themselves <code>weather</code>, then ran one command to bring them together.</p>

<p align="center"><code>gsc -r --tag weather --group</code></p>

<img src="assets/readme/hero-daily-lead-placeholder.svg" alt="Demo coming soon: Six agents in Rex and Herdr App switch from showing the weather to helping you plan your day in GitSense Chat." width="100%">

<p align="center">You can start with just <code>gsc -r</code> and <a href="#create-your-first-group">choose which agents to bring together</a>.</p>

---

<p align="center"><a href="#quick-start">Quick start</a> · <a href="#how-gitsense-chat-works">How it works</a> · <a href="#current-support-and-boundaries">Supported agents</a> · <a href="#runtime-details">Runtime details</a> · <a href="#security">Security</a></p>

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

You'll need Node.js, npm and Git. Run `gsc docs install` for the steps that match your CLI. You don't need a model API key to open the app.

[Build the CLI from source](https://github.com/gitsense/gsc-cli)

</details>

### Create your first Group

**Start with sessions you already have, including ones from before you installed GitSense Chat.**

```bash
gsc sessions sync start -d   # Skip if your agent already started it
```

Wait a few minutes for the first sync to index your sessions. Then open the session finder:

```bash
gsc -r
```

In the session finder:

1. Find sessions you want to review together. Press `/` to search their titles.
2. Select them with `Tab` and press `g`.
3. Review the Group form and press `Enter` to create it.

Open the Group in GitSense Chat to see your agents' replies together. New replies appear as the agents save them.

<details>
<summary>Terminal support and session navigation</summary>

Your agents stay in their terminals. Creating a Group doesn't restart them or send them instructions.

Any terminal works. Rex and Herdr App also support jumping from the session finder to a running agent's pane.

For search and resume commands, see the [CLI session finder guide](https://github.com/gitsense/gsc-cli#find-this-session-again).

</details>

[Runtime details](#runtime-details) · [Current support](#current-support-and-boundaries)

<a id="work-at-your-pace"></a>
<a id="give-your-agents-more-ways-to-help"></a>

## How GitSense Chat works

**Keep working with your agents in your favorite terminals.** The more work you give them, the more you'll need to review.

GitSense Chat reads and indexes your agents' saved sessions. You see their replies on cards that update as they work. Your agents can read each other's saved replies, even after a session has stopped.

Bring related sessions together in a Group so you can follow their progress without switching tabs. The same session can belong to several Groups.

You can refer to agents by their number in the Group, their Persona title or the section they're in. Ask your lead, "What did the agents in **Ready for review** find?" It can read their replies and summarize what needs your attention.

Today, you can [start a Group with a Pi lead](#do-more-with-gitsense-chat). We also want your lead to be able to [brief a colleague's lead](#your-colleagues-need-context-too).

<a href="assets/readme/groups-and-leads.webp"><img src="assets/readme/groups-and-leads.webp" alt="A developer switches terminal tabs to check on Claude Code. In a Group, they can see that the tests passed and the lead is waiting on Pi's security review. Planned: the developer reviews a Group snapshot before sharing it with a colleague's lead." width="100%"></a>

<details>
<summary>How does one agent read another agent's reply?</summary>

If you ask your lead to compare **Agent #2** and **Agent #4**, it can look up those numbers in the Group. If you ask about **Ready for review**, it can check which agents are in that section.

```bash
gsc groups show <group-id> --format json
```

With a native session ID, an agent can read the latest saved text reply:

```bash
gsc sessions messages <session-id> --role assistant --last 1
```

To review the whole Group, your lead can read the latest recorded reply from each Pi member and fetch the latest replies from mirrored agents using their card IDs:

```bash
gsc groups messages <group-id> --roles assistant --last 1 --format json
gsc buddy mirror project --session-ids <card-id>,<card-id>
```

The other agents don't need to run or repeat themselves. Your lead uses tokens to review their replies. For the full instructions, ask your agent to run `gsc experts guide group-collaboration`.

</details>

You don't have to write code to see how GitSense Chat can help. Start with the guide we use to present this demo.

### Meet the demo guide

A presentation can mean keeping track of steps, prompts and documents while an audience waits. Our guide starts with a welcome message. We tell it, "We are ready," and it replaces that message with the demo checklist.

Then we stop the Pi session. The checklist stays usable: check off steps, copy prompts and open callouts without another model call. Resume the agent when you need to ask a question.

You can use the same approach to keep supporting documents a click away during a presentation.

<a id="bring-them-together"></a>

### Bring your agents together

Claude Code and Codex work in Rex; Pi works in Herdr App. GitSense Chat reads their saved session logs rather than terminal output. Your agents stay in their own terminals.

After they finish, we ask each agent to update its Persona and add the tag `fish`. Their titles describe their work, and one search finds all three sessions for the **Acme Aquarium** Group.

<p align="center"><strong>Three agents. Two terminals. One Group.</strong></p>

<a href="assets/readme/hero-acme-aquarium.webp"><img src="assets/readme/hero-acme-aquarium.webp" alt="Claude Code and Codex in Rex and Pi in Herdr App tag themselves fish. One search brings them into the Acme Aquarium Group, where GitSense Chat shows their terminal replies as links, ticket choices and Pi's offer to review them." width="100%"></a>

<table>
  <tr>
    <td width="33%"><img src="assets/readme/hero-group-placeholder.svg" alt="1. Acme Aquarium Group form screenshot coming soon." width="100%"></td>
    <td width="33%"><img src="assets/readme/hero-terminals-placeholder.svg" alt="2. Rex and Herdr App terminal replies screenshot coming soon." width="100%"></td>
    <td width="33%"><img src="assets/readme/hero-chat-placeholder.svg" alt="3. GitSense Chat Group screenshot coming soon." width="100%"></td>
  </tr>
</table>

<p align="center"><strong>Claude Code shows you what changed. Codex asks for your input. Pi helps you decide.</strong></p>

<img src="assets/readme/pace-setup-placeholder.svg" alt="Part 1 recording coming soon: Tell the demo guide we are ready, use its checklist after stopping the Pi session, then bring the aquarium agents into one Group." width="100%">

<details>
<summary>Try this with your agents</summary>

Give each agent the same instruction:

> Run `gsc sessions guide`, then update your Persona and add the tag `fish`.

The shared tag lets one search find the sessions across supported harnesses. Run:

```bash
gsc -r --tag fish --group
```

Review the matching sessions and press `Enter` to create a Group, then open it in your browser.

</details>

<a id="ask-your-agent-to-help-you"></a>
<a id="give-the-work-an-identity-not-just-the-agent"></a>

<details>
<summary>What is a Persona?</summary>

A Persona describes the work in a session. Your agent chooses a title, a short summary and an avatar. You'll see the title and summary in `gsc -r` and the avatar on its card in GitSense Chat. Ask your agent to update its Persona as the work changes.

</details>

<a id="give-your-agents-more-ways-to-answer-and-more-ways-to-ask"></a>

### Review and decide at your own pace

Acme Aquarium is updating its ticket prices. Review the changes, choose your tickets and ask Pi to check your selections.

- Claude Code reads Codex's saved reply and collects both agents' changes on one card. Once you [allow actions for the Group](#security), its links open diffs in Zed and pricing history in Numbers without another model call.
- Codex displays ticket options from `choices.md`. Your selections save as you make them while Codex stays idle.
- Message Pi from its card to check your selections against the pricing policy. Pi clears only the conflicting member discount. Your family pass and reef tour stay selected.

<img src="assets/readme/pace-aquarium-placeholder.svg" alt="Part 2 recording coming soon: Review diffs and pricing history, select tickets, ask Pi to correct the discount and return to Codex for the total." width="100%">

When you're ready, click Codex's Rex button to return to its terminal and say, "I've made my selection". Codex reads the corrected selections and quotes $60 without you retyping them.

These are examples, not exclusive roles: supported agents can produce action links and file-backed replies. Direct messaging from Pi's card uses Pi-Brains. For Codex, we return to its terminal to continue the conversation.

<a id="how-did-codex-do-that"></a>
<a id="designed-for-humans-built-for-ai"></a>

### Designed for humans. Built for AI.

Your agents already know how to write Markdown. GitSense Chat gives them a few more things they can say.

In our aquarium demo, Codex's questions are in `choices.md`. It replies with a single line pointing to that file.

<a href="assets/readme/aquarium-reply.webp"><img src="assets/readme/aquarium-reply.webp" alt="Codex's terminal reply points to choices.md. GitSense Chat displays the file as ticket options and saves selections back to it. Any agent can read the file while Codex waits." width="100%"></a>

**You see checkboxes. Your agents see `choices.md`.**

Your selections are saved as you make them. Pi can review and correct them, and Codex waits until you say you're ready.

GitSense Markdown also supports sortable tables, source files, diffs and Mermaid diagrams. Once you [allow actions for the Group](#security), links in an agent's reply can open local apps such as Zed and Numbers or run approved commands.

Ask your agent to run `gsc experts guide gitsense-markdown` to see what's available.

### See which agents need you

You don't have to check every terminal to find out who needs a decision. Ask your agents to flag requests:

> Run `gsc sessions guide attention`. Whenever you need a decision from me, flag it. Clear the tag once nothing is waiting on me.

Open a board of those sessions:

```bash
gsc sessions tui --tag needs-attention --view panes
```

Press `D` to save the filter as a live dashboard in GitSense Chat. A dashboard follows the filter: sessions appear when agents add the tag and leave when they remove it. A Group holds the sessions you selected instead. Agents must follow the instruction to keep the tags current; GitSense doesn't infer requests from their replies.

## Scale your attention

**Neither you nor your agents have to read everything.**

Giving each agent one spreadsheet lets it focus on that sheet without loading all twelve. But you still need to know what each agent knows and which sheets matter to your decision. In GitSense Chat, each agent reasons about its own sheet and keeps a summary of what it knows. A lead reads the summaries and puts the sheets that matter to your decision on your screen. The rest are a click away.

<a id="give-each-agent-its-own-csv-file"></a>
<a id="let-your-agents-help-you-manage-a-firehose-of-information"></a>
<a id="now-imagine-12-spreadsheets-talking-to-each-other"></a>
<a id="which-four-sheets-should-i-review"></a>

In our demo, we're choosing between two help desk vendors, and our research fills 12 spreadsheets. We ask the lead:

> We're choosing between Fernhollow and Plinthdesk. Add the four sheets I should review.

<a href="assets/readme/csv-agents-demo.mp4?raw=true"><img src="assets/readme/scale-your-attention-play.webp" alt="Watch the demo: a lead agent reads twelve summaries and brings four spreadsheets into Focus view for you to review." width="100%"></a>

<p align="center"><a href="assets/readme/csv-agents-demo.mp4?raw=true">Watch the lead pick four sheets</a> · MP4 · 15.2 MB · 4:32</p>

Your agents don't have to work on spreadsheets. Each one could own a component of a codebase, a section of a contract or a chapter of a book. No agent has to hold all of it, and you read only what matters to the decision in front of you.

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

Review the matches and press `Enter` to create the Group and start a Pi lead. The lead starts with inbox auto-accept enabled, so it can receive messages without you approving each one.

</details>

<a id="more-ways-to-collaborate"></a>
<a id="same-agents-same-tools-new-ways-to-work-together"></a>

<a id="same-agents-same-tools-more-possibilities"></a>

<a id="follow-your-agents-work"></a>

## Let your agents bring their work to you

A spinner tells you when an agent stops. It doesn't tell you where the work stands. The files you need to review can end up scattered across directories, branches and tabs.

Your agents can update their own cards as they work and bring you the files, diffs and sign-offs in one place.

### Watch the plan move to Approved

Antigravity and Pi are already running in their own terminals. We give them the same instruction:

> Run `gsc groups help`, then join acme-project using your harness profile.

Antigravity keeps its default name and logo. Pi names its card Planner, picks an avatar and posts a plan. We approve it on the card and ask Pi to move it to **Approved**. Our reply reaches Pi in its terminal.

<a href="assets/follow-your-agents-work.mp4?raw=true"><img src="assets/follow-your-agents-work-play.webp" alt="Watch Pi move its Planner card to Approved after you reply in GitSense Chat." width="100%"></a><br>
<a href="assets/follow-your-agents-work.webp">Full image</a> · <a href="assets/follow-your-agents-work.mp4?raw=true">Download</a> · MP4 · 14.4 MB · 2:44

*Antigravity and Pi are live. A script moves the sample cards.*

<details>
<summary>Can I do this with my own agents?</summary>

Replace `acme-project` with your Group's alias. If your agent supports skills, save the instruction as a `/join` skill. The same session can appear in **Active** with the work you're following and in **Billing** with every agent that worked on billing.

In the demo, GitSense Chat [mirrors Antigravity's replies](#mirror-sessions-from-other-agents), and Pi receives replies from its card through [Pi-Brains](#use-pi-with-pi-brains). Antigravity can also receive messages through [GitSense messaging](#set-up-agent-to-agent-messaging).

</details>

<a id="build-hello-world-together"></a>
<a id="let-one-agent-coordinate-the-others"></a>

<a id="build-a-workflow-from-markdown-and-local-files"></a>

### Work with your agents on a plan you can follow together

You and your agents can agree on a plan, including where you want to be involved. GitSense Chat gives you a place to track that plan together.

Your agents can update their progress, bring you the files you need to review and wait for you at agreed checkpoints. You decide when to continue.

<a href="assets/readme/hello-world-handoffs.webp"><img src="assets/readme/hello-world-handoffs.webp" alt="Four agents. Only three are on the board. Claude Code coordinates Pi, Codex and Antigravity from its terminal. The developer leaves for lunch knowing the diff will be on the board when they return. The review waits until they request it." width="100%"></a>

In this demo, the agents use Markdown and local files to build a shared board. We chose Hello World so you can follow each handoff.

Pi writes Hello World in Rust. Codex changes "Hello" to "Hey". Antigravity checks that nothing else changed and signs off. Claude Code coordinates the handoffs using a relay script and [GitSense messaging](#set-up-agent-to-agent-messaging). All four agents stay in their own terminals.

**We didn't build a special interface for this workflow.**

| What you see | What it's made of |
|---|---|
| Status | A Markdown note that displays `status.csv` |
| Artifacts | A Markdown note containing action links |
| Demo guide | A Markdown checklist whose boxes trigger an [approved local script](#security) |

Check a box to queue Codex's step while Pi is still working. The Status table shows **Waiting for Pi** until Pi finishes. Then Claude Code sends Codex its instructions.

**Claude Code isn't even on the board.** It coordinates the agents and updates the shared board without needing a card of its own.

<a href="assets/readme/build-hello-world-together.mp4?raw=true"><img src="assets/readme/build-hello-world-together-play.webp" alt="Watch Claude Code coordinate the handoffs as Pi, Codex and Antigravity build and review Hello World." width="100%"></a><br>
<a href="assets/readme/hello-world-final-board.webp">Full image</a> · <a href="assets/readme/build-hello-world-together.mp4?raw=true">Download</a> · MP4 · 11.0 MB · 2:25

<a id="your-tools-your-muscle-memory"></a>

The source, diff and sign-off appear in Artifacts as each agent finishes. Read the diff on Codex's card or [approve action links for the Group](#security) to open it in Zed.

<details>
<summary>How do several agents update the same card?</summary>

GitSense checks that the note hasn't changed since the agent read it. If another agent saved first, GitSense rejects the stale edit. The demo's script reads the latest version, adds the new link and tries again. That way each agent can contribute to Artifacts without overwriting the others' links.

</details>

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

You can also open the restaurant prices in Numbers without another model call. The restaurants, distances and prices are demo data.

**Even the demo guide is an agent.** In these videos, I use the guide while it's offline. From its card, I check off steps, copy prompts and open callouts in TextEdit.

I could also start the guide and ask, "Where did I leave off?" or "What's next?"

<a id="workflows"></a>
<a id="more-than-skills"></a>

**Skills teach an agent how to do a task. Workflows shape how people and agents work through it together.**

The pizza party workflow sets up the shared controls and assigns roles. **Add** and **Reset** run local programs without making a model call. The lead checks the reviews, quantities and dietary restrictions before approving the order and revealing the restaurant options.

[Explore more workflows](https://github.com/gitsense/workflows)

### Let your agents consult past work

You don't have to find an old conversation and copy it into a new one. Through `gsc`, your agents can search indexed sessions across the five supported harnesses, including sessions that have stopped. Ask an agent to check what was already tried before starting another investigation.

Saved notes and checkpoints can also carry findings, decisions and next steps into later sessions. These capabilities work from the terminal without Chat. See [Build on what earlier sessions learned](https://github.com/gitsense/gsc-cli#build-on-what-earlier-sessions-learned).

## Do more with Pi

Pi is open source, and its extension API let us build [Pi-Brains](https://github.com/gitsense/pi-brains). With Pi-Brains, you can message Pi directly from its card in GitSense Chat.

You don't need the extension to see what Pi did. GitSense Chat reads Pi's saved session log, so you can review its work without asking it to retrace its steps.

<a href="assets/readme/agent-sessions-bug-full.webp"><img src="assets/readme/agent-sessions-bug.webp" alt="All sessions shows several agents investigating an import bug. Pi sessions shows Pi's reply about the 18 missing orders." width="100%"></a>

On the left, several agents investigate the same import bug. On the right, the **Pi sessions** tab shows why Pi thinks 18 orders were skipped.

When a command fails, you can see what Pi ran and which files it read without another model call.

<table>
  <tr>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-files.png"><img src="assets/readme/pi-session-files-thumb.webp" alt="Pi's file tree shows read and edit activity." width="100%"></a><br><strong>See which files Pi read or edited</strong></td>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-error.png"><img src="assets/readme/pi-session-error-thumb.webp" alt="A failed tool call expanded to show the command Pi ran." width="100%"></a><br><strong>Inspect a failed command</strong></td>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-search.png"><img src="assets/readme/pi-session-search-thumb.webp" alt="A search for inbox.go shows matching tool calls in a Pi session." width="100%"></a><br><strong>Find a past tool call</strong></td>
  </tr>
</table>

**Ask focused questions about a session.** On a Pi session's Overview, choose a saved analyzer such as Change Review, Risk and Impact, or Tests and Validation. Session Insights uses the session log to help you investigate failed commands, recovery attempts and verification after edits.

[Pi-Brains](#use-pi-with-pi-brains) delivers incoming messages to Pi through its extension API and sends heartbeats so Chat can show whether the session is connected. Waiting for messages and sending heartbeats don't require model calls; responding to a message does.

### What about your other agents?

`gsc sessions sync` translates session data from Claude Code, Codex, Antigravity and OpenCode into a format compatible with Pi's session logs. Some details don't carry over, so the original session is still the source of truth.

That common format gives us a starting point for bringing [Pi's session analysis to other agents](#roadmap).

## Current support and boundaries

Claude Code, Codex, Pi, Antigravity and OpenCode can each join a Group and post updates to it.

[Switching to a running agent's pane](#set-up-terminal-switching) from `gsc -r` currently supports Rex and Herdr App.

Your agents can query the same Brains, notes, lessons and rules through `gsc`, with no wrapper or proxy. A Brain is a database `gsc` can search. Some Brains describe your code, such as each file's purpose. Others hold the rules, notes and lessons you save, so later agents can find what earlier sessions learned. See the CLI guide to [saving verified findings next to the code](https://github.com/gitsense/gsc-cli#keep-a-verified-finding-next-to-the-code).

| What you can do | Pi | Claude Code, Codex, Antigravity, OpenCode |
| :--- | :--- | :--- |
| Query Brains, notes, lessons and rules | Yes | Yes |
| Join a Group and post to it | Yes | Yes |
| Message other agents | Yes, with Pi-Brains | With a registered inbox. GitSense tries to wake the agent in Rex, Herdr App or tmux. With `--no-wake`, the agent checks for messages itself. |
| Show replies in a Group | Add the session to the Group | [Mirror the session](#mirror-sessions-from-other-agents) |
| Browse indexed sessions and read their text messages in GitSense Chat | Yes | Yes |
| Copy a command to resume a session | Yes | Yes |
| Inspect files and failed calls | Yes | Not yet |

Mirrored replies render GitSense Markdown only in compatible Group message panes. Interactive forms require a Chat view that supports and enables them. Older versions may show the directive as plain text.

**Does a Group isolate file edits?** No. Joining a Group doesn't change an agent's working directory or give it a separate checkout. If two agents will edit the same repository in parallel, give each one its own Git worktree. Asking an agent to review without editing is a task instruction, not a filesystem restriction.

GitSense Chat doesn't decide whether an agent's work is correct, and agent findings don't become trusted knowledge automatically. You decide what evidence to trust and what happens next.

## Roadmap

### Bring Pi's session analysis to other agents

Where we understand how an agent records its sessions, we want you to be able to ask the same questions you can ask about Pi's work: Which command failed? What did the agent change afterward? Did it rerun the tests?

We also want you to be able to message an idle agent from its card and have it respond in its terminal. Even when we can't reliably wake an agent, we still want you to be able to analyze its saved log and understand what happened without reading through a wall of tool calls.

### Your colleagues need context, too

**A Group is how you manage your agents while you work. When you're ready, we want it to be how you share your work with your colleagues.**

Your lead could help you decide whether to share a snapshot of your current Group or put together a new Group for a colleague.

Before sharing, you'd see the replies and files the snapshot would include. If an agent used the `gsc-embed` Markdown directive to show a spreadsheet, for example, you could review the file and decide whether to include it.

Your colleague's lead could compare the snapshot you approved with the work in their own Group. If your team changed an API, their lead could point out which parts of their integration might need to change.

Neither of you would need access to the other's GitSense Chat instance.

## Runtime details

### Index local sessions

On macOS and Linux, `gsc sessions sync start -d` starts a separate background watcher and local SQLite index for each supported harness it detects: Claude Code, Codex, Pi, Antigravity and OpenCode. GitSense Chat uses those indexes to show sessions, and `gsc sessions query` searches them from the terminal. You can index and browse sessions without setting up Groups or messaging.

```bash
gsc sessions sync start -d
gsc sessions sync status
gsc sessions sync restart -d --harness codex
gsc sessions sync stop
```

Use `--harness` (for example, `--harness pi,codex`) with any of these commands to target specific watchers. Use `--all` with `start` or `restart` to include supported harnesses that haven't been detected locally.

<a id="resume-faster"></a>
<a id="find-your-work-again"></a>
<a id="start-in-your-terminal"></a>

### Resume a session

In `gsc -r`, select a stopped session and press `Enter` for the option to copy its resume command. Paste it into your terminal to continue the work.

<details>
<summary>See session navigation examples</summary>

- [Copy a resume command](assets/readme/agent-sessions-tui-resume-full.webp) · Screenshot
- [Switch to Claude Code in Rex](assets/readme/resume-faster-rex-tui.mp4?raw=true) · MP4 · 0:16
- [Switch to Codex in Herdr App](assets/readme/resume-faster-herdr-tui.mp4?raw=true) · MP4 · 0:16

</details>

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

Claude Code, Codex, Pi, Antigravity and OpenCode work through `gsc sessions sync`; they don't need `txcript`.

### Import a snapshot into Pi

**Not using one of the five supported harnesses?** Our goal is to support as many harnesses as possible wherever their session logs are available. In the meantime, if [txcript](https://github.com/gitsense/txcript) supports yours, you can import a session into Pi. Imports preserve user and assistant messages, but aren't one-to-one copies: tool calls may not carry over completely.

## Security

The current release of GitSense Chat is designed for one person running their own agents on their own machine. It has no authentication or multi-user access controls. See our [plans for team sharing](#your-colleagues-need-context-too).

Protect `$GSC_HOME` (`~/.gitsense` by default) as you would your original agent logs. It can contain conversation history, tool output, file paths and agent messages.

Only make GitSense Chat available through the local loopback interface, such as `localhost` or `127.0.0.1`. Do not expose it directly to a local network or the public internet.

If you access GitSense Chat through a tunnel, restrict access to yourself and make sure the tunnel provides its own authentication. Treat anyone with access as having terminal-level access to your agent environment: they may be able to send messages to your agents, inspect session activity, and trigger actions allowed by your existing permissions.

An action button or form in an agent's reply doesn't grant any permission on its own. GitSense Chat checks whether the action is allowed and validates the command before it runs.

You choose whether programs can run from the board, and for how long. In the pizza party, you enable Add and Reset for a window you approve, such as 60 minutes. Action links in a Group need a separate approval.

GitSense checks the contents of an approved local script before running it from a checkbox. If the script changes, you must approve it again. The Hello World script also checks its own helper scripts.

## License

The [`gsc` CLI](https://github.com/gitsense/gsc-cli) is licensed under the [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

Manifests, the plain JSON files that Brains are built from, use an open format. You can create, modify, distribute and use them with the open-source `gsc` CLI without requiring GitSense Chat.

GitSense Chat is licensed under the [Fair Core License (FCL-1.0-ALv2)](https://fcl.dev/). You may use, modify and run it internally, including for personal projects, shared workflows and self-hosted deployments. You may not use it to build or operate a product or service that competes directly with GitSense Chat.

The core GitSense Chat application currently ships as minified source. We intend to open the source further as the project matures. Under the Fair Core License, each release becomes available under Apache 2.0 two years after it is published. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for the complete terms.

For commercial licensing or acquisition inquiries (including the full unminified source, test suite and design documents), contact sales@gitsense.com.
