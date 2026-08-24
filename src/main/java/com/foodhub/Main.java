package com.foodhub;

import org.apache.catalina.Context;
import org.apache.catalina.WebResourceRoot;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.JarResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import java.io.*;
import java.net.URISyntaxException;
import java.nio.file.*;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;

public class Main {

    public static void main(String[] args) throws Exception {
        // Render sets the PORT environment variable
        String portEnv = System.getenv("PORT");
        int port = (portEnv != null) ? Integer.parseInt(portEnv) : 8080;

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(port);
        tomcat.getConnector(); // Trigger connector initialization

        // Create a temporary directory for Tomcat's base and work
        Path baseDir = Files.createTempDirectory("tomcat-foodhub-");
        tomcat.setBaseDir(baseDir.toAbsolutePath().toString());

        // Determine how to set up the webapp
        String jarPath = getJarPath();
        String webappDir;

        if (jarPath != null) {
            // Running from fat JAR — extract webapp resources from META-INF/resources
            webappDir = extractWebapp(jarPath, baseDir);
        } else {
            // Running from IDE/dev mode
            webappDir = new File("src/main/webapp").getAbsolutePath();
        }

        // Add webapp with context path "/"
        Context ctx = tomcat.addWebapp("", webappDir);
        ctx.setParentClassLoader(Main.class.getClassLoader());

        if (jarPath != null) {
            // Add the fat JAR to Tomcat's resource lookup so classes and
            // WEB-INF resources inside the JAR are found
            WebResourceRoot resources = new StandardRoot(ctx);

            // Map classes from the JAR root (compiled .class files)
            resources.addJarResources(new JarResourceSet(
                    resources, "/WEB-INF/classes", jarPath, "/"));

            ctx.setResources(resources);
        }

        System.out.println("Starting FoodHub on port " + port + "...");
        tomcat.start();
        System.out.println("FoodHub is running at http://localhost:" + port + "/");
        tomcat.getServer().await();
    }

    /**
     * Extracts JSP files, CSS, JS, and WEB-INF from META-INF/resources
     * inside the fat JAR to a temporary directory on disk.
     * Embedded Tomcat needs real files on disk to compile JSPs.
     */
    private static String extractWebapp(String jarPath, Path baseDir) throws IOException {
        Path webappDir = baseDir.resolve("webapp");
        Files.createDirectories(webappDir);

        try (JarFile jar = new JarFile(jarPath)) {
            var entries = jar.entries();
            while (entries.hasMoreElements()) {
                JarEntry entry = entries.nextElement();
                String name = entry.getName();

                // Extract files from META-INF/resources/ to the webapp dir
                if (name.startsWith("META-INF/resources/")) {
                    String relativePath = name.substring("META-INF/resources/".length());
                    if (relativePath.isEmpty()) continue;

                    Path targetPath = webappDir.resolve(relativePath);
                    if (entry.isDirectory()) {
                        Files.createDirectories(targetPath);
                    } else {
                        Files.createDirectories(targetPath.getParent());
                        try (InputStream in = jar.getInputStream(entry)) {
                            Files.copy(in, targetPath, StandardCopyOption.REPLACE_EXISTING);
                        }
                    }
                }
            }
        }

        System.out.println("Extracted webapp resources to: " + webappDir);
        return webappDir.toAbsolutePath().toString();
    }

    private static String getJarPath() {
        try {
            File jarFile = new File(Main.class.getProtectionDomain()
                    .getCodeSource().getLocation().toURI());
            if (jarFile.isFile() && jarFile.getName().endsWith(".jar")) {
                return jarFile.getAbsolutePath();
            }
        } catch (URISyntaxException e) {
            // Ignore — not running from a JAR
        }
        return null;
    }
}
