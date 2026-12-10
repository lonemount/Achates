package rg;

/** An owned record with no hook: it has no constructor without parameters, so neither rule builds it (a fixture error). */
public record RA(int[] w) {}
