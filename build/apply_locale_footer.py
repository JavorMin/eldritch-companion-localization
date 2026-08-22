#!/usr/bin/env python3
"""Apply ticket-03 locale footer to a pristine work_merged/ tree.
Creates: LangHelper.smali, values-ru/strings.xml, values-bg/strings.xml.
Modifies: ids.xml, public.xml, R$id.smali, strings.xml, 4 layouts (+large), 4 smali activities."""
import sys, os, glob

WORK = sys.argv[1] if len(sys.argv) > 1 else "../work_merged"

def edit(path, pairs):
    if not os.path.exists(path):
        print(f"  SKIP (absent): {path}"); return
    t = open(path, encoding="utf-8").read()
    for old, new, n in pairs:
        c = t.count(old)
        if c != n:
            raise SystemExit(f"!! {os.path.basename(path)}: expected {n}x  {old!r}  found {c}")
        t = t.replace(old, new)
    open(path, "w", encoding="utf-8", newline="").write(t)
    print(f"  OK {os.path.relpath(path, WORK)}  ({len(pairs)} edits)")

def write_file(path, content):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    open(path, "w", encoding="utf-8", newline="").write(content)
    print(f"  WRITE {os.path.relpath(path, WORK)}")

FOOTER_XML = """\
    <LinearLayout n1:orientation="horizontal" n1:layout_width="fill_parent" n1:layout_height="50.0dip">
        <Button n1:id="@id/zLangEn" n1:layout_width="0.0dip" n1:layout_height="fill_parent" n1:layout_weight="1.0" n1:text="EN" n1:onClick="setLangEn" />
        <Button n1:id="@id/zLangRu" n1:layout_width="0.0dip" n1:layout_height="fill_parent" n1:layout_weight="1.0" n1:text="RU" n1:onClick="setLangRu" />
        <Button n1:id="@id/zLangBg" n1:layout_width="0.0dip" n1:layout_height="fill_parent" n1:layout_weight="1.0" n1:text="BG" n1:onClick="setLangBg" />
    </LinearLayout>
</LinearLayout>"""

SETLANG_SMALI = """
.method public setLangEn(Landroid/view/View;)V
    .locals 1
    .param p1, "view"
    const-string v0, "en"
    invoke-static {p0, v0}, Lreynier/eldritchcompanion/LangHelper;->set(Landroid/app/Activity;Ljava/lang/String;)V
    return-void
.end method

.method public setLangRu(Landroid/view/View;)V
    .locals 1
    .param p1, "view"
    const-string v0, "ru"
    invoke-static {p0, v0}, Lreynier/eldritchcompanion/LangHelper;->set(Landroid/app/Activity;Ljava/lang/String;)V
    return-void
.end method

.method public setLangBg(Landroid/view/View;)V
    .locals 1
    .param p1, "view"
    const-string v0, "bg"
    invoke-static {p0, v0}, Lreynier/eldritchcompanion/LangHelper;->set(Landroid/app/Activity;Ljava/lang/String;)V
    return-void
.end method
"""

# ---- A. New files ----

write_file(f"{WORK}/smali/reynier/eldritchcompanion/LangHelper.smali", """\
.class public Lreynier/eldritchcompanion/LangHelper;
.super Ljava/lang/Object;
.source "LangHelper.java"

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static apply(Landroid/content/Context;)V
    .locals 4

    const-string v0, "app"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lang"
    const-string v2, "en"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0

    const-string v1, "en"
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :return

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v2
    new-instance v3, Ljava/util/Locale;
    invoke-direct {v3, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V
    iput-object v3, v2, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    :return
    return-void
.end method

.method public static getLang(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, "app"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "lang"
    const-string v2, "en"
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static set(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    const-string v0, "app"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "lang"
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->apply(Landroid/content/Context;)V
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    return-void
.end method

.method public static styleFooter(Landroid/app/Activity;)V
    .locals 5

    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->getLang(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0

    const v1, 0x7f04003e
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1

    const v2, 0x7f04003f
    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2

    const v3, 0x7f04003d
    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3

    if-eqz v1, :return

    const/4 v4, 0x1
    invoke-virtual {v1, v4}, Landroid/view/View;->setEnabled(Z)V
    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V
    invoke-virtual {v3, v4}, Landroid/view/View;->setEnabled(Z)V

    const-string v4, "en"
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :not_en
    const/4 v4, 0x0
    invoke-virtual {v1, v4}, Landroid/view/View;->setEnabled(Z)V
    goto :return

    :not_en
    const-string v4, "ru"
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :not_ru
    const/4 v4, 0x0
    invoke-virtual {v2, v4}, Landroid/view/View;->setEnabled(Z)V
    goto :return

    :not_ru
    const/4 v4, 0x0
    invoke-virtual {v3, v4}, Landroid/view/View;->setEnabled(Z)V

    :return
    return-void
.end method
""")

write_file(f"{WORK}/res/values-ru/strings.xml", """\
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="deck_menu_discard_card">Сбросить карту</string>
    <string name="deck_menu_shuffle_deck">Перемешать колоду</string>
    <string name="discard_menu_remove_card">Убрать карту</string>
    <string name="main_menu_end_game">Завершить игру</string>
    <string name="title_activity_remove_expedition">Убрать экспедицию</string>
    <string name="title_activity_three_part_card">Регион</string>

    <string name="setup_select_expansions">Выберите дополнения</string>
    <string name="setup_base">Базовая игра</string>
    <string name="setup_forsaken_lore">Забытые знания</string>
    <string name="setup_mountains_of_madness">Хребты безумия</string>
    <string name="setup_antarctica">Антарктида</string>
    <string name="setup_strange_remnants">Загадочные руины</string>
    <string name="setup_cosmic_alignment">Космическое выравнивание — карта пролога</string>
    <string name="setup_under_the_pyramids">Под пирамидами</string>
    <string name="setup_egypt">Египет</string>
    <string name="setup_litany_of_secrets">Литания тайн — карта пролога</string>
    <string name="setup_signs_of_carcosa">Знаки Каркозы</string>
    <string name="setup_the_dreamlands">Мир снов</string>
    <string name="setup_dreamlands_board">Поле Мира снов</string>
    <string name="setup_cities_in_ruin">Города в руинах</string>
    <string name="setup_masks_of_nyarlathotep">Маски Ньярлатотепа</string>
    <string name="setup_select_ancient_one">Выберите Древнего</string>
    <string name="setup_start">Начать</string>
    <string name="setup_continue">Продолжить</string>

    <string name="btn_americas">Аркхэм — Сан-Франциско — Буэнос-Айрес</string>
    <string name="btn_europe">Лондон — Рим — Стамбул</string>
    <string name="btn_asia">Шанхай — Токио — Сидней</string>
    <string name="btn_ant_west">Город Старцев — Плато Ленг — Снежные горы</string>
    <string name="btn_ant_east">Мёрзлая пустошь — Озёрный лагерь — Аванпост Мискатоника</string>
    <string name="btn_africa">Пустыня Сахара — Тель-эль-Амарна — река Нил</string>
    <string name="btn_egypt">Александрия — Ломаная пирамида — Каир</string>
    <string name="btn_dreamlands">Селефаис — Ултар — Дилат-Лин</string>
    <string name="btn_general">Город — Дикая местность — Море</string>
    <string name="btn_gate">Врата</string>
    <string name="btn_expedition">Экспедиция [LOCATION]</string>
    <string name="btn_remove">Убрать</string>
    <string name="btn_mystic_ruins">Мистические руины [LOCATION]</string>
    <string name="btn_dream_quest">Сон-Странствие [LOCATION]</string>
    <string name="btn_research">Исследование</string>
    <string name="btn_ant_research">Исследование Антарктиды</string>
    <string name="btn_special1">Особая-1</string>
    <string name="btn_special2">Особая-2</string>
    <string name="btn_special3">Особая-3</string>
    <string name="btn_disaster">Бедствие</string>
    <string name="btn_devastation">Опустошение</string>
    <string name="btn_discard">Сброс</string>
</resources>
""")

write_file(f"{WORK}/res/values-bg/strings.xml", """\
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="deck_menu_discard_card">Сложи карта</string>
    <string name="deck_menu_shuffle_deck">Разбъркай тестето</string>
    <string name="discard_menu_remove_card">Махни карта</string>
    <string name="main_menu_end_game">Край на играта</string>
    <string name="title_activity_remove_expedition">Махни експедиция</string>
    <string name="title_activity_three_part_card">Регион</string>

    <string name="setup_select_expansions">Избери допълнения</string>
    <string name="setup_base">Основна игра</string>
    <string name="setup_forsaken_lore">Забравени знания</string>
    <string name="setup_mountains_of_madness">Планините на лудостта</string>
    <string name="setup_antarctica">Антарктида</string>
    <string name="setup_strange_remnants">Загадъчни останки</string>
    <string name="setup_cosmic_alignment">Космическо подравняване — карта прелюдия</string>
    <string name="setup_under_the_pyramids">Под пирамидите</string>
    <string name="setup_egypt">Египет</string>
    <string name="setup_litany_of_secrets">Литания от тайни — карта прелюдия</string>
    <string name="setup_signs_of_carcosa">Знаците на Каркоза</string>
    <string name="setup_the_dreamlands">Светът на сънищата</string>
    <string name="setup_dreamlands_board">Табло на Света на сънищата</string>
    <string name="setup_cities_in_ruin">Градове в руини</string>
    <string name="setup_masks_of_nyarlathotep">Маските на Нярлатотеп</string>
    <string name="setup_select_ancient_one">Избери Древен</string>
    <string name="setup_start">Започни</string>
    <string name="setup_continue">Продължи</string>

    <string name="btn_americas">Аркам — Сан Франциско — Буенос Айрес</string>
    <string name="btn_europe">Лондон — Рим — Истанбул</string>
    <string name="btn_asia">Шанхай — Токио — Сидни</string>
    <string name="btn_ant_west">Градът на Древните — Платото Ленг — Снежните планини</string>
    <string name="btn_ant_east">Замръзналата пустош — Езерният лагер — Пост Мискатоник</string>
    <string name="btn_africa">Пустинята Сахара — Тел ел-Амарна — река Нил</string>
    <string name="btn_egypt">Александрия — Пречупената пирамида — Кайро</string>
    <string name="btn_dreamlands">Целефаис — Ултар — Дилат-Лийн</string>
    <string name="btn_general">Град — Дива местност — Море</string>
    <string name="btn_gate">Портал</string>
    <string name="btn_expedition">Експедиция [LOCATION]</string>
    <string name="btn_remove">Махни</string>
    <string name="btn_mystic_ruins">Мистични руини [LOCATION]</string>
    <string name="btn_dream_quest">Сън-Странствие [LOCATION]</string>
    <string name="btn_research">Изследване</string>
    <string name="btn_ant_research">Изследване на Антарктида</string>
    <string name="btn_special1">Особена-1</string>
    <string name="btn_special2">Особена-2</string>
    <string name="btn_special3">Особена-3</string>
    <string name="btn_disaster">Бедствие</string>
    <string name="btn_devastation">Опустошение</string>
    <string name="btn_discard">Сложени</string>
</resources>
""")

# ---- B. IDs ----

edit(f"{WORK}/res/values/ids.xml", [
    ('    <item type="id" name="viewpager" />\n</resources>',
     '    <item type="id" name="viewpager" />\n'
     '    <item type="id" name="zLangBg" />\n'
     '    <item type="id" name="zLangEn" />\n'
     '    <item type="id" name="zLangRu" />\n</resources>', 1),
])

edit(f"{WORK}/res/values/public.xml", [
    ('    <public type="id" name="viewpager" id="0x7f04003c" />\n</resources>',
     '    <public type="id" name="viewpager" id="0x7f04003c" />\n'
     '    <public type="id" name="zLangBg" id="0x7f04003d" />\n'
     '    <public type="id" name="zLangEn" id="0x7f04003e" />\n'
     '    <public type="id" name="zLangRu" id="0x7f04003f" />\n</resources>', 1),
])

edit(f"{WORK}/smali/reynier/eldritchcompanion/R$id.smali", [
    ('.field public static final viewpager:I = 0x7f04003c\n',
     '.field public static final viewpager:I = 0x7f04003c\n'
     '\n.field public static final zLangBg:I = 0x7f04003d\n'
     '\n.field public static final zLangEn:I = 0x7f04003e\n'
     '\n.field public static final zLangRu:I = 0x7f04003f\n', 1),
])

# ---- C. strings.xml : add @string keys for all UI labels ----

NEW_STRINGS = """\

    <string name="setup_select_expansions">Select Expansions</string>
    <string name="setup_base">Base</string>
    <string name="setup_forsaken_lore">Forsaken Lore</string>
    <string name="setup_mountains_of_madness">Mountains of Madness</string>
    <string name="setup_antarctica">Antarctica</string>
    <string name="setup_strange_remnants">Strange Remnants</string>
    <string name="setup_cosmic_alignment">Cosmic Alignment - Prelude Card</string>
    <string name="setup_under_the_pyramids">Under the Pyramids</string>
    <string name="setup_egypt">Egypt</string>
    <string name="setup_litany_of_secrets">Litany of Secrets - Prelude Card</string>
    <string name="setup_signs_of_carcosa">Signs of Carcosa</string>
    <string name="setup_the_dreamlands">The Dreamlands</string>
    <string name="setup_dreamlands_board">Dreamlands Board</string>
    <string name="setup_cities_in_ruin">Cities in Ruin</string>
    <string name="setup_masks_of_nyarlathotep">Masks of Nyarlathotep</string>
    <string name="setup_select_ancient_one">Select Ancient One</string>
    <string name="setup_start">Start</string>
    <string name="setup_continue">Continue</string>

    <string name="btn_americas">Arkham - San Francisco - Buenos Aires</string>
    <string name="btn_europe">London - Rome - Istanbul</string>
    <string name="btn_asia">Shanghai - Tokyo - Sydney</string>
    <string name="btn_ant_west">City of the Elder Things - Plateau of Leng - Snowy Mountains</string>
    <string name="btn_ant_east">Frozen Waste - Lake Camp - Miskatonic Outpost</string>
    <string name="btn_africa">The Sahara Desert - Tel el-Amarna - The Nile River</string>
    <string name="btn_egypt">Alexandria - The Bent Pyramid - Cairo</string>
    <string name="btn_dreamlands">Celephaïs - Ulthar - Dylath-Leen</string>
    <string name="btn_general">City - Wilderness - Sea</string>
    <string name="btn_gate">Gate</string>
    <string name="btn_expedition">Expedition [LOCATION]</string>
    <string name="btn_remove">Remove</string>
    <string name="btn_mystic_ruins">Mystic Ruins [LOCATION]</string>
    <string name="btn_dream_quest">Dream-Quest [LOCATION]</string>
    <string name="btn_research">Research</string>
    <string name="btn_ant_research">Antarctica Research</string>
    <string name="btn_special1">Special-1</string>
    <string name="btn_special2">Special-2</string>
    <string name="btn_special3">Special-3</string>
    <string name="btn_disaster">Disaster</string>
    <string name="btn_devastation">Devastation</string>
    <string name="btn_discard">Discard</string>
    <string name="label_current">Current:</string>"""

edit(f"{WORK}/res/values/strings.xml", [
    ('    <string name="title_activity_three_part_card">Region</string>\n</resources>',
     '    <string name="title_activity_three_part_card">Region</string>\n' + NEW_STRINGS + '\n</resources>', 1),
])

# ---- D. Layouts : write complete target content (root element changed on 3 of 4) ----

LAYOUT_SETUP = """\
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout n1:orientation="vertical" n1:layout_width="fill_parent" n1:layout_height="fill_parent"
  xmlns:n1="http://schemas.android.com/apk/res/android">
    <ScrollView n1:orientation="vertical" n1:id="@id/setupScrollView" n1:paddingLeft="@dimen/activity_horizontal_margin" n1:paddingTop="@dimen/activity_vertical_margin" n1:paddingRight="@dimen/activity_horizontal_margin" n1:paddingBottom="@dimen/activity_vertical_margin" n1:scrollbars="none" n1:layout_width="fill_parent" n1:layout_height="0.0dip" n1:layout_weight="1.0">
        <LinearLayout n1:orientation="vertical" n1:id="@id/linearLayout" n1:layout_width="fill_parent" n1:layout_height="wrap_content" n1:weightSum="1.0">
            <TextView n1:textSize="25.0dip" n1:gravity="center" n1:id="@id/expanHeader" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:layout_marginLeft="0.0dip" n1:layout_marginTop="0.0dip" n1:text="@string/setup_select_expansions" n1:layout_alignParentLeft="true" n1:layout_alignParentTop="true" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/baseBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:checked="true" n1:text="@string/setup_base" n1:layout_below="@id/expanHeader" n1:layout_alignParentLeft="true" n1:onClick="populateSpinner" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/forsakenLoreBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_forsaken_lore" n1:layout_below="@id/baseBox" n1:layout_alignParentLeft="true" n1:onClick="populateSpinner" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/mountainsOfMadnessBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_mountains_of_madness" n1:layout_below="@id/forsakenLoreBox" n1:layout_alignParentLeft="true" n1:onClick="toggleAntarctica" />
            <CheckBox n1:enabled="false" n1:textSize="20.0dip" n1:id="@id/antarcticaBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginLeft="30.0dip" n1:layout_marginTop="5.0dip" n1:text="@string/setup_antarctica" n1:layout_below="@id/mountainsOfMadnessBox" n1:layout_alignParentLeft="true" n1:layout_centerVertical="true" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/strangeRemnantsBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_strange_remnants" n1:layout_below="@id/antarcticaBox" n1:layout_alignParentLeft="true" n1:onClick="toggleCosmicAlignment" />
            <CheckBox n1:enabled="false" n1:textSize="20.0dip" n1:gravity="top" n1:id="@id/cosmicAlignmentBox" n1:layout_width="wrap_content" n1:layout_height="wrap_content" n1:layout_marginLeft="30.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_cosmic_alignment" n1:layout_alignParentLeft="true" n1:layout_centerVertical="true" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/underThePyramidsBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:checked="false" n1:text="@string/setup_under_the_pyramids" n1:layout_below="@id/strangeRemnantsBox" n1:layout_alignParentLeft="true" n1:onClick="toggleEgyptAndLitany" />
            <CheckBox n1:enabled="false" n1:textSize="20.0dip" n1:id="@id/egyptBox" n1:layout_width="fill_parent" n1:layout_height="wrap_content" n1:layout_marginLeft="30.0dip" n1:checked="false" n1:text="@string/setup_egypt" n1:layout_alignParentLeft="true" n1:layout_centerVertical="true" />
            <CheckBox n1:enabled="false" n1:textSize="20.0dip" n1:gravity="top" n1:id="@id/litanyOfSecretsBox" n1:layout_width="fill_parent" n1:layout_height="wrap_content" n1:layout_marginLeft="30.0dip" n1:checked="false" n1:text="@string/setup_litany_of_secrets" n1:layout_alignParentLeft="true" n1:layout_centerVertical="true" n1:onClick="togglePreludeCards" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/signsOfCarcosaBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_signs_of_carcosa" n1:layout_alignParentLeft="true" n1:onClick="populateSpinner" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/theDreamlandsBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_the_dreamlands" n1:layout_alignParentLeft="true" n1:onClick="toggleDreamlandsBoard" />
            <CheckBox n1:enabled="false" n1:textSize="20.0dip" n1:id="@id/dreamlandsBoardBox" n1:layout_width="fill_parent" n1:layout_height="fill_parent" n1:layout_marginLeft="30.0dip" n1:checked="false" n1:text="@string/setup_dreamlands_board" n1:layout_weight="0.16" n1:layout_alignParentLeft="true" n1:layout_centerVertical="true" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/citiesInRuinBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_cities_in_ruin" n1:layout_below="@id/dreamlandsBoardBox" n1:layout_alignParentLeft="true" n1:onClick="populateSpinner" />
            <CheckBox n1:textSize="20.0dip" n1:id="@id/masksOfNyarlathotepBox" n1:layout_width="fill_parent" n1:layout_height="25.0dip" n1:layout_marginTop="5.0dip" n1:checked="false" n1:text="@string/setup_masks_of_nyarlathotep" n1:layout_below="@id/citiesInRuinBox" n1:layout_alignParentLeft="true" n1:onClick="populateSpinner" />
            <TextView n1:textSize="25.0dip" n1:gravity="center" n1:id="@id/ancientHeader" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:layout_marginTop="20.0dip" n1:text="@string/setup_select_ancient_one" n1:layout_below="@id/masksOfNyarlathotepBox" n1:layout_alignParentLeft="true" />
            <Spinner n1:layout_gravity="center_horizontal" n1:id="@id/spinner" n1:layout_width="350.0dip" n1:layout_height="wrap_content" n1:layout_below="@id/ancientHeader" n1:layout_centerHorizontal="true" n1:spinnerMode="dropdown" />
            <Button n1:textSize="25.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/startButton" n1:background="@drawable/round_button" n1:layout_width="145.0dip" n1:layout_height="30.0dip" n1:layout_marginTop="10.0dip" n1:text="@string/setup_start" n1:layout_centerHorizontal="true" n1:onClick="startGame" />
            <Button n1:textSize="25.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/continueButton" n1:background="@drawable/round_button" n1:layout_width="145.0dip" n1:layout_height="30.0dip" n1:layout_marginTop="5.0dip" n1:text="@string/setup_continue" n1:layout_centerHorizontal="true" n1:onClick="continueGame" />
        </LinearLayout>
    </ScrollView>
""" + FOOTER_XML + "\n"

LAYOUT_MAIN = """\
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout n1:orientation="vertical" n1:layout_width="fill_parent" n1:layout_height="fill_parent"
  xmlns:n1="http://schemas.android.com/apk/res/android">
    <ScrollView n1:orientation="vertical" n1:id="@id/mainScrollView" n1:paddingLeft="@dimen/activity_horizontal_margin" n1:paddingTop="@dimen/activity_vertical_margin" n1:paddingRight="@dimen/activity_horizontal_margin" n1:paddingBottom="@dimen/activity_vertical_margin" n1:scrollbars="none" n1:layout_width="fill_parent" n1:layout_height="0.0dip" n1:layout_weight="1.0">
        <LinearLayout n1:orientation="vertical" n1:layout_width="fill_parent" n1:layout_height="fill_parent">
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/americasButton" n1:background="#ff00741e" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_americas" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/europeButton" n1:background="#ffc96900" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_europe" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/asiaButton" n1:background="#ff5a0e8a" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_asia" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/antWestButton" n1:background="#ffb897bb" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_ant_west" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/antEastButton" n1:background="#a1746100" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_ant_east" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/africaButton" n1:background="#ff7b5000" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_africa" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/egyptButton" n1:background="#ffb60101" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_egypt" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/dreamlandsButton" n1:background="#ff8caa2f" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_dreamlands" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/generalButton" n1:background="#5e000000" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_general" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/gateButton" n1:background="#fe00cd5b" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:layout_marginTop="10.0dip" n1:text="@string/btn_gate" n1:height="75.0dip" n1:onClick="drawCard" />
            <LinearLayout n1:orientation="horizontal" n1:id="@id/expLayout" n1:layout_width="fill_parent" n1:layout_height="wrap_content" n1:layout_marginTop="10.0dip" n1:weightSum="6.0">
                <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/expeditionButton" n1:background="#ff1a0077" n1:layout_width="0.0dip" n1:layout_height="50.0dip" n1:text="@string/btn_expedition" n1:height="75.0dip" n1:layout_weight="4.0" n1:onClick="drawCard" />
                <Button n1:textSize="15.0dip" n1:layout_gravity="fill_horizontal|center" n1:id="@id/removeButton" n1:layout_width="0.0dip" n1:layout_height="50.0dip" n1:text="@string/btn_remove" n1:height="75.0dip" n1:singleLine="true" n1:layout_weight="2.0" n1:onClick="removeExpedition" />
            </LinearLayout>
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/mysticRuinsButton" n1:background="#a21d00f2" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_mystic_ruins" n1:height="75.0dip" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/dreamQuestButton" n1:background="#ff5e30ad" n1:layout_width="fill_parent" n1:layout_height="wrap_content" n1:text="@string/btn_dream_quest" n1:height="50.0dip" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/researchButton" n1:background="#ff000000" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:layout_marginTop="10.0dip" n1:text="@string/btn_research" n1:height="75.0dip" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/antResearchButton" n1:background="#d98b4512" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_ant_research" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/special1Button" n1:background="#d9578b84" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:layout_marginTop="10.0dip" n1:text="@string/btn_special1" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/special2Button" n1:background="#d92c8b5e" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_special2" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/special3Button" n1:background="#d9075e35" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_special3" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/disasterButton" n1:background="@android:color/holo_blue_dark" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:layout_marginTop="10.0dip" n1:text="@string/btn_disaster" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/devastationButton" n1:background="@android:color/holo_red_light" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:text="@string/btn_devastation" n1:onClick="drawCard" />
            <Button n1:textSize="15.0dip" n1:textColor="#ffffffff" n1:id="@id/discardButton" n1:background="#ff3d4876" n1:layout_width="fill_parent" n1:layout_height="50.0dip" n1:layout_marginTop="10.0dip" n1:text="@string/btn_discard" n1:onClick="drawCard" />
        </LinearLayout>
    </ScrollView>
""" + FOOTER_XML + "\n"

LAYOUT_GALLERY = """\
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout n1:orientation="vertical" n1:layout_width="fill_parent" n1:layout_height="fill_parent"
  xmlns:n1="http://schemas.android.com/apk/res/android">
    <android.support.v4.view.ViewPager n1:id="@id/viewpager" n1:layout_width="fill_parent" n1:layout_height="0.0dip" n1:layout_weight="1.0" />
""" + FOOTER_XML + "\n"

LAYOUT_REMOVE = """\
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout n1:orientation="vertical" n1:layout_width="fill_parent" n1:layout_height="fill_parent"
  xmlns:n1="http://schemas.android.com/apk/res/android">
    <ScrollView n1:id="@id/removeScroll" n1:scrollbars="none" n1:layout_width="fill_parent" n1:layout_height="0.0dip" n1:layout_weight="1.0" n1:paddingLeft="@dimen/activity_horizontal_margin" n1:paddingTop="@dimen/activity_vertical_margin" n1:paddingRight="@dimen/activity_horizontal_margin" n1:paddingBottom="@dimen/activity_vertical_margin">
        <LinearLayout n1:orientation="vertical" n1:layout_width="fill_parent" n1:layout_height="fill_parent" n1:baselineAligned="false">
            <TextView n1:textAppearance="?android:textAppearanceLarge" n1:textSize="20.0dip" n1:gravity="center_horizontal" n1:layout_gravity="center" n1:id="@id/currentLabel" n1:layout_width="wrap_content" n1:layout_height="wrap_content" n1:text="@string/label_current" />
            <RadioGroup n1:layout_gravity="center_horizontal" n1:id="@id/expeditionGroup" n1:layout_width="wrap_content" n1:layout_height="wrap_content" n1:layout_marginTop="40.0dip" n1:baselineAligned="false" />
            <Button n1:textSize="20.0dip" n1:textColor="#ffffffff" n1:layout_gravity="center_horizontal" n1:id="@id/removeButton" n1:background="@drawable/round_button" n1:layout_width="120.0dip" n1:layout_height="wrap_content" n1:layout_marginTop="40.0dip" n1:layout_marginBottom="40.0dip" n1:text="@string/btn_remove" n1:onClick="removeExpeditions" />
        </LinearLayout>
    </ScrollView>
""" + FOOTER_XML + "\n"

for f in glob.glob(f"{WORK}/res/layout*/activity_setup.xml"):
    write_file(f, LAYOUT_SETUP)
for f in glob.glob(f"{WORK}/res/layout*/activity_eldritch_companion.xml"):
    write_file(f, LAYOUT_MAIN)
for f in glob.glob(f"{WORK}/res/layout*/activity_gallery.xml"):
    write_file(f, LAYOUT_GALLERY)
for f in glob.glob(f"{WORK}/res/layout*/activity_remove_expedition.xml"):
    write_file(f, LAYOUT_REMOVE)

# ---- E. Smali : insert LangHelper calls into each Activity onCreate ----

APPLY_CALL   = "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->apply(Landroid/content/Context;)V"
STYLE_CALL   = "    invoke-static {p0}, Lreynier/eldritchcompanion/LangHelper;->styleFooter(Landroid/app/Activity;)V"
APPLY_CALL_V0 = "    invoke-static {v0}, Lreynier/eldritchcompanion/LangHelper;->apply(Landroid/content/Context;)V"
STYLE_CALL_V0 = "    invoke-static {v0}, Lreynier/eldritchcompanion/LangHelper;->styleFooter(Landroid/app/Activity;)V"

# Setup.smali
edit(f"{WORK}/smali/reynier/eldritchcompanion/GUI/Setup.smali", [
    ("    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n\n    .line 47",
     f"    invoke-super {{p0, p1}}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n\n{APPLY_CALL}\n\n    .line 47", 1),
    ("    invoke-virtual {p0, v4}, Lreynier/eldritchcompanion/GUI/Setup;->setContentView(I)V\n\n    .line 49",
     f"    invoke-virtual {{p0, v4}}, Lreynier/eldritchcompanion/GUI/Setup;->setContentView(I)V\n\n{STYLE_CALL}\n\n    .line 49", 1),
    (".end method\n\n.method public togglePreludeCards(Landroid/view/View;)V",
     ".end method\n" + SETLANG_SMALI + "\n.method public togglePreludeCards(Landroid/view/View;)V", 1),
])

# EldritchCompanion.smali
edit(f"{WORK}/smali/reynier/eldritchcompanion/GUI/EldritchCompanion.smali", [
    ("    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n\n    .line 153",
     f"    invoke-super {{p0, p1}}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n\n{APPLY_CALL}\n\n    .line 153", 1),
    ("    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/EldritchCompanion;->setContentView(I)V\n\n    .line 155",
     f"    invoke-virtual {{p0, v0}}, Lreynier/eldritchcompanion/GUI/EldritchCompanion;->setContentView(I)V\n\n{STYLE_CALL}\n\n    .line 155", 1),
    ("    const-class v2, Lreynier/eldritchcompanion/GUI/RemoveExpedition;\n\n"
     "    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V\n\n"
     "    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/EldritchCompanion;->startActivity(Landroid/content/Intent;)V\n\n"
     "    goto :goto_0\n.end method\n",
     "    const-class v2, Lreynier/eldritchcompanion/GUI/RemoveExpedition;\n\n"
     "    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V\n\n"
     "    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/EldritchCompanion;->startActivity(Landroid/content/Intent;)V\n\n"
     "    goto :goto_0\n.end method\n" + SETLANG_SMALI, 1),
])

# DeckGallery.smali
edit(f"{WORK}/smali/reynier/eldritchcompanion/GUI/DeckGallery.smali", [
    ("    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V\n\n    .line 30",
     f"    invoke-super {{p0, p1}}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V\n\n{APPLY_CALL}\n\n    .line 30", 1),
    ("    invoke-super {p0, v0}, Landroid/support/v4/app/FragmentActivity;->setContentView(I)V\n\n    .line 31",
     f"    invoke-super {{p0, v0}}, Landroid/support/v4/app/FragmentActivity;->setContentView(I)V\n\n{STYLE_CALL}\n\n    .line 31", 1),
    ("    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/DeckGallery;->setTitle(Ljava/lang/CharSequence;)V\n\n"
     "    .line 64\n    return-void\n.end method\n",
     "    invoke-virtual {p0, v0}, Lreynier/eldritchcompanion/GUI/DeckGallery;->setTitle(Ljava/lang/CharSequence;)V\n\n"
     "    .line 64\n    return-void\n.end method\n" + SETLANG_SMALI, 1),
])

# RemoveExpedition.smali (.locals 24 means p0=v24, must use move-object/from16 first)
edit(f"{WORK}/smali/reynier/eldritchcompanion/GUI/RemoveExpedition.smali", [
    ("    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n\n    .line 29",
     "    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V\n\n"
     "    move-object/from16 v0, p0\n"
     f"{APPLY_CALL_V0}\n\n    .line 29", 1),
    ("    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/RemoveExpedition;->setContentView(I)V\n\n    .line 31",
     "    invoke-virtual {v0, v1}, Lreynier/eldritchcompanion/GUI/RemoveExpedition;->setContentView(I)V\n\n"
     f"{STYLE_CALL_V0}\n\n    .line 31", 1),
    ("    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/RemoveExpedition;->finish()V\n\n"
     "    .line 78\n    return-void\n.end method\n",
     "    invoke-virtual {p0}, Lreynier/eldritchcompanion/GUI/RemoveExpedition;->finish()V\n\n"
     "    .line 78\n    return-void\n.end method\n" + SETLANG_SMALI, 1),
])

print("Locale footer changes applied.")
