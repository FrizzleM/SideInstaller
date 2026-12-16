# Spatial UI validation

The motion layer is presentation-only. No entitlement, installation, pairing,
network or account implementation has changed. The shared styles preserve the
existing control actions and accessibility semantics.

- **Continuity:** Install remains one growing/contracting surface; after a real
  successful run its completion remains visible for 750 ms, then the retry
  surface returns with history below. Network diagnostic buttons keep their
  footprint while showing an explicitly indeterminate operation.
- **Feedback:** copy feedback lasts 850 ms, glyph swaps cross-fade with a small
  blur, and the first press response targets 75 ms. This is a design target,
  not a measured device latency guarantee.
- **Focus and reveal:** backdrop first, dialog second; expanded Advanced
  content reveals through a top-edge mask; native menus open from their trigger.
- **Interaction:** expanding search, gliding filters/layout capsule, slight
  momentum tilt on horizontal capsule drag, squash switches, native elastic
  scrolling when content overflows, 44-point minimum targets on shared controls.
  The received-file removal supports a 750 ms hold, or tap + native confirmation.
- **Frequency:** capped per-feature local counters shorten repeated search,
  filter, layout and Advanced transitions. Presses and switches shorten as
  repeated within a view. No data leaves the device.
- **Choice and loading:** sections without matching tools disappear during
  search, rare session link actions are grouped, and initial app loading uses
  row skeletons before real data appears. Remote images cross-fade into the
  same-size placeholder footprint.
- **Accessibility:** motion primitives respect Reduce Motion. Confirmations,
  keyboard activation, VoiceOver labels, and native menu behaviors remain
  available. The old Classic entrance effect is abbreviated on repeated use.

## Device checklist

- Test on the minimum supported iOS version and a recent iPhone; check iPad
  split-view and accessibility text sizes.
- Toggle Reduce Motion before and while using the interface.
- Tap and swipe filters/layout rapidly; verify the selection, no accidental
  vertical-scroll selection, and reduced motion on repeat.
- Open search, type, clear, collapse, navigate away and back; confirm keyboard
  focus only follows an intentional open.
- Test loading, empty, error and populated app-library states, including
  slow/offline connections and a failed icon fetch.
- Confirm each existing install button state and the results history, including
  cancellation or failure (never show a success state for these).
- Test DNS/HTTPS success and failure; ensure the pending bar never implies
  a fabricated percentage, and the two requests cannot overlap.
- For a disposable received file: release a hold early (nothing deleted), hold
  to completion (one deletion), and use tap/VoiceOver confirmation separately.
- Copy a session link multiple times and inspect the clipboard; open the
  anchored link menu on a phone and tablet.
- Verify Sound effects and inactive/disabled controls still behave correctly.

Automated tests in `ios-tests/SpatialMotionTests.swift` cover duration and
local counter behavior. Visual, accessibility and latency checks require an
iOS simulator or device.
