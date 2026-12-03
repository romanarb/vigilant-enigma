@rem
@rem Gradle startup script for Windows
@rem

@if "%DEBUG%"=="" @echo off
set.gradle_home=%~dp0gradle
set.gradle_opts=-Xmx2048m -Dfile.encoding=UTF-8

java %gradle_opts% -classpath "%grad_home%\lib\gradle-launcher-8.2.jar" org.gradle.launcher.GradleMain %*
