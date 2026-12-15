<h1 align="center">GitSense Chat</h1>

<p align="center">GitSense Chat is a local web app for working with the agents you already use. They stay in their terminals. In GitSense Chat, you can see what needs your attention, coordinate handoffs, and review what your agents produce.</p>

<p align="center">
  <a href="#quick-start">Quick start</a> &nbsp;·&nbsp;
  <a href="#why-gitsense-chat">Why GitSense Chat</a> &nbsp;·&nbsp;
  <a href="#designed-for-humans-built-for-ai">Designed for humans. Built for AI.</a> &nbsp;·&nbsp;
  <a href="#do-more-with-pi">Do more with Pi</a> &nbsp;·&nbsp;
  <a href="#workflows">Workflows</a> &nbsp;·&nbsp;
  <a href="#plan-a-pizza-party">Plan a pizza party</a> &nbsp;·&nbsp;
  <a href="#give-each-agent-its-own-csv-file">Agent spreadsheets</a> &nbsp;·&nbsp;
  <a href="#your-tools-your-muscle-memory">Your tools</a> &nbsp;·&nbsp;
  <a href="#security">Security</a>
</p>

<h3 align="center">Same agents. Same replies. More possibilities.</h3>

<a href="assets/readme/hero-terminal-composite-full.webp"><img src="assets/readme/hero-terminal-composite.webp" alt="Five agents in the same terminal panes at two points in the demo: new sessions on the left and their updates after work starts on the right." width="100%"></a>

<p align="center">Five agents in your terminal. On the left, they’re ready to start. On the right, two have finished, one is working, one needs your input, and one is waiting to start.</p>

<p align="center"><strong>GitSense Chat tells you all of that without having to read a single reply.</strong></p>

<a href="assets/readme/hero-demo-final-app.png"><img src="assets/readme/hero-demo-final-app.png" alt="On the board, OpenCode is in Ready, Antigravity is in Working, and Pi is in Needs attention. In Done, Codex shows an importer diff and Claude Code shows a searchable table of order imports." width="100%"></a>

<p align="center">Claude Code and Codex each returned a single embed line in their terminals. GitSense Chat displays those same replies as a searchable table and a code diff.</p>

## Quick start

**You don't need a model proxy, API gateway, or custom terminal wrapper.** Keep using your existing terminal setup.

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

## Why GitSense Chat?

**Stop using GitSense Chat and your agents keep working. Use it, and they get more ways to help you.** After you install it, run:

```bash
gsc sessions sync start -d
```

Give the first sync a few minutes.

### Personas without the gimmick

**Give the work an identity, not just the agent.** Simply ask:

> run `gsc sessions guide`, then update your persona

Your agent picks an avatar, a title and a description based on what you've been working on. Ask again as the work evolves.

Want your agent to be a project manager, code reviewer or personal assistant? You can do that, too.

### Resume faster

**Start in your terminal.** Open GitSense Chat when you want more ways to organize and resume your work.

```bash
gsc -r
```

Find sessions from Claude Code, Codex, Antigravity, Pi and OpenCode, including conversations from before you installed GitSense Chat. Highlight a session and press `Enter` to see your options. Copy its resume command or, if it's running in Rex or Herdr App, press `x` to jump straight to its pane.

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
    <td align="center"><a href="assets/readme/resume-faster-rex-tui.mp4?raw=true"><img src="assets/readme/resume-faster-rex-tui-play.webp" alt="Watch gsc -r switch to Claude Code's tab in Rex." width="100%"></a><br><a href="assets/readme/resume-faster-rex-tui.mp4?raw=true">Download Rex demo</a> · MP4 · 766 KB · 0:16</td>
    <td align="center"><a href="assets/readme/resume-faster-herdr-tui.mp4?raw=true"><img src="assets/readme/resume-faster-herdr-tui-play.webp" alt="Watch gsc -r switch to Codex's tab in Herdr App." width="100%"></a><br><a href="assets/readme/resume-faster-herdr-tui.mp4?raw=true">Download Herdr demo</a> · MP4 · 782 KB · 0:16</td>
  </tr>
</table>

**Go beyond tabs and panes.** As tabs and panes multiply, it gets harder to see how your work fits together. GitSense Chat gives you a visual, interactive workspace to organize your agents, regardless of where they're running.

**Explore new ways to follow the work.** Start with `gsc -r` in your terminal, select your sessions with `Tab` and press `g` to create a GitSense Chat Group.

Think of a Group as a breakout room and a control room rolled into one. Bring related conversations together, watch the work unfold and decide what needs your attention next.

Organize your agents into sections, use a Kanban board or create a layout that works for you. The same agent can even participate in multiple Groups.

<img src="assets/readme/resume-faster-group-preview.svg" alt="Storyboard: the Order Processing Group puts two order reports side by side, with code and documentation changes below and Codex's retry question on the right. Rex and Herdr App links focus the corresponding terminal panes." width="100%">

**Five panes. Two terminals. Together.** Click **Rex** or **Herdr App** to jump straight to the agent you want to resume. Your terminal layouts stay exactly as you left them.

**You don't have to manage the layout yourself.** Just tell your agent how you want to organize your work:

> Run `gsc groups help`, then organize the Order Processing Group. Put the two reports side by side, the code and documentation changes below them, and keep Codex on the right so I can see what it's waiting for.

**Your agents can even move themselves.** Ask them to move into **Needs review** when they're ready for feedback or **Done** when their work is complete.

That's what we mean by [**Designed for humans. Built for AI.**](#designed-for-humans-built-for-ai)

### More ways to work

A **Group** lets you choose **who to follow**. A **Dashboard** lets you choose **what to follow**. Sessions appear and disappear as they start or stop matching your filters.

Add `--today --dashboard` to `gsc -r` to see today's work in GitSense Chat. Confirm the time range, then open the dashboard in your browser.

```bash
gsc -r --today --dashboard
```

<table>
  <tr>
    <td width="40%" valign="top">
      <strong>Part 1 · More than a spinner</strong>
      <p>See all your agents in a familiar tiled layout, regardless of which tab or terminal they're running in. Each pane shows an avatar, a title and a summary of where things stand. <strong>You pick how many to watch at once.</strong></p>
      <p>We added <code>--tag demo</code> to show just these five sessions.</p>
    </td>
    <td width="60%" align="center"><img src="assets/readme/more-ways-tiles-preview.svg" alt="Storyboard: five agents in a 3×2 grid. Codex is waiting for a retry limit." width="100%"></td>
  </tr>
  <tr>
    <td width="40%" valign="top">
      <strong>Part 2 · <a href="#your-tools-your-muscle-memory">Your tools, your muscle memory</a></strong>
      <p>Click Rex to jump back to Claude Code's terminal. Click a filename in its reply to review that diff in Zed. Compare two agents' tables side by side, then click the spreadsheet icon to open a CSV in Numbers.</p>
    </td>
    <td width="60%" align="center"><img src="assets/readme/more-ways-tools-preview.svg" alt="Storyboard: jump to Claude Code in Rex, review a file in Zed or open an agent's CSV in Numbers." width="100%"></td>
  </tr>
  <tr>
    <td width="40%" valign="top">
      <strong>Part 3 · Give your agents more ways to help</strong>
      <p>OpenCode's report shows that the largest order eligible for retry is $500. Switch to the <code>needs-attention</code> dashboard. Codex is waiting for a limit.</p>
      <p>Reply <strong>“Retry eligible orders up to $500.”</strong></p>
      <p>Codex updates its Persona and removes its tag. Its tile disappears from the dashboard. The session stays in your terminal.</p>
    </td>
    <td width="60%" align="center"><img src="assets/readme/more-ways-attention-preview.svg" alt="Storyboard: Codex records the $500 limit and drops out of the needs-attention view." width="100%"></td>
  </tr>
</table>

To follow a tag instead of a time range, run:

```bash
gsc -r --tag needs-attention --dashboard
```

You choose the tags. You or any agent that can run `gsc` can add or remove them on other agents' sessions, even across different harnesses.

### Give your agents a lead

A Dashboard shows you who's waiting. To bring today's sessions tagged `needs-attention` into a Group with a lead, run:

```bash
gsc -r --today --tag needs-attention --group-with-lead
```

Review the matching sessions and press `Enter` to create the Group and start a new Pi lead. Then ask:

> What does each agent need from me?

You can also give a lead to agents working on the same problem. If five agents investigated an import bug, ask the lead to put their findings in a table showing where they agree and where they don't.

**Your agents can also set up a Group themselves.** In this demo, Claude Code creates a Group named `active`. Paste the same join instructions into the other agents' terminals. Each agent adds itself, and its replies appear in the Group as it works.

<p align="center"><a href="assets/readme/home-page-create-group.mp4?raw=true">Download</a> · MP4 · 11.2 MB · 3:04 · <a href="assets/readme/home-page-create-group-full.webp">Full-size screenshot</a></p>

<a href="assets/readme/home-page-create-group.mp4?raw=true"><img src="assets/readme/home-page-create-group-play.webp" alt="Watch the Group demo: five agents in terminal panes beside the GitSense Chat home page." width="100%"></a>

## Designed for humans. Built for AI.

You can only keep so much in your head. With a few agents, it's easy to forget which one needs your answer. With dozens, you don't want every handoff to go through you. In GitSense Chat, your agents can show what they need on a shared board, and you can ask one agent to coordinate the others.

An agent can name its card, update its status, and move the card to another section as its work changes. It can show you a plan, table or diff on the card.

<table>
  <tr>
    <td width="50%" valign="top"><strong>Follow your agents' work</strong><br>An agent names its card <strong>Planner</strong> and marks its plan ready for review. You approve it on the card, and the agent moves it to <strong>Approved</strong>.</td>
    <td width="50%" valign="top"><a id="build-hello-world-together"></a><strong>Build hello world together</strong><br>You choose the steps. Claude coordinates the handoffs, and your agents share the source, diff, and sign-off on the board.</td>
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

## Workflows

Skills teach an agent how to do a task. Workflows shape how people and agents work through it together.

A workflow is a folder of plain-text instructions and optional small programs. It can set up the board, give agents steps that need their judgment, and run programs for steps like adding items or updating the board. The workflow can also specify whose approval a step needs.

## Plan a pizza party

Yes, a pizza party. Pick your toppings and save your pizzas to **Your Order**. **Add** and **Reset** run local programs without waking a model. Once the lead approves the order, **Restaurants** shows options you can sort and filter.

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

In the demo, you turn on remote updates and ask the lead, "We're choosing between Fernhollow and Plinthdesk. Add the four sheets I should review." It adds four sheets to Focus view and tells you what to look at in each one.

<table>
  <tr>
    <td width="50%" valign="top" align="center"><a href="assets/readme/csv-agents-part-1.webp"><img src="assets/readme/csv-agents-part-1.webp" alt="The pricing.csv and support-volume.csv agents in two terminal panes, with the same summaries on their Chat cards." width="100%"></a><br><strong>Same agents. Same summaries.</strong></td>
    <td width="50%" valign="top" align="center"><a href="assets/readme/csv-agents-part-2.webp"><img src="assets/readme/csv-agents-part-2.webp" alt="Each terminal pane shows one embed directive, and each Chat card displays its table, including support-volume.csv's 7,103 rows." width="100%"></a><br><strong>Same agents. Fewer tokens.</strong></td>
  </tr>
</table>

<p align="center"><a href="assets/readme/csv-agents-demo.mp4?raw=true">Download</a> · MP4 · 15.2 MB · 4:32</p>

<a href="assets/readme/csv-agents-demo.mp4?raw=true"><img src="assets/readme/csv-agents-focus-play.webp" alt="Watch the CSV agents demo: Focus view shows four selected tables in their original sections." width="100%"></a>

## Your tools, your muscle memory

Read a diff on the board or open it in Zed. Sort a table in GitSense Chat or open the CSV in Numbers. Register your editor, diff viewer and spreadsheet app once, and GitSense Chat can open files, diffs and tables in them. Ask your agent:

> Run `gsc experts guide editors`, then help me set up my editor, diff viewer and spreadsheet app.

## Runtime details

### Index local sessions

On macOS and Linux, `gsc sessions sync start -d` starts a separate background watcher and local SQLite index for each supported harness it detects: Pi, Antigravity, Codex, Claude Code and OpenCode. GitSense Chat uses those indexes to show sessions, and `gsc sessions query` searches them from the terminal. This doesn't require `txcript`, add sessions to a Group, or register an inbox.

```bash
gsc sessions sync start -d
gsc sessions sync status
gsc sessions sync restart -d --harness codex
gsc sessions sync stop
```

Use `--harness` (for example, `--harness pi,codex`) with any of these commands to target specific watchers. Use `--all` with `start` or `restart` to include supported harnesses that haven't been detected locally.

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

Claude Code, Codex, Antigravity, Pi and OpenCode can each join a Group and post updates to it.

Terminal focus (`x` in `gsc sessions tui`) currently supports Rex and Herdr App. In Rex, turn on Remote Control in Settings > General so Rex can switch to the agent's tab. Pi can locate its own pane. For other supported agents, ask them to run `gsc sessions whereami`.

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
