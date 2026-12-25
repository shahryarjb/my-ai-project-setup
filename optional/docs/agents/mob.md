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

## Prove it

1. A unit test with `Mob.ScreenCase`: no device, for what the screen answers.
2. The running app through `Mob.Test`: the tree says what the screen asked for, the frames say where it was
   drawn. Only the frames, or a picture, show a control squeezed to nothing.
3. A real device for size, touch, permission and speed. In the report say which of the three you reached.
