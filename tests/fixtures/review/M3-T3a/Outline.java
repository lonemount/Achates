// achates-fixture
// source: promoted:review-M3-T3a
// feature: Outline
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:access-paths, rule:fresh-allocations
// method: scalarDeep([[II)V
// method: moveDeepThenWrite([[II)V
// method: rowThenMoveDeep([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: indexDeep([[II)V
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
package review;

// Reviewer fixture (M3-T3a, docs/ownership.md section 5: "`outlined n` is the body of outline `n`, in place"). Each method
// nests 34 `if`s, so the structurer cuts the deepest statements into an outline (docs/ir-spec.md 3.5, 13.6: at most 32
// levels). The analysis must follow the `outlined` statement into its body: a move there ends a row's path made before
// the nest (`rowThenMoveDeep`), an assignment to an index there ends a path that reads it (`indexDeep`), a move there
// rewrites the fresh local used after the nest (`moveDeepThenWrite`), and a scalar write there is a write of the summary
// (`scalarDeep`: writes [m]).
public class Outline {
    // ACCEPT, writes m
    static void scalarDeep(int[][] m, int c) {
        if (c > 0) {
          if (c > 1) {
            if (c > 2) {
              if (c > 3) {
                if (c > 4) {
                  if (c > 5) {
                    if (c > 6) {
                      if (c > 7) {
                        if (c > 8) {
                          if (c > 9) {
                            if (c > 10) {
                              if (c > 11) {
                                if (c > 12) {
                                  if (c > 13) {
                                    if (c > 14) {
                                      if (c > 15) {
                                        if (c > 16) {
                                          if (c > 17) {
                                            if (c > 18) {
                                              if (c > 19) {
                                                if (c > 20) {
                                                  if (c > 21) {
                                                    if (c > 22) {
                                                      if (c > 23) {
                                                        if (c > 24) {
                                                          if (c > 25) {
                                                            if (c > 26) {
                                                              if (c > 27) {
                                                                if (c > 28) {
                                                                  if (c > 29) {
                                                                    if (c > 30) {
                                                                      if (c > 31) {
                                                                        if (c > 32) {
                                                                          if (c > 33) {
                                                                            m[0][0] = c;
                                                                          }
                                                                        }
                                                                      }
                                                                    }
                                                                  }
                                                                }
                                                              }
                                                            }
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
    }

    // ACCEPT, writes m: the move and the write through the rewritten t are both in the outline's body
    static void moveDeepThenWrite(int[][] m, int c) {
        int[] t = new int[2];
        if (c > 0) {
          if (c > 1) {
            if (c > 2) {
              if (c > 3) {
                if (c > 4) {
                  if (c > 5) {
                    if (c > 6) {
                      if (c > 7) {
                        if (c > 8) {
                          if (c > 9) {
                            if (c > 10) {
                              if (c > 11) {
                                if (c > 12) {
                                  if (c > 13) {
                                    if (c > 14) {
                                      if (c > 15) {
                                        if (c > 16) {
                                          if (c > 17) {
                                            if (c > 18) {
                                              if (c > 19) {
                                                if (c > 20) {
                                                  if (c > 21) {
                                                    if (c > 22) {
                                                      if (c > 23) {
                                                        if (c > 24) {
                                                          if (c > 25) {
                                                            if (c > 26) {
                                                              if (c > 27) {
                                                                if (c > 28) {
                                                                  if (c > 29) {
                                                                    if (c > 30) {
                                                                      if (c > 31) {
                                                                        if (c > 32) {
                                                                          if (c > 33) {
                                                                            m[0] = t; t[0] = c;
                                                                          }
                                                                        }
                                                                      }
                                                                    }
                                                                  }
                                                                }
                                                              }
                                                            }
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
    }

    // REJECT AMBIGUOUS_PATH: the move in the outline covers (P(0), 0), the path of r, stale at the join and at the use
    static void rowThenMoveDeep(int[][] m, int c) {
        int[] r = m[0];
        if (c > 0) {
          if (c > 1) {
            if (c > 2) {
              if (c > 3) {
                if (c > 4) {
                  if (c > 5) {
                    if (c > 6) {
                      if (c > 7) {
                        if (c > 8) {
                          if (c > 9) {
                            if (c > 10) {
                              if (c > 11) {
                                if (c > 12) {
                                  if (c > 13) {
                                    if (c > 14) {
                                      if (c > 15) {
                                        if (c > 16) {
                                          if (c > 17) {
                                            if (c > 18) {
                                              if (c > 19) {
                                                if (c > 20) {
                                                  if (c > 21) {
                                                    if (c > 22) {
                                                      if (c > 23) {
                                                        if (c > 24) {
                                                          if (c > 25) {
                                                            if (c > 26) {
                                                              if (c > 27) {
                                                                if (c > 28) {
                                                                  if (c > 29) {
                                                                    if (c > 30) {
                                                                      if (c > 31) {
                                                                        if (c > 32) {
                                                                          if (c > 33) {
                                                                            m[0] = new int[2];
                                                                          }
                                                                        }
                                                                      }
                                                                    }
                                                                  }
                                                                }
                                                              }
                                                            }
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
        r[0] = c;
    }

    // REJECT AMBIGUOUS_PATH: i is assigned in the outline, which ends t's path
    static void indexDeep(int[][] m, int c) {
        int i = 0;
        int[] t = m[i];
        if (c > 0) {
          if (c > 1) {
            if (c > 2) {
              if (c > 3) {
                if (c > 4) {
                  if (c > 5) {
                    if (c > 6) {
                      if (c > 7) {
                        if (c > 8) {
                          if (c > 9) {
                            if (c > 10) {
                              if (c > 11) {
                                if (c > 12) {
                                  if (c > 13) {
                                    if (c > 14) {
                                      if (c > 15) {
                                        if (c > 16) {
                                          if (c > 17) {
                                            if (c > 18) {
                                              if (c > 19) {
                                                if (c > 20) {
                                                  if (c > 21) {
                                                    if (c > 22) {
                                                      if (c > 23) {
                                                        if (c > 24) {
                                                          if (c > 25) {
                                                            if (c > 26) {
                                                              if (c > 27) {
                                                                if (c > 28) {
                                                                  if (c > 29) {
                                                                    if (c > 30) {
                                                                      if (c > 31) {
                                                                        if (c > 32) {
                                                                          if (c > 33) {
                                                                            i = 1;
                                                                          }
                                                                        }
                                                                      }
                                                                    }
                                                                  }
                                                                }
                                                              }
                                                            }
                                                          }
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
        t[0] = c;
    }
}
