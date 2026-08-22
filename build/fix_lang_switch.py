#!/usr/bin/env python3
"""Ticket-07 smoke-test fixes for the merged app's language switching.

Idempotent: applies each fix only if the pre-fix shape is present; skips if
already fixed. Run against a work_merged/ tree that already has tickets 01-06
applied (footer + card language + glossary).

Fixes (found during on-device smoke, 2026-08-22):
  1. LangHelper.apply()  - drop the `if-nez v1, :return` early-exit so the
     Android locale is reset when switching *to* English (was: en never reset
     the config, so Setup/deck screens couldn't return to English).
  2. LangHelper.set()    - re-translate the loaded decks before recreate() so
     Decks/CardLoader-derived text (special buttons SPECIAL1/2/3, Expedition/
     Mystic-Ruins/Dream-Quest location tokens) follows the new language on the
     recreate-based screens (Setup/EldritchCompanion/RemoveExpedition).
  3. DeckGallery.changeLang() - invalidateOptionsMenu() so the action-bar menu
     (Shuffle/Discard) re-inflates in the new locale on the in-place switch.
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

# 1. LangHelper.apply(): remove the en early-return.
patch("smali/reynier/eldritchcompanion/LangHelper.smali",
    '    const-string v1, "en"\n'
    '    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n'
    '    move-result v1\n'
    '    if-nez v1, :return\n\n'
    '    invoke-virtual {p0}, Landroid/content/Context;->getResources()',
    '    invoke-virtual {p0}, Landroid/content/Context;->getResources()',
    "LangHelper.apply: drop en early-return")

# 2. LangHelper.set(): retranslate decks (null-guarded) before recreate.
patch("smali/reynier/eldritchcompanion/LangHelper.smali",
    "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->apply(Landroid/content/Context;)V\n"
    "    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public static styleFooter(Landroid/app/Activity;)V",
    "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->apply(Landroid/content/Context;)V\n\n"
    "    sget-object v0, Lreynier/eldritchcompanion/Decks;->CARDS:Lreynier/eldritchcompanion/Decks;\n"
    "    if-eqz v0, :skip_retranslate\n"
    "    invoke-virtual {v0}, Lreynier/eldritchcompanion/Decks;->retranslate()V\n"
    "    :skip_retranslate\n\n"
    "    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public static styleFooter(Landroid/app/Activity;)V",
    "LangHelper.set: retranslate before recreate")

# 3. DeckGallery.changeLang(): re-inflate the options menu on in-place switch.
patch("smali/reynier/eldritchcompanion/GUI/DeckGallery.smali",
    "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->styleFooter(Landroid/app/Activity;)V\n\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public setGlossaryToggle(Landroid/view/View;)V",
    "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->styleFooter(Landroid/app/Activity;)V\n\n"
    "    invoke-virtual {p0}, Landroid/app/Activity;->invalidateOptionsMenu()V\n\n"
    "    return-void\n"
    ".end method\n\n"
    ".method public setGlossaryToggle(Landroid/view/View;)V",
    "DeckGallery.changeLang: invalidateOptionsMenu")

print("Language-switch fixes applied.")
