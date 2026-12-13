#!/usr/bin/env python3
"""Turn the Remove Expedition screen into an Expedition Deck screen in a decompiled tree.

Usage: python build/customize_expedition.py <tree>   (work_merged, work, work_bg)

- main screen: the "Remove" button becomes "Customize"; the screen title becomes "Expedition Deck"
- the location list also shows locations whose cards were removed
- buttons: "Set as next" (moves one card of that location to the top of the EXPEDITION deck),
  "Remove" (unchanged), "Return" (puts removed cards of that location back and shuffles)
Idempotent: re-running is a no-op.
"""
import re, sys
from pathlib import Path

tree = Path(sys.argv[1])

# keyed by the language of the existing "Remove" label
T = {
    "Remove": dict(set_next="Set as next", ret="Return", customize="Customize", title="Expedition Deck"),
    "Убрать": dict(set_next="Сделать следующей", ret="Вернуть", customize="Настроить", title="Колода экспедиций"),
    "Махни":  dict(set_next="Направи следваща", ret="Върни", customize="Настрой", title="Тесте за експедиции"),
}

DECKS_METHODS = '''.method public setExpeditionLocation(Ljava/lang/String;)V
    .locals 4
    .param p1, "region"    # Ljava/lang/String;

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/Decks;->decks:Ljava/util/Map;

    const-string v3, "EXPEDITION"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const/4 v0, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/github/javormin/eldritchcompanion/Card;

    iget-object v3, v2, Lio/github/javormin/eldritchcompanion/Card;->topHeader:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-interface {v1, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public returnExpeditions(Ljava/lang/String;)V
    .locals 6
    .param p1, "region"    # Ljava/lang/String;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/Decks;->decks:Ljava/util/Map;

    const-string v4, "DISCARD"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    iget-object v3, p0, Lio/github/javormin/eldritchcompanion/Decks;->decks:Ljava/util/Map;

    const-string v4, "EXPEDITION"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v0, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/github/javormin/eldritchcompanion/Card;

    iget-object v3, v4, Lio/github/javormin/eldritchcompanion/Card;->topHeader:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v4, Lio/github/javormin/eldritchcompanion/Card;->encountered:Ljava/lang/String;

    const-string v5, "removed"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "NONE"

    iput-object v3, v4, Lio/github/javormin/eldritchcompanion/Card;->encountered:Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    return-void
.end method

.method public getRemovedExpeditionLocations()Ljava/util/Set;
    .locals 5

    new-instance v1, Ljava/util/TreeSet;

    invoke-direct {v1}, Ljava/util/TreeSet;-><init>()V

    iget-object v2, p0, Lio/github/javormin/eldritchcompanion/Decks;->decks:Ljava/util/Map;

    const-string v3, "DISCARD"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/github/javormin/eldritchcompanion/Card;

    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/Card;->encountered:Ljava/lang/String;

    const-string v4, "removed"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :goto_0

    iget-object v3, v0, Lio/github/javormin/eldritchcompanion/Card;->topHeader:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

'''

# one click handler per Decks method; same body as the original removeExpeditions handler
HANDLER = '''
.method public {name}(Landroid/view/View;)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;

    const v2, 0x7f040020

    invoke-virtual {{p0, v2}}, Lio/github/javormin/eldritchcompanion/GUI/RemoveExpedition;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioGroup;

    invoke-virtual {{v1}}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v2

    invoke-virtual {{p0, v2}}, Lio/github/javormin/eldritchcompanion/GUI/RemoveExpedition;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    sget-object v3, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {{v0}}, Landroid/widget/RadioButton;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {{v3, v2}}, Lio/github/javormin/eldritchcompanion/Decks;->{decks_method}(Ljava/lang/String;)V

    invoke-virtual {{p0}}, Lio/github/javormin/eldritchcompanion/GUI/RemoveExpedition;->finish()V

    return-void
.end method
'''

# getLocations(): also list locations whose cards sit removed in the discard pile
LOCATIONS_OLD = '''    :cond_0
    return-object v1
.end method'''
LOCATIONS_NEW = '''    :cond_0
    sget-object v2, Lio/github/javormin/eldritchcompanion/Decks;->CARDS:Lio/github/javormin/eldritchcompanion/Decks;

    invoke-virtual {v2}, Lio/github/javormin/eldritchcompanion/Decks;->getRemovedExpeditionLocations()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v1
.end method'''

BUTTON = ('<Button n1:textSize="20.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" '
          'n1:background="@drawable/round_button" n1:paddingLeft="24.0dip" n1:paddingRight="24.0dip" '
          'n1:layout_width="wrap_content" n1:layout_height="wrap_content" n1:minWidth="120.0dip" '
          'n1:layout_marginTop="{top}" n1:text="{label}" n1:onClick="{onclick}" />')
INDENT = "\n            "


def edit(path, marker, fn):
    """Apply fn(text) unless marker is already present. Keeps the file's own line endings."""
    raw = open(path, encoding="utf-8", newline="").read()
    if marker in raw:
        return
    crlf = "\r\n" in raw
    text = raw.replace("\r\n", "\n")
    new = fn(text)
    assert new != text, f"no anchor found in {path}"
    open(path, "w", encoding="utf-8", newline="").write(new.replace("\n", "\r\n") if crlf else new)


# Card.encountered is nullable by design: the gallery's Discard action calls
# discardCard(region, id, null), and the original saveGame skips the attribute when it is null.
# Comparing it receiver-first crashed the Expedition Deck screen after any such discard, so the
# two comparisons above are constant-first. This repairs the same code in a tree decompiled from
# an APK shipped before the fix; on freshly generated smali it is a no-op, so it stays idempotent.
NULL_UNSAFE_ENCOUNTERED = re.compile(
    r"iget-object (v\d+), v\d+, Lio/github/javormin/eldritchcompanion/Card;->encountered:Ljava/lang/String;"
    r"\s*const-string (v\d+), \"removed\"\s*invoke-virtual \{\1, \2\}, Ljava/lang/String;->equals")


def fix_null_unsafe_encountered(path):
    raw = open(path, encoding="utf-8", newline="").read()
    new = NULL_UNSAFE_ENCOUNTERED.sub(
        lambda m: m.group(0).replace("{%s, %s}" % (m.group(1), m.group(2)),
                                     "{%s, %s}" % (m.group(2), m.group(1))), raw)
    if new != raw:
        open(path, "w", encoding="utf-8", newline="").write(new)


smali = tree / "smali/io/github/javormin/eldritchcompanion"
edit(smali / "Decks.smali", "setExpeditionLocation",
     lambda t: t.replace(".method public shuffleDeck(", DECKS_METHODS + ".method public shuffleDeck(", 1))
edit(smali / "GUI/RemoveExpedition.smali", "setNextExpedition",
     lambda t: re.sub(r"(\.method public removeExpeditions\(.*?\.end method\n)",
                      lambda m: m.group(1) + HANDLER.format(name="setNextExpedition", decks_method="setExpeditionLocation")
                                + HANDLER.format(name="returnExpeditions", decks_method="returnExpeditions"),
                      t, count=1, flags=re.S))
edit(smali / "GUI/RemoveExpedition.smali", "getRemovedExpeditionLocations",
     lambda t: t.replace(LOCATIONS_OLD, LOCATIONS_NEW, 1))
fix_null_unsafe_encountered(smali / "Decks.smali")

# The Remove button's label is either a resource (@string/btn_remove, merged tree) or an inline
# literal ("Убрать" / "Махни", single-language trees); new labels follow the same convention.
def labels_for(text_attr):
    if text_attr.startswith("@"):
        return dict(set_next="@string/btn_set_next", ret="@string/btn_return", customize="@string/btn_customize")
    return T[text_attr]

def add_buttons(t):
    remove = re.search(r'n1:layout_marginTop="40.0dip" n1:layout_marginBottom="40.0dip" n1:text="([^"]*)" n1:onClick="removeExpeditions"', t)
    L = labels_for(remove.group(1))
    t = t.replace(remove.group(0), remove.group(0).replace('marginTop="40.0dip" n1:layout_marginBottom="40.0dip"', 'marginTop="20.0dip"'), 1)
    set_next = BUTTON.format(top="40.0dip", label=L["set_next"], onclick="setNextExpedition")
    ret = BUTTON.format(top="20.0dip", label=L["ret"], onclick="returnExpeditions").replace(
        "n1:layout_marginTop", 'n1:layout_marginBottom="40.0dip" n1:layout_marginTop')
    t = t.replace("<Button ", set_next + INDENT + "<Button ", 1)
    return re.sub(r'( *)(<Button [^\n]*removeExpeditions" />\n)', lambda m: m.group(0) + m.group(1) + ret + "\n", t, count=1)

for layout in tree.glob("res/layout*/activity_remove_expedition.xml"):
    edit(layout, "setNextExpedition", add_buttons)

def rename_main_button(t):
    m = re.search(r'n1:text="([^"]*)"( n1:height="75.0dip" n1:singleLine="true" n1:layout_weight="2.0" n1:onClick="removeExpedition")', t)
    return t.replace(m.group(0), f'n1:text="{labels_for(m.group(1))["customize"]}"{m.group(2)}', 1)

for layout in tree.glob("res/layout*/activity_eldritch_companion.xml"):
    cur = re.search(r'n1:text="([^"]*)" n1:height="75.0dip" n1:singleLine="true" n1:layout_weight="2.0" n1:onClick="removeExpedition"',
                    open(layout, encoding="utf-8").read()).group(1)
    edit(layout, labels_for(cur)["customize"] if cur.startswith("@") or cur in T else cur, rename_main_button)

def add_strings(t):
    m = re.search(r'(<string name="btn_remove">(.*?)</string>)(\n)', t)
    L, nl = T[m.group(2)], m.group(3)
    new = (f'{m.group(1)}{nl}    <string name="btn_set_next">{L["set_next"]}</string>{nl}'
           f'    <string name="btn_return">{L["ret"]}</string>{nl}    <string name="btn_customize">{L["customize"]}</string>{nl}')
    return t.replace(m.group(0), new, 1)

OLD_TITLES = {"Remove Expedition": "Remove", "Убрать экспедицию": "Убрать", "Махни експедиция": "Махни"}

def retitle(t):
    for old, lang in OLD_TITLES.items():
        t = t.replace(f'<string name="title_activity_remove_expedition">{old}</string>',
                      f'<string name="title_activity_remove_expedition">{T[lang]["title"]}</string>', 1)
    return t

def add_public(t):
    ids = [int(x, 16) for x in re.findall(r'<public type="string" name="\w+" id="(0x[0-9a-f]+)" />', t)]
    end = t.index("\n", t.rindex('<public type="string"')) + 1
    lines = "".join(f'    <public type="string" name="{n}" id="0x{max(ids) + i + 1:08x}" />\n'
                    for i, n in enumerate(["btn_set_next", "btn_return", "btn_customize"]))
    return t[:end] + lines + t[end:]

uses_resource = "@string/btn_set_next" in open(tree / "res/layout/activity_remove_expedition.xml", encoding="utf-8").read()
for path in tree.glob("res/values*/strings.xml"):
    text = open(path, encoding="utf-8").read()
    if uses_resource and 'name="btn_remove"' in text:
        edit(path, "btn_set_next", add_strings)
    if any(f">{old}</string>" in text for old in OLD_TITLES):
        edit(path, "\x00", retitle)
if uses_resource:
    edit(tree / "res/values/public.xml", "btn_set_next", add_public)

# self-check
checks = [(smali / "Decks.smali", ".method public setExpeditionLocation"),
          (smali / "Decks.smali", ".method public returnExpeditions"),
          (smali / "Decks.smali", ".method public getRemovedExpeditionLocations"),
          (smali / "GUI/RemoveExpedition.smali", ".method public setNextExpedition"),
          (smali / "GUI/RemoveExpedition.smali", ".method public returnExpeditions"),
          (smali / "GUI/RemoveExpedition.smali", "getRemovedExpeditionLocations"),
          (tree / "res/layout/activity_remove_expedition.xml", 'n1:onClick="setNextExpedition"'),
          (tree / "res/layout/activity_remove_expedition.xml", 'n1:onClick="returnExpeditions"')]
if uses_resource:
    checks += [(tree / "res/values/strings.xml", 'name="btn_return"'), (tree / "res/values/public.xml", 'name="btn_customize"'),
               (tree / "res/layout/activity_eldritch_companion.xml", "@string/btn_customize")]
for path, marker in checks:
    assert open(path, encoding="utf-8").read().count(marker) == 1, f"{path}: {marker}"
decks = open(smali / "Decks.smali", encoding="utf-8", newline="").read()
assert decks.count('const-string v4, "removed"') + decks.count('const-string v5, "removed"') == 2
assert not NULL_UNSAFE_ENCOUNTERED.search(decks), "Card.encountered compared receiver-first"
for path in tree.glob("res/values*/strings.xml"):
    assert not any(f">{old}</string>" in open(path, encoding="utf-8").read() for old in OLD_TITLES), f"{path}: title not renamed"
print(f"ok: {tree}")
