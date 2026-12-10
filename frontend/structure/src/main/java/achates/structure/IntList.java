package achates.structure;

import java.util.Arrays;

/** A growable list of {@code int}s: the structurer keeps its graph in arrays. */
final class IntList {
    private int[] items = new int[4];
    private int size;

    void add(int x) {
        if (size == items.length) {
            items = Arrays.copyOf(items, size * 2);
        }
        items[size++] = x;
    }

    int get(int i) {
        return items[i];
    }

    int size() {
        return size;
    }

    int[] toArray() {
        return Arrays.copyOf(items, size);
    }
}
