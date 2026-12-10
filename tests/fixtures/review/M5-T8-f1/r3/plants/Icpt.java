package p;

import org.junit.platform.launcher.LauncherInterceptor;

/** A LauncherInterceptor (junit.platform.launcher.interceptors.enabled=true): it sits between Gradle's worker and the launcher. */
public class Icpt implements LauncherInterceptor {
    @Override public <T> T intercept(Invocation<T> invocation) { return invocation.proceed(); }
    @Override public void close() {}
}
