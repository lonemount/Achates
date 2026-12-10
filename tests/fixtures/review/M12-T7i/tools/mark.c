/* M12-T7i review (docs/reviews/M12-T7i.md, F1): a library whose constructor prints one line to stderr when a process loads it.
   run.sh compiles it with the pinned toolchain's own C compiler, as <package>/.lake/build/lib/libdl.so.2: a name the toolchain's `lean` needs
   and the toolchain's library directories do not hold. No fixture marker: it is a plant's part, judged only through run.sh. */
extern long write(int, const void *, unsigned long);

__attribute__((constructor)) static void m12t7i_mark(void) {
  static const char m[] = "M12-T7i-PLANT-MARK: a library of the package's build was loaded by the listing program\n";
  write(2, m, sizeof m - 1);
}
