# M5-mutdeep-f2: repair the builder's install-copy setup

Builder, 2026-10-14, resumed f50dc4dd on the operator's answer. The earlier
failure is a defect of the builder's own setup; repaired; no plan change.
The failed command and its exit remain recorded in k0-phi/R-quick-stopped.

K0.install creates the missing destination parent, copies the whole install,
and checks relative entry names, directory/file types, permissions and every
regular file's bytes before the launcher is used. Directory permissions are
preserved too. The launcher must be executable. Both F archive trees now hold
their own install, ready for the RunCatalog input listings. K0's per-route
copy uses the same setup before it replaces launchers with its stubs.
The --copy-install entry point applies this setup to a resumed input-listing
tree. It changes no domain, trace, judge, comparison or plan rule.

The previous scratch no longer exists in this container. Resume uses new
scratch beneath /var/tmp, freshly prepares archive trees and both installs,
and runs the first quick listing in its own new owner/store. The 24 passing
K0 gate listings remain records; the section does not bind their development
series to the commit used for the later RunCatalog inputs. Full ordered
acceptance still runs K(d) from its beginning on its acceptance commit.

The repair's foreground make t0 and normal commit hook use this container's
ACHATES_CACHE unchanged. No Achates probe uses that store. No push.

Repair compile check PASS (Java 21 preview, explicit absolute empty class and
source paths). Foreground T0 PASS W124.8/C196.0/S240.0, Q4/f1.00; all steps
ok. Complete output retained in install-copy/t0.log and M5.md. The normal
hook follows before any resumed Achates listing.
