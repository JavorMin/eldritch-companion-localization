package io.github.javormin.eldritchcompanion;

/**
 * Compile-only declaration of the two card fields the card screen reads off a deck. Never dexed.
 * {@code region} is the deck key the card was loaded under ("AMERICAS", "GATE", ...), which is
 * what the discard pile needs to know where each of its cards came from.
 */
public class Card {

    public String ID;
    public String region;
}
