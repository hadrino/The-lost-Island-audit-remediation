# Stage 0 — Desktop / Glulx audio smoke test

## Verified project facts
- The repository's Settings.plist sets IFSettingZCodeVersion to 256. In Inform project settings this is the Glulx target.
- IFSettingCreateBlorb is true, so the release is configured to create a Blorb package.
- The active source is `The lost Island - Git.inform/Source/story.ni`.
- The sidecar materials directory exists but currently contains only `.gitkeep`.
- The source already has story/gameplay music concepts (`Music-level`, `Tune-menu-open`, instruments and Kael's songbook). These are not audio playback state and must remain separate.

## Safety boundary
This is a test kit, not a patch. Do not merge the smoke-test source into the active story until the tests pass and a change is explicitly approved. Keep the original project outside the Git working copy untouched.

## Test A — Verify target and packaging
1. Open the Git working copy in Inform 7.
2. Confirm the project output format is Glulx, not Z-machine.
3. Confirm Blorb creation remains enabled.
4. Compile the unchanged project and record any pre-existing problems.
5. Use the IDE's Release / Release for Testing output to confirm the build artifact is a Glulx Blorb (`.gblorb`) or the corresponding Glulx story output.

## Test B — One-shot sound
1. Create a separate temporary Inform 7 project using `Audio_Smoke_Test.story.ni`.
2. Put one short, legally cleared OGG file named exactly `UI-002_menu_confirm.ogg` in that test project's Materials/Sounds folder.
3. Compile to Glulx and run the released file in the intended desktop interpreter.
4. Confirm the sound plays once, at a reasonable level, without breaking typed input or transcript output.
5. Repeat in a second desktop Glulx interpreter if the final distribution interpreter is not yet fixed.

## Test C — Capability and limitations
- Confirm sound playback support in the interpreter.
- Confirm OGG Vorbis decoding.
- Test mute/volume behavior at operating-system and interpreter level.
- Record whether sound plays from the IDE preview and from the released Blorb; do not assume they behave identically.
- Check whether sound support can be detected and whether a graceful silent fallback is needed.

## Test D — Looping and adaptive music (not yet implemented)
The Standard Rules' ordinary `play the sound` phrase is a one-shot path; it is not sufficient by itself for a looping adaptive soundtrack.
After Test B succeeds, evaluate Daniel Stelzer's `Music` extension in a disposable copy. It is documented as supporting loops on different channels and fades between tracks. Check the exact installed extension text/version and compile compatibility before choosing it.
Do not add `Music` or `Multiple Sounds` blindly: the repository does not currently include an extension dependency in the active source, and the extension must be present in the user's Inform installation.

## Proposed acceptance criteria
- A short OGG sound plays from a released Glulx Blorb on the target desktop interpreter.
- The game remains fully playable with sound disabled or unsupported.
- Music loop does not restart on every parser command.
- A location transition changes music only when the target music differs.
- Ambient and SFX do not unexpectedly cut off the music (verify channel support rather than assume it).
- Music and SFX have independently adjustable levels if the chosen extension/interpreter supports this.
- No audio event changes `Music-level`, `Tune-menu-open`, puzzle state, dialogue progress, or relationship variables.

## Current status
NOT RUN — requires the user's local Inform 7 installation, the target desktop interpreter, and one cleared OGG test file.
