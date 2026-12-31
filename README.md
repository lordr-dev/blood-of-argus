<p align="center"><img src="docs/icon.png" width="128" alt=""></p>
<h1 align="center">Blood of Argus</h1>
<p align="center">Find out how your <a href="https://github.com/NousResearch/hermes-agent">Hermes</a> run died.<br><b><a href="docs/launch.mp4">Watch the 31-second film</a></b></p>

![The Blood of Argus window: a winged staff made of letters, and beside it the cause of death of an invented run](docs/screenshot.png)

In the old story, Argus was a watchman with a hundred eyes, and Hermes killed him. Now the watchman does the autopsy.

Blood of Argus reads the sessions that Hermes keeps on your Mac, finds the requests that never got finished, and tells you the cause, the evidence and what to try.

- **The reason Hermes didn't show you.** When a provider turns a request away, Hermes can answer only "Your request was not processed." The real reason is saved in its database. This puts it on the page.
- **Evidence for every cause.** Each verdict points at the steps it came from. If the session doesn't say, the cause is "Nobody knows".
- **Nothing leaves your Mac.** There is no network code and no AI in it. Sessions are only read, never changed.

## Install

Early version. Needs macOS 15 or newer.

1. Get the zip from [Releases](https://github.com/lordr-dev/blood-of-argus/releases), open it, and drag Blood of Argus to Applications.
2. Open it. macOS will refuse, because the app isn't signed with a paid Apple certificate.
3. In **System Settings > Privacy & Security**, scroll down and press **Open Anyway**.

No Hermes on this Mac? The app has six invented runs to look at.

## What it recognises

| Cause | What happened |
|---|---|
| Turned away | The provider refused: no credit, a free model that stopped being free, a model that isn't there, too many requests |
| Unanswered | It asked for permission and nobody answered |
| Refused | You said no, and it had no other way |
| Forgot | It broke a limit you set earlier, after its memory was squeezed |
| False victory | It said it was done, but its last check had failed |
| Circles | It ran into the same error again and again |
| Cut off | It was interrupted, or stopped in the middle of a step |
| Unheard | A background job finished and nobody told you |
| Gave up | It told you it couldn't do it |

The rules are in [`core/cause.blood`](core/cause.blood).

**How far to trust it.** The rules were checked against 63 real requests on one Mac and adjusted on those same requests, so expect them to do worse on yours. "Forgot", "False victory" and "Circles" have only been seen working on invented runs. A wrong answer is a bug: [open an issue](https://github.com/lordr-dev/blood-of-argus/issues) and say what really happened. Don't attach a session unless you have checked it for private details.

## Not the first

[Agent Run Debugger](https://github.com/Sahil-SS9/agent-run-debugger) is a Hermes plugin that builds a timeline of a run and ranks what may have gone wrong. Use it if you want to work inside Hermes. Blood of Argus is a separate window that goes through all your sessions at once.

This is an independent project, not made or endorsed by Nous Research.

## Build it

Needs a Mac with [Blood](https://github.com/anomalyco/blood) 0.0.28 and Apple's Command Line Tools. Blood is early pre-alpha, so other versions may not build this. Blood has no download for Intel Macs, but [blood-intel-mac](https://github.com/lordr-dev/blood-intel-mac) shows how to make one.

```sh
blood test
./make-app.sh                 # build/Blood of Argus.app for this kind of Mac
./make-app.sh build universal # for both kinds, run on an Intel Mac
```

| Folder | What is in it |
|---|---|
| `core` | Reads sessions and works out causes. Plain Blood, no windows. |
| `app` | The window. The staff and the eyes are drawn from characters as it runs. |
| `cli` | The same verdicts in Terminal, from an exported `sessions.jsonl`. |

## Credits

Built by Raj Prasad with Claude, which wrote most of the code and art under his direction.

[MIT](LICENSE). Fonts and shaders have their own notices in [THIRD_PARTY.md](THIRD_PARTY.md).
