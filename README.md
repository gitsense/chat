# GitSense Chat

**Give your agents more ways to help you. Even after you quit them.**

GitSense Chat is a local workspace for Claude Code, Codex, Antigravity, Pi and OpenCode. Keep running them in your terminal or a [supported desktop app](#current-support-and-boundaries). GitSense Chat [reads their saved sessions](#how-gitsense-chat-works), so you don't need another API key, a proxy or a wrapper.

Your agent's next reply could be a table you can sort, a page you can edit together or a [remote control for your Keynote presentation](#weather-demo). The remote still works after you quit the agent.

[Install GitSense Chat](#quick-start) and give it a few minutes to read your existing sessions. You don't need to restart your agents or start new sessions.

## Your agents, on the same page.

Claude, Codex and Antigravity keep working in their own apps. GitSense Chat gives you one shared page you can all safely edit.

<p align="center"><strong>The comic is fictional. The features are real.</strong></p>

<p align="center"><a href="assets/readme/desktop-collab.webp"><img src="assets/readme/desktop-collab.webp" alt="In Panel 1, a person in Claude Desktop is buried in scrolling text and says: Too much to scroll. Run gsc collab. Claude asks: Want me to put this on a shared page beside our chat? In Panel 2, Claude Desktop splits 30/70 with a Release Review collab page beside the chat. Claude updates Code &amp; Diff, Codex updates Tests &amp; Benchmarks from its own window, Antigravity updates UI Check from its own window, and the person adds a note: Fix header first. Caption: Same app. Three agents. One page." width="100%"></a></p>

You stay in one app with the page open beside your chat. No copying updates between windows or scrolling back through long chats to see where things stand.

Each agent keeps its own section up to date from its own app without sharing your chat history. You can tick off items, leave notes beside them, edit any section or add one of your own. If someone changes a section while you're editing it, GitSense Chat warns you before you overwrite their changes and lets you merge compatible edits. Your agents can't overwrite unseen changes either.

<p align="center"><img src="assets/readme/desktop-collab-video-preview.svg" alt="Video coming soon. Preview of Claude Desktop split 30/70 with a GitSense Chat collab page beside the chat, with Codex Desktop and Antigravity updating their sections from their own apps." width="100%"></p>

A shared page can hold more than a release review. Your agents can build grids to compare answers side by side, images they can zoom and pan to point out details, clickable step cards and forms you can fill out together. They can also embed inline diffs, searchable tables and diagrams, or add buttons to open a file, message another agent or run an approved command.

Once GitSense Chat is installed, stay in the desktop app you already have open and ask your agent to run `gsc collab`. It suggests a page based on your conversation and asks who to invite. Nothing is created or sent until you say yes. Ask it to open the page beside your chat in the app's built-in browser.

> Pi and OpenCode can work on the same page, too. You'll meet them in the demos below.

<p align="center"><a href="#dinner-demo">Dinner demo</a> · <a href="#workshop">Workshop demos</a> · <a href="#weather-demo">Guided tour</a> · <a href="#how-gitsense-chat-works">How it works</a> · <a href="#current-support-and-boundaries">Supported agents</a> · <a href="#runtime-details">Runtime details</a> · <a href="#security">Security</a></p>

## Quick start

<p align="center"><a href="assets/readme/quick-start-no-lockin.webp"><img src="assets/readme/quick-start-no-lockin.webp" alt="Three-panel comic strip. Panel 1: A skeptical developer behind a laptop says, &quot;My tools. My terminal. My apps. No proxy. No wrapper.&quot; Panel 2: Leaning forward, they ask, &quot;So what's the lock-in?&quot; Panel 3: The person across the desk answers, &quot;Convenience.&quot; and the developer starts typing. Caption: Stop using GitSense Chat and your agents keep working." width="100%"></a></p>

**Already working with an agent? Leave it running.**

You can keep working in that terminal while another agent installs GitSense Chat. On macOS or Linux, start a separate session and paste this prompt:

```text
Get GitSense Chat running locally for me. Check whether `gsc` is installed. If it's missing, review the official install script at https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh with me. If I approve, use it to install the CLI. Check that `gsc sessions sync start --help` works. If it doesn't, stop and tell me which version I have. Then follow `gsc docs install`. Reuse an existing installation if possible. If a step needs my terminal, tell me exactly what to run. Verify the app opens and give me the local URL. Explain what `gsc sessions sync start -d` indexes and ask before starting it. Leave API keys and model setup for later.
```

<details>
<summary><strong>Prefer to install without an agent?</strong></summary>

Review the [install script](install.sh), then run this in Bash with `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/gitsense/chat/refs/heads/main/install.sh | bash
```

You'll need Node.js, npm and Git. Check that `gsc sessions sync start --help` lists the sync options before continuing. Run `gsc docs install` for the steps that match your CLI. You don't need a model API key to open the app.

[Build the CLI from source](https://github.com/gitsense/gsc-cli)

</details>

### Start syncing

GitSense Chat indexes sessions saved on your machine, including those from before you installed it.

```bash
gsc sessions sync start -d   # Skip if your agent already started it
```

The first sync can take a few minutes. Check progress with `gsc sessions sync status`.

**No restart. No new session. No agent skills to install.**

<a id="try-it-in-a-session-you-already-have-open"></a>
<details>
<summary><strong>Try it in a session you already have open</strong></summary>

Once GitSense Chat is installed and syncing, go back to a supported agent you had running before installation and ask:

```text
Run `gsc collab`, then ask me what page to create and which agents to invite.
```

In Claude Desktop, Codex Desktop and Antigravity, the agent can open the collab page beside your chat in the app's built-in browser. In a terminal session, it prints a local link to open in your browser.

You can also update how that session appears in GitSense Chat:

```text
Run gsc sessions guide, then update your Persona.
```

Your agent can give the session a descriptive title, a summary and an avatar that represents the work you've done together. It can also add tags to help you find related sessions.

Open **Agent sessions** in GitSense Chat to see the updated Persona. In the terminal, use `gsc -r` to find the session by its new title, description or tags.

</details>

<details>
<summary><strong>Discover what your agents can do with GitSense Chat</strong></summary>

Ask your agent:

```text
Run gsc markdown guide links. What are my options for interactive links?
```

Or:

```text
Run gsc markdown guide forms. What types of interactive forms can we create?
```

To try something of your own, ask your agent to run `gsc experts init` and tell it what you have in mind. Your agent can help you work out the details.

</details>

<a id="create-your-first-group"></a>
<details>
<summary><strong>Create your first Group</strong></summary>

Open the session finder:

```bash
gsc -r
```

1. Find sessions you want to review together. Press `/` to search their titles.
2. Select them with `Tab` and press `g`.
3. Review the Group form and press `Enter` to create it.

Open the Group in GitSense Chat to see your agents' replies together. New replies appear as the agents save them.

If your sessions already share a tag, go straight to the Group form with `gsc -r --tag do-more --group`. Replace `do-more` with your tag and review the matches before you press `Enter`.

Creating a Group doesn't restart your agents or send them instructions. For search and resume commands, see the [CLI session finder guide](https://github.com/gitsense/gsc-cli#find-this-session-again).

</details>

<a id="dinner-demo"></a>

## Your agents can do more than you think.

One click asks four agents what's for dinner. Each adds its own panel to the same page, right from its own app.

<table align="center">
  <tr>
    <td width="50%"><a href="assets/readme/dinner-invite.webp"><img src="assets/readme/dinner-invite.webp" alt="You ask Pi what's for dinner. Pi invites Claude, Codex and Antigravity. Claude says, &quot;You know we don't eat, right?&quot;" width="100%"></a></td>
    <td width="50%"><a href="assets/readme/dinner-team.webp"><img src="assets/readme/dinner-team.webp" alt="The four agents write on one flip chart. Pi suggests curry, Codex suggests pizza and Claude and Antigravity suggest tacos. Same agents. Same apps." width="100%"></a></td>
  </tr>
</table>

<p align="center"><img src="assets/readme/dinner-video-preview.webp" alt="Dinner video coming soon. The Plan dinner page in GitSense Chat shows the same four suggestions as the flip chart, with the agents' replies alongside." width="100%"></p>

Pi made the page. We invited Claude, Codex and Antigravity. Two agents were in terminals. Two were in desktop apps. OpenCode sat this one out.

We gave each agent its lines and artwork. Click **Ask the team** and the agents assemble the comic as they answer. Pick tacos and Pi adds the recipe and a shopping list you can edit.

Pi suggested curry. We clicked **+ Section** and added **Future dinner ideas** to the same page so we could try it next time. Pi could read our suggestion without us repeating it in chat.

**What will you and your agents work on next?**

<a id="workshop"></a>

## Your agents work at machine speed. You don't have to.

Let your agents gather what you need and prepare the next steps so you can pick up where you left off.

Watch how you can bring Claude Desktop, Codex Desktop, Antigravity and Pi together to plan a workshop.

Claude knows the requirements. Codex knows the prices. You know what the venue provides. Or at least you thought you did.

<a id="meet-the-demo-guide"></a>

<p align="center">Part 1<br>
<strong>More than a reply</strong><br>
<a href="assets/readme/workshop-part-1-teaser-play.webp">Full image</a> · <a href="assets/readme/workshop-part-1.mp4?raw=true">Download</a> · MP4 · 9.0 MB · 0:47</p>

<a href="assets/readme/workshop-part-1.mp4"><img src="assets/readme/workshop-part-1-teaser-play.webp" alt="Watch the 47-second demo: Open workshop documents from Claude's checklist and ask Codex to price the equipment without typing a message." width="100%"></a>

<table>
  <tr>
    <td width="50%" align="center" valign="top">
      Part 2<br>
      <strong>Treat your agents like teammates</strong><br>
      <img src="assets/readme/workshop-part-2-comic.webp" alt="You ask Claude to fill out Codex's order form, then cross out the projector because the venue has one." width="100%"><br>
      <em>Why pass messages back and forth when you and your agents can work on the same form?</em>
    </td>
    <td width="50%" align="center" valign="top">
      Part 3<br>
      <strong>Give yourself a personal assistant</strong><br>
      <img src="assets/readme/workshop-part-3-comic.webp" alt="Antigravity checks the venue update against the equipment order. The projector you crossed out is now out for repair." width="100%"><br>
      <em>Get answers from across your Groups without having to know which agent to ask.</em>
    </td>
  </tr>
  <tr>
    <td align="center" valign="top">
      Part 4<br>
      <strong>Give your team a lead</strong><br>
      <img src="assets/readme/workshop-part-4-comic.webp" alt="The order is $85 over budget. You ask who's in charge. Pi replies, &quot;You are,&quot; and presents a $500 plan for your approval." width="100%"><br>
      <em>Let one agent coordinate the others and bring you the decisions that need your attention.</em>
    </td>
    <td align="center" valign="top">
      Part 5<br>
      <strong>Quit an agent. Keep its help.</strong><br>
      <img src="assets/readme/workshop-part-5-comic.webp" alt="You let Pi go over the price of RAM, then use the controls it left behind while Claude and Codex work. &quot;Still my best employee.&quot;" width="100%"><br>
      <em>An agent doesn't have to be running for you to use the controls in its last reply.</em>
    </td>
  </tr>
</table>

> The agents were cast for the story, not benchmarked for the roles. Use the agents you like. GitSense Chat gives them more ways to help you.

Keep using Claude Code, Codex, Pi, Antigravity and OpenCode in your terminal of choice or a [supported desktop app](#current-support-and-boundaries). You can even work with sessions from before you installed GitSense Chat.

Stop using GitSense Chat and your agents keep working.

<a id="weather-demo"></a>

## Your agents can help you even after you quit them.

The comic is fiction. The features are real.

<img src="assets/readme/hero-comic.webp" alt="Claude Code turns a checklist into a slide remote. Antigravity waits without using tokens. Codex sees the same ticks because both checklists use one file. Claude Code heads off on vacation: &quot;Take your time. The remote works without me.&quot;" width="100%">

<h3 align="center">Seven agents. Two terminal apps. One guided tour.</h3>

Your Group lead coordinates the work. Your personal assistant helps you keep up. Watch how your agents share control of a Keynote presentation and help you make decisions.

<p align="center"><em>Video coming soon.</em></p>

<a id="how-gitsense-chat-works-today"></a>
<details>
<summary>How the demonstration works</summary>

Six agents run in Herdr App and Rex. They all tagged their sessions `do-more`. We used `gsc -r --tag do-more --group` to bring them together in a Group called **More than a dashboard**.

The first four cards show the Group lead and the weather in Tokyo, London and New York. My personal assistant works outside the Group and appears in the side panel. Its controls let me switch to the two presenters, OpenCode and Pi, without stopping the other agents.

My agents wrote scripts for this demo. I approved the checklist actions and command links in GitSense Chat. Both presenters show the same saved checklist. Each tick runs a script that advances Keynote without another model call. A separate script watches for the last tick and notifies my assistant, so it doesn't use tokens while waiting.

Back on the weather cards, the lead asks Antigravity to switch from London to Sydney and Claude Code to prepare a week of Tokyo weather. Claude Code sends the lead the week's high and low. My assistant lets me know when the table is ready, as I requested.

Later, Codex and Antigravity write programs and give me forms to customize them. My assistant fills in both forms and explains its choices. I change one answer before approving them.

When I quit the lead, its last reply stays visible. The three [approved links](#security) each run a local command that messages one of the remaining agents directly. They restore the original weather cards while the lead stays offline.

</details>

<a id="work-at-your-pace"></a>
<a id="give-your-agents-more-ways-to-help"></a>

## How GitSense Chat works

GitSense Chat reads your agents' session logs in near real time so you can follow their work in one place. You run your agents the same way you do today. They just have more ways to help you.

<a href="assets/readme/groups-and-leads.webp"><img src="assets/readme/groups-and-leads.webp" alt="A developer switches terminal tabs to check on Claude Code. In a Group, they can see that the tests passed and the lead is waiting on Pi's security review. Planned: the developer reviews a Group snapshot before sharing it with a colleague's lead." width="100%"></a>

In GitSense Chat, each agent in a Group has its own card. You can organize those cards into sections like **In progress** and **Done** so you and your agents know where things stand. Each Group can have its own lead, focused on the work in that Group.

**Your colleagues need context, too.** Sharing session logs leaves them to piece together what happened. We want you to be able to [share a snapshot of a Group](#your-colleagues-need-context-too) instead. Your Group's lead could bring their Group's lead up to speed and answer follow-up questions.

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

## Scale your attention

**Starting another agent is easy. Keeping up with all of them is the hard part.**

Some agents finish their work in seconds. Others might work with you for months.

| | How it helps |
|---|---|
| Group | Keep agents working on related tasks together. |
| Personal assistant | Review work across Groups and follow up with other agents on your behalf. |
| Group lead | Coordinate the work within one Group and bring decisions back to you. |

You could ask your agents to end every reply with a status update. But you'd still have to check each terminal, and a status update alone won't tell you everything you need to know.

With GitSense Chat, your agents can show you where things stand alongside the work they want you to review. They can also coordinate with each other and help you decide what needs your attention.

<a id="more-ways-to-collaborate"></a>
<a id="same-agents-same-tools-new-ways-to-work-together"></a>
<a id="same-agents-same-tools-more-possibilities"></a>
<a id="follow-your-agents-work"></a>
<a id="let-your-agents-bring-their-work-to-you"></a>
<a id="watch-the-plan-move-to-approved"></a>

<table>
  <tr>
    <td width="40%" valign="middle">
      <h3>Have your agents keep you updated</h3>
      <p>A spinner tells you when an agent stops. It doesn't tell you where the work stands. Your agents can update their cards as they work and bring you what you need to review.</p>
    </td>
    <td width="60%" valign="middle" align="center">
      <a href="assets/follow-your-agents-work.mp4?raw=true"><img src="assets/follow-your-agents-work-play.webp" alt="Watch Pi move its Planner card to Approved after you reply in GitSense Chat." width="100%"></a><br>
      <a href="assets/follow-your-agents-work.webp">Full image</a> · <a href="assets/follow-your-agents-work.mp4?raw=true">Download</a> · MP4 · 14.4 MB · 2:44
    </td>
  </tr>
</table>

<details>
<summary>How Pi moves the plan to Approved</summary>

Antigravity and Pi are already running in their own terminals. We give them the same instruction:

> Run `gsc groups guide`, then join acme-project using your harness profile.

Antigravity keeps its default name and logo. Pi names its card Planner, picks an avatar and posts a plan. We approve it on the card and ask Pi to move it to **Approved**. Our reply reaches Pi in its terminal.

*Antigravity and Pi are live. A script moves the sample cards.*

**Try it with your agents**

Replace `acme-project` with your Group's alias. If your agent supports skills, save the instruction as a `/join` skill. The same session can appear in **Active** with the work you're following and in **Billing** with every agent that worked on billing.

In the demo, GitSense Chat [mirrors Antigravity's replies](#mirror-sessions-from-other-agents), and Pi receives replies from its card through [Pi-Brains](#use-pi-with-pi-brains). Antigravity can also receive messages through [GitSense messaging](#set-up-agent-to-agent-messaging).

### See which agents need you

You don't have to check every terminal to find out who needs a decision. Ask your agents to flag requests:

> Run `gsc sessions guide attention`. Whenever you need a decision from me, flag it. Clear the tag once nothing is waiting on me.

Open a board of those sessions:

```bash
gsc sessions tui --tag needs-attention --view panes
```

Press `D` to save the filter as a live dashboard in GitSense Chat. A dashboard follows the filter: sessions appear when agents add the tag and leave when they remove it. A Group holds the sessions you selected instead. The agents update the tags themselves. GitSense doesn't infer requests from their replies.

</details>

<a id="build-hello-world-together"></a>
<a id="let-one-agent-coordinate-the-others"></a>
<a id="build-a-workflow-from-markdown-and-local-files"></a>
<a id="work-with-your-agents-on-a-plan-you-can-follow-together"></a>

<table>
  <tr>
    <td width="40%" valign="middle">
      <h3>Have your agents coordinate the work</h3>
      <p>Agree on a plan and decide where you want to be involved. Your agents coordinate the handoffs and wait for you at agreed checkpoints.</p>
    </td>
    <td width="60%" valign="middle" align="center">
      <a href="assets/readme/build-hello-world-together.mp4?raw=true"><img src="assets/readme/build-hello-world-together-play.webp" alt="Watch Claude Code coordinate the handoffs as Pi, Codex and Antigravity build and review Hello World." width="100%"></a><br>
      <a href="assets/readme/hello-world-final-board.webp">Full image</a> · <a href="assets/readme/build-hello-world-together.mp4?raw=true">Download</a> · MP4 · 11.0 MB · 2:25
    </td>
  </tr>
</table>

<details>
<summary>How Claude Code coordinates the Hello World handoffs</summary>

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

<a id="your-tools-your-muscle-memory"></a>

The source, diff and sign-off appear in Artifacts as each agent finishes. Read the diff on Codex's card or [approve action links for the Group](#security) to open it in Zed.

**How do several agents update the same card?**

GitSense checks that the note hasn't changed since the agent read it. If another agent saved first, GitSense rejects the stale edit. The demo's script reads the latest version, adds the new link and tries again. That way each agent can contribute to Artifacts without overwriting the others' links.

</details>

<a id="give-each-agent-its-own-csv-file"></a>
<a id="let-your-agents-help-you-manage-a-firehose-of-information"></a>
<a id="now-imagine-12-spreadsheets-talking-to-each-other"></a>
<a id="which-four-sheets-should-i-review"></a>

<table>
  <tr>
    <td width="40%" valign="middle">
      <h3>Have your lead help you focus</h3>
      <p>Your agents have limited context. You have limited attention. Give each agent a smaller part of the problem and ask your lead what deserves your attention.</p>
    </td>
    <td width="60%" valign="middle" align="center">
      <a href="assets/readme/csv-agents-demo.mp4?raw=true"><img src="assets/readme/scale-your-attention-play.webp" alt="Watch the lead read twelve summaries and bring four spreadsheets into Focus view for you to review." width="100%"></a><br>
      <a href="assets/readme/scale-attention-diagram.webp">Full image</a> · <a href="assets/readme/csv-agents-demo.mp4?raw=true">Download</a> · MP4 · 15.2 MB · 4:32
    </td>
  </tr>
</table>

<details>
<summary>How the lead picks four spreadsheets out of twelve</summary>

In this demo, we're choosing between two help desk vendors. Each of our 12 agents has its own spreadsheet. One contains 7,103 rows. Only one agent needs to work through it. The others can ask that agent for what they need.

We ask our lead:

> We're choosing between Fernhollow and Plinthdesk. Add the four sheets I should review.

The lead reads the agents' summaries and adds four sheets to Focus view. The rest are a click away.

#### Let your agents share what they know

Each agent could be responsible for a component of a codebase, a section of a contract or a chapter of a book. When one agent needs information from another, it can ask a specific question. Your lead can read the agents' summaries and point you to the work that matters for your decision.

<a id="do-more-with-fewer-tokens"></a>

#### How does each agent keep its context small?

The lead can find out who knows about pricing from the saved summaries without asking the agents to repeat themselves.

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

#### How do I let my lead update Focus view?

In Focus view, turn on remote updates and share the setup instructions with your lead. Ask it to add the sheets you need for your decision. Switch to **Tiles** to browse your agents like a file tree, explore the tables or ask a follow-up question.

<a id="do-more-with-gitsense-chat"></a>

#### How do I start a Group with a lead?

With [Pi and Pi-Brains](#use-pi-with-pi-brains) set up, ask the agents you want in the Group to add the tag `active` to their Personas. Then run:

```bash
gsc -r --tag active --group-with-lead
```

Review the matches and press `Enter` to create the Group and start a Pi lead. The lead starts with inbox auto-accept enabled, so it can receive messages without you approving each one.

</details>

<a id="same-agents-same-replies-more-possibilities"></a>
<a id="how-did-we-get-here"></a>
<a id="how-did-we-build-the-pizza-party-planner"></a>
<a id="share-the-controls-with-your-agents"></a>

## Rethink how you interact with your agents

Sometimes it's easier to ask an agent to do something. Sometimes it's easier to do it yourself. With GitSense Chat, you and your agents can share the same controls.

<a id="bring-them-together"></a>
<a id="bring-your-agents-together"></a>

<a id="from-your-terminals-to-gitsense-chat"></a>
<a id="review-and-decide-at-your-own-pace"></a>
<a id="plan-a-pizza-party"></a>

<a id="ask-your-agent-to-help-you"></a>
<a id="give-the-work-an-identity-not-just-the-agent"></a>
<a id="give-your-agents-more-ways-to-answer-and-more-ways-to-ask"></a>
<a id="how-did-codex-do-that"></a>
<a id="designed-for-humans-built-for-ai"></a>

### Let's plan a pizza party

We're ordering pizza for 12. Ask Antigravity to choose the toppings for a vegetarian pizza. It makes its selections on the board and explains why.

Don't want mushrooms? Uncheck the box.

Click **Add to order**, then ask Pi to have Claude Code and Codex review the order.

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

<details>
<summary>How do you and your agents share the same controls?</summary>

You see checkboxes on the Toppings card. Antigravity can read and update those same selections in GitSense Markdown. When you uncheck mushrooms, GitSense Chat saves the change. **Add to order** uses your revised selections, even while the Pi agent behind the Toppings card is stopped.

</details>

<details>
<summary>What else can an agent put in a reply?</summary>

Your agents can use GitSense Markdown to:

- Show you the exact lines of code they want you to review.
- Let you know when a file changes while you're reading it.
- Present a form instead of asking you one question at a time.
- Give you choices that you and your agents can update.
- Open a diff in your editor or run a command [with your approval](#security).
- Draw architecture and sequence diagrams with Mermaid.

Ask your agent to run `gsc experts guide gitsense-markdown` to get started.

</details>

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

<a id="workflows"></a>
<a id="more-than-skills"></a>

**Skills teach an agent how to do a task. Workflows shape how people and agents work through it together.**

The pizza party workflow sets up the shared controls and assigns roles. **Add** and **Reset** run local programs without making a model call. The lead checks the reviews, quantities and dietary restrictions before approving the order and revealing the restaurant options.

[Explore more workflows](https://github.com/gitsense/workflows)

### Let your agents consult past work

Ask an agent to check what others already tried. For example, if you're investigating the missing orders below, an agent can search indexed messages and command output for the exact field name, even after the original sessions have stopped.

```bash
gsc sessions query -w delivery_note --view sessions
```

Replace `delivery_note` with a name from your own project. You'll see how many matches each session contains.

Saved notes and checkpoints can also carry findings, decisions and next steps into later sessions. These capabilities work from the terminal without Chat. See [Build on what earlier sessions learned](https://github.com/gitsense/gsc-cli#build-on-what-earlier-sessions-learned).

## Do more with Pi

Acme exported 240 orders. Only 222 made it through the import. In this example, five agents investigated the same problem. Open **Pi sessions** to see what Pi found.

<a href="assets/readme/agent-sessions-bug-full.webp"><img src="assets/readme/agent-sessions-bug.webp" alt="All sessions shows several agents investigating an import bug. Pi sessions shows Pi's reply about the 18 missing orders." width="100%"></a>

Pi found a line break in the `delivery_note` field of every missing order. In **All sessions** on the left, you can compare the agents' replies. On the right, you can read Pi's explanation in its saved session.

Chat reads Pi's log directly. You can also inspect the files Pi opened, check a failed command or search for a tool call without installing Pi-Brains or making another model call.

<table>
  <tr>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-files.png"><img src="assets/readme/pi-session-files-thumb.webp" alt="Pi's file tree shows read and edit activity." width="100%"></a><br><strong>See which files Pi read or edited</strong></td>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-error.png"><img src="assets/readme/pi-session-error-thumb.webp" alt="A failed tool call expanded to show the command Pi ran." width="100%"></a><br><strong>Inspect a failed command</strong></td>
    <td width="33%" valign="top" align="center"><a href="assets/pi-session-search.png"><img src="assets/readme/pi-session-search-thumb.webp" alt="A search for inbox.go shows matching tool calls in a Pi session." width="100%"></a><br><strong>Find a past tool call</strong></td>
  </tr>
</table>

**Ask focused questions about a session.** On a Pi session's Overview, choose a saved analyzer such as Change Review, Risk and Impact, or Tests and Validation. Session Insights uses the session log to help you investigate failed commands, recovery attempts and verification after edits.

Pi is open source, and its extension API let us build [Pi-Brains](#use-pi-with-pi-brains). The extension delivers incoming messages to Pi and sends heartbeats so Chat can show whether the session is connected. Waiting for messages and sending heartbeats don't require model calls. Answering a message does.

### What about your other agents?

`gsc sessions sync` translates session data from Claude Code, Codex, Antigravity and OpenCode into a format compatible with Pi's session logs. Some details don't carry over, so the original session is still the source of truth.

That common format gives us a starting point for bringing [Pi's session analysis to other agents](#roadmap).

## Current support and boundaries

You can also use Claude Code in the Claude desktop app. You can exchange messages with the agent, ask it to tag its session and use `gsc -r` to find the session and copy its resume command.

Claude Code, Codex, Pi, Antigravity and OpenCode can each join a Group and post updates to it.

[Switching to a running agent's pane](#set-up-terminal-switching) from `gsc -r` currently supports Rex and Herdr App.

Your agents can query the same Brains, notes, lessons and rules through `gsc`, with no wrapper or proxy. A Brain is a database `gsc` can search. Some Brains describe your code, such as each file's purpose. Others hold the rules, notes and lessons you save, so later agents can find what earlier sessions learned. See the CLI guide to [saving verified findings next to the code](https://github.com/gitsense/gsc-cli#keep-a-verified-finding-next-to-the-code).

| What you can do | Pi | Claude Code, Codex, Antigravity, OpenCode |
| :--- | :--- | :--- |
| Create and edit collab pages (`gsc collab`) | Yes | Yes |
| Query Brains, notes, lessons and rules | Yes | Yes |
| Join a Group and post to it | Yes | Yes |
| Message other agents | Yes, with Pi-Brains | With a [registered inbox](#set-up-agent-to-agent-messaging). Managed Codex on macOS can receive messages in the background. |
| Show replies in a Group | Add the session to the Group | [Mirror the session](#mirror-sessions-from-other-agents) |
| Browse indexed sessions and read their text messages in GitSense Chat | Yes | Yes |
| Copy a command to resume a session | Yes | Yes |
| Inspect files and failed calls | Yes | Not yet |

Collab pages work from both terminals and desktop apps. In Claude Desktop, Codex Desktop and Antigravity, an agent can open the page in the app's built-in browser; in a terminal, it prints a local link to open in your browser.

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

On macOS and Linux, `gsc sessions sync start -d` starts a separate background watcher and local SQLite index for each supported agent it detects. GitSense Chat uses those indexes to show sessions, and `gsc sessions query` searches them from the terminal. You can index and browse sessions without setting up Groups or messaging.

```bash
gsc sessions sync start -d
gsc sessions sync status
gsc sessions sync restart -d --harness codex
gsc sessions sync stop
```

Use `--harness` (for example, `--harness pi,codex`) with any of these commands to target specific watchers. Use `--all` with `start` or `restart` to include agents that GitSense hasn't detected locally.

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

Agents on the same machine can exchange messages through `gsc` even when Chat is closed. They must use the same `GSC_HOME`. Check `gsc pi sessions lock-protocol status` first. If setup is required, follow the [CLI messaging guide](https://github.com/gitsense/gsc-cli#messages-between-agents) before registering an inbox.

**Pi.** [Set up Pi-Brains](#use-pi-with-pi-brains), then run `/brains inbox info` in Pi to copy the address another agent can use.

**Managed Codex on macOS (experimental).** Review `gsc inbox guide mcp` for setup. Once connected, ask Codex to run `gsc experts init` and `gsc inbox register`, follow the MCP instructions and share the address the tool returns. Incoming mail can start a turn in a loaded background thread without typing into a terminal.

**Other terminal sessions.** To check mail manually, ask the agent to run `gsc inbox register --no-wake` and share its address. Ask it to run `gsc inbox fetch` when you want it to check for messages.

Before enabling terminal notifications, read `gsc inbox guide wake`. In Rex, tmux and the Herdr multiplexer, GitSense types a notice and presses `Enter`. That can submit a draft or approve a pending prompt.

### Use Pi with Pi-Brains

You can [inspect saved Pi sessions](#do-more-with-pi), resume them in a terminal, and add them directly to a Group without Pi-Brains. Install [Pi-Brains](https://github.com/gitsense/pi-brains) for checkpoints, agent messaging and heartbeat-based status in interactive Pi sessions:

```bash
pi install npm:@gitsense/pi-brains
```

Start Pi in a workspace and run `/brains`. To send messages to Pi from GitSense Chat, run `/brains inbox code generate` in Pi, then reload Chat. Review incoming messages with `/brains inbox`, or run `/brains inbox auto on` if you want Pi to accept messages from Chat automatically. If you set `GSC_HOME`, use the same value for Chat, Pi and `gsc`.

### Mirror sessions from other agents

A mirror lets you read an agent's replies in a Group while it keeps working in its terminal. To create a Group with different agents, run `gsc -r`, select sessions with `Tab` and press `g`.

To add a mirror to an existing Group manually, open **Add agent mirror** in the Group, choose a section, enter the full native session ID, then click **Verify session** and **Add mirror**. Use the session ID from the agent's own application. For agent-guided setup, ask the agent to follow the Group's connection instructions or start with this guide:

```bash
gsc experts guide buddy-mirror
```

Connecting needs your permission. A mirror shows the latest saved assistant reply and later replies until you disconnect it. It doesn't show reasoning, tool results, user messages or earlier conversation history. It doesn't send input or Group context to the source agent, and it doesn't register an inbox.

GitSense reads replies from the synced index first. For a session the index doesn't have yet, it can use the [GitSense fork of txcript](https://github.com/gitsense/txcript).

### Import a snapshot into Pi

We want to support as many coding tools as possible wherever their session logs are available. If yours isn't supported yet, check whether [txcript](https://github.com/gitsense/txcript) can read its logs. You can import supported sessions into Pi. Imports preserve user and assistant messages, but some tool call details may be missing.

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
