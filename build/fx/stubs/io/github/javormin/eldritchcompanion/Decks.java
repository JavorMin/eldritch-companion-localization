package io.github.javormin.eldritchcompanion;

import java.util.List;

/**
 * Compile-only declaration of the deck store the fx layer reads. Never dexed. {@code getDeck} is
 * declared raw so the stubs need no Card: the fx layer only ever asks a deck for its size.
 */
public class Decks {

    public static Decks CARDS;

    /** Reshuffles a deck that has run out, so only DISCARD - which never refills - is safe here. */
    public List getDeck(String deckName) {
        throw new UnsupportedOperationException("stub");
    }

    public String getExpeditionLocation() {
        throw new UnsupportedOperationException("stub");
    }

    /** The locations whose cards are out of the deck, by the name the cards print. */
    public java.util.Set getRemovedExpeditionLocations() {
        throw new UnsupportedOperationException("stub");
    }

    public String getMysticRuinsLocation() {
        throw new UnsupportedOperationException("stub");
    }

    public String getDreamQuestLocation() {
        throw new UnsupportedOperationException("stub");
    }
}
