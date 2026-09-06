#!/usr/bin/env python3
"""Post-ticket-07 smoke fixes: screens left stale by a language switch.

Idempotent: applies each fix only if the pre-fix shape is present; skips if
already fixed. Run against a work_merged/ tree that already has tickets 01-06 and
build/fix_lang_switch.py applied, and run it BEFORE
build/localize_ui_strings.py (which edits the same onResume).

Fixes (found during on-device re-smoke, 2026-09-06):
  A. Parent activity keeps the old language. DeckGallery.changeLang() switches
     in place (no recreate), so the paused parent (EldritchCompanion, and Setup
     under it) still renders resource strings in the previous locale when you
     back out - only Decks-derived text followed. Stamp each window with the
     language its views were inflated in and add LangHelper.syncLocale(), which
     recreate()s a window whose stamp is stale; call it from the two onResume()s
     that can sit under a screen that switched language.
  B. Setup's Ancient One spinner loses the expansion AOs after a language
     switch. LangHelper.set() -> recreate() -> onCreate() runs populateSpinner()
     while the expansion CheckBoxes are still at their default (base only);
     Android restores their checked state afterwards, in onRestoreInstanceState,
     and nothing rebuilt the adapter. Result: every expansion stays ticked but
     only the 5 base Ancient Ones are selectable. Repopulate after the restore.
  C. The chosen Ancient One was reset to Random by the same recreate: Android
     saves the spinner's position, which is meaningless once the adapter is
     rebuilt. Save the selected name in onSaveInstanceState and re-select it.
  D. targetSdk 16 caps the aspect ratio at 1.86 without android.max_aspect, so
     the app was letterboxed on tall screens after a clean install.
"""
import sys, os

WORK = sys.argv[1] if len(sys.argv) > 1 else "../work_merged"

def patch(path, old, new, label):
    p = os.path.join(WORK, path)
    t = open(p, encoding="utf-8").read()
    if new in t:
        print(f"  SKIP (already fixed): {label}"); return
    if t.count(old) != 1:
        raise SystemExit(f"!! {label}: expected exactly 1x anchor in {path}, found {t.count(old)}")
    open(p, "w", encoding="utf-8", newline="").write(t.replace(old, new))
    print(f"  OK {label}")

LANGHELPER = "smali/reynier/eldritchcompanion/LangHelper.smali"
SETUP = "smali/reynier/eldritchcompanion/GUI/Setup.smali"
MAIN = "smali/reynier/eldritchcompanion/GUI/EldritchCompanion.smali"

# A1. Stamp each window with the language its views were inflated in.
#     The Resources config is NOT a usable signal here: apply() calls
#     updateConfiguration(), which changes the locale process-wide, so a paused
#     activity reports the new locale while its inflated views still hold the
#     old strings. The decor view's tag is per-window and dies with the
#     activity instance, which is exactly the lifetime we need. styleFooter()
#     already runs in every screen's onCreate and again on DeckGallery's
#     in-place switch, so stamping there costs no new call sites.
patch(LANGHELPER,
    "    :return\n"
    "    return-void\n"
    ".end method",
    "    :return\n"
    "    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;\n"
    "    move-result-object v1\n"
    "    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;\n"
    "    move-result-object v1\n"
    "    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V\n\n"
    "    return-void\n"
    ".end method",
    "LangHelper.styleFooter: stamp window language")

# A2. LangHelper.syncLocale(): recreate a window whose stamp is out of date.
#     After a recreate, onCreate -> styleFooter() re-stamps with exactly the
#     value getLang() returns, so this cannot loop.
patch(LANGHELPER,
    ".method public static set(Landroid/app/Activity;Ljava/lang/String;)V",
    ".method public static syncLocale(Landroid/app/Activity;)V\n"
    "    .locals 3\n\n"
    "    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;\n"
    "    move-result-object v0\n"
    "    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;\n"
    "    move-result-object v0\n"
    "    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;\n"
    "    move-result-object v0\n\n"
    "    if-eqz v0, :in_sync\n\n"
    "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->getLang(Landroid/content/Context;)Ljava/lang/String;\n"
    "    move-result-object v1\n\n"
    "    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n"
    "    move-result v2\n"
    "    if-nez v2, :in_sync\n\n"
    "    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V\n\n"
    "    :in_sync\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public static set(Landroid/app/Activity;Ljava/lang/String;)V",
    "LangHelper.syncLocale: new")

# A3. EldritchCompanion.onResume(): re-sync after a child screen switched language.
patch(MAIN,
    "    .line 314\n"
    "    invoke-super {p0}, Landroid/app/Activity;->onResume()V\n",
    "    .line 314\n"
    "    invoke-super {p0}, Landroid/app/Activity;->onResume()V\n\n"
    "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->syncLocale(Landroid/app/Activity;)V\n",
    "EldritchCompanion.onResume: syncLocale")

# A4. Setup.onResume(): same, for the Setup screen under a running game.
patch(SETUP,
    "    .line 389\n"
    "    invoke-super {p0}, Landroid/app/Activity;->onResume()V\n",
    "    .line 389\n"
    "    invoke-super {p0}, Landroid/app/Activity;->onResume()V\n\n"
    "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->syncLocale(Landroid/app/Activity;)V\n",
    "Setup.onResume: syncLocale")

# B. Setup.onRestoreInstanceState(): rebuild the AO spinner once the expansion
#    CheckBoxes have had their checked state restored.
patch(SETUP,
    ".method public populateSpinner(Landroid/view/View;)V",
    ".method protected onRestoreInstanceState(Landroid/os/Bundle;)V\n"
    "    .locals 0\n"
    "    .param p1, \"state\"    # Landroid/os/Bundle;\n\n"
    "    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V\n\n"
    "    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/Setup;->populateSpinner()V\n\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public populateSpinner(Landroid/view/View;)V",
    "Setup.onRestoreInstanceState: repopulate spinner")

# D. Carry the chosen Ancient One across the recreate. Android saves the
#    spinner's *position*, which is meaningless once the adapter is rebuilt
#    (and is restored into the base-only list anyway), so an expansion AO was
#    silently reset to Random by any language switch. Save the selected name
#    instead and re-select it after the repopulate in C.
patch(SETUP,
    ".method protected onRestoreInstanceState(Landroid/os/Bundle;)V\n"
    "    .locals 0\n",
    ".method protected onSaveInstanceState(Landroid/os/Bundle;)V\n"
    "    .locals 2\n"
    "    .param p1, \"state\"    # Landroid/os/Bundle;\n\n"
    "    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V\n\n"
    "    const v0, 0x7f040035\n"
    "    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/Setup;->findViewById(I)Landroid/view/View;\n"
    "    move-result-object v0\n"
    "    check-cast v0, Landroid/widget/Spinner;\n"
    "    if-eqz v0, :no_spinner\n\n"
    "    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;\n"
    "    move-result-object v0\n"
    "    if-eqz v0, :no_spinner\n\n"
    "    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;\n"
    "    move-result-object v0\n"
    "    const-string v1, \"ancientOne\"\n"
    "    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V\n\n"
    "    :no_spinner\n"
    "    return-void\n"
    ".end method\n\n"
    ".method protected onRestoreInstanceState(Landroid/os/Bundle;)V\n"
    "    .locals 3\n",
    "Setup.onSaveInstanceState: remember the chosen Ancient One")

patch(SETUP,
    "    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/Setup;->populateSpinner()V\n\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public populateSpinner(Landroid/view/View;)V",
    "    invoke-direct {p0}, Lreynier/eldritchcompanion/GUI/Setup;->populateSpinner()V\n\n"
    "    const-string v0, \"ancientOne\"\n"
    "    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;\n"
    "    move-result-object v0\n"
    "    if-eqz v0, :no_ao\n\n"
    "    const v1, 0x7f040035\n"
    "    invoke-virtual {p0, v1}, Lreynier/eldritchcompanion/GUI/Setup;->findViewById(I)Landroid/view/View;\n"
    "    move-result-object v1\n"
    "    check-cast v1, Landroid/widget/Spinner;\n"
    "    if-eqz v1, :no_ao\n\n"
    "    invoke-virtual {v1}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;\n"
    "    move-result-object v2\n"
    "    check-cast v2, Landroid/widget/ArrayAdapter;\n"
    "    invoke-virtual {v2, v0}, Landroid/widget/ArrayAdapter;->getPosition(Ljava/lang/Object;)I\n"
    "    move-result v2\n"
    "    if-ltz v2, :no_ao\n\n"
    "    invoke-virtual {v1, v2}, Landroid/widget/Spinner;->setSelection(I)V\n\n"
    "    :no_ao\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public populateSpinner(Landroid/view/View;)V",
    "Setup.onRestoreInstanceState: re-select the chosen Ancient One")

# C. targetSdk is 16, so Android caps legacy apps at a 1.86 aspect ratio and
#    letterboxes them on tall screens unless android.max_aspect is declared -
#    on a 20.4:9 phone that pushes the Setup screen's Start button below the
#    fold. Surfaced on a clean install (an -r upgrade inherits whatever the
#    device's per-app full-screen setting was).
patch("AndroidManifest.xml",
    '<activity android:label="@string/app_name" android:name="reynier.eldritchcompanion.GUI.EldritchCompanion"/>',
    '<meta-data android:name="android.max_aspect" android:value="2.4"/>\n'
    '        <activity android:label="@string/app_name" android:name="reynier.eldritchcompanion.GUI.EldritchCompanion"/>',
    "manifest: android.max_aspect 2.4")

print("Stale-screen fixes applied.")
