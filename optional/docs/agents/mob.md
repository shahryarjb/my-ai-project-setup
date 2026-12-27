# Mob: the native app

For a project with a [Mob](https://github.com/GenericJam/mob) app: Elixir runs on the phone and draws native widgets, with no HTML.
Mob ships its own rules. This page says which to open, and what we learned beside them.

<!-- FIT: where the app is, what it is for, and how it is started and tested -->

## Read first

The files come with the dependency; the same pages are on <https://hexdocs.pm/mob>.

| Before you | Read in `deps/mob/` |
|---|---|
| write any screen or component | `usage-rules.md` |
| come from LiveView | `guides/coming_from_liveview.md` |
| place or style something | `guides/components.md`, `guides/styling.md`, `guides/theming.md` |
| answer a tap, or start slow work | `guides/events.md`, `guides/screen_lifecycle.md` |
| move between screens | `guides/navigation.md` |
| use the camera, a permission, a notification | `guides/device_capabilities.md`, `guides/permissions.md`, `guides/push_notifications.md` |
| write native code | `guides/upstream_first.md`, `guides/plugins.md`, `guides/native_extensions.md` |
| write a test, or drive the app on a device | `guides/testing.md`, `guides/agentic_coding.md` |
| rely on something of one platform | `guides/mobile_surface_matrix.md`: what works on which; `guides/support_matrix.md`: the oldest system it runs on |
| meet a build or a start that fails | `guides/troubleshooting.md`; `mix mob.doctor` first |

## The rules that are forgotten

- A tap arrives in `handle_info/2`. Keep a last clause that takes what no other did: without it an unknown message
  crashes the screen, which starts again from `mount/3` with its state lost.
- `mount/3` answers at once: slow work goes through `Mob.Socket.start_async/3`, and its result arrives in `handle_async/3`.
- A long list is a `<LazyList>`, and what repeats has an `:id` that stays the same.
- A control with no text has an `:id`: a device test finds it by that, and only a node with one has a frame to measure.
- Native code goes into Mob or a Mob plugin, not into the app, unless only this app will ever need it.
- Android and iOS lay things out by different code. A layout seen on one is not proven on the other: say which you saw.
- A web page's hooks, CSS classes and `phx-` attributes do not exist in a native screen. (Mob can also show a LiveView in a
  `<WebView>`.) What the two share is plain Elixir.

## A device test that fails in CI

An error CI shows and your own emulator shows once is the same error until the log says otherwise. "My computer is slow" is a guess: find
what the app waited for.

| What you see | Look at | What it was |
|---|---|---|
| tests that type time out | `adb shell dumpsys window \| grep mCurrentFocus`, and `ImeTracker` lines in logcat | another window has the focus, such as a "System UI isn't responding" dialog, so Android refuses the keyboard and what waits for it waits its whole timeout |
| the app does not answer, in a different test each run | `Skipped N frames` in logcat (60 is a second) | a page held the main thread longer than one call waits; ask again within a bound |
| a missing element, always the same one | the ids and data the page draws now | a renamed id that the test still names |

- **Make your emulator like CI's** before you say it cannot be reproduced. One that reports a hardware keyboard raises no soft one:
  `adb shell settings put secure show_ime_with_hard_keyboard 1`. CI hides system dialogs: `adb shell settings put global hide_error_dialogs 1`.
- **Red first**: get the failure of CI, at the same line, on the code without the fix. Then the same steps with the fix.
- When the cause is not clear, log what the wait is stuck on, for one run, and take the line out again.

## Prove it

1. A unit test with `Mob.ScreenCase`: no device, for what the screen answers.
2. The running app through `Mob.Test`: the tree says what the screen asked for, the frames say where it was
   drawn. Only the frames, or a picture, show a control squeezed to nothing.
3. A real device for size, touch, permission and speed. In the report say which of the three you reached.
