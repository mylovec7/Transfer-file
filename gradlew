#!/bin/sh
# Minimal Gradle wrapper launcher for FAST ULTRA BOOST.
# It requires gradle/wrapper/gradle-wrapper.jar (a binary file).
# If the jar is missing, create it with:  gradle wrapper --gradle-version 8.7
# (the GitHub Actions workflow does this automatically).

APP_HOME=$(cd "$(dirname "$0")" && pwd -P)
WRAPPER_JAR="$APP_HOME/gradle/wrapper/gradle-wrapper.jar"

if [ ! -f "$WRAPPER_JAR" ]; then
    echo "ERROR: gradle/wrapper/gradle-wrapper.jar is missing." >&2
    echo "Generate it with: gradle wrapper --gradle-version 8.7" >&2
    exit 1
fi

if [ -n "$JAVA_HOME" ] && [ -x "$JAVA_HOME/bin/java" ]; then
    JAVACMD="$JAVA_HOME/bin/java"
else
    JAVACMD=java
fi

exec "$JAVACMD" -Xmx64m -Xms64m -Dorg.gradle.appname=gradlew \
    -classpath "$WRAPPER_JAR" org.gradle.wrapper.GradleWrapperMain "$@"
