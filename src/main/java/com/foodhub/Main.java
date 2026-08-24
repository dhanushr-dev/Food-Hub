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
            // Running from fat JAR — extract ALL webapp resources from META-INF/resources
            webappDir = extractWebapp(jarPath, baseDir);
            System.out.println("Running from JAR: " + jarPath);
        } else {
            // Running from IDE/dev mode
            webappDir = new File("src/main/webapp").getAbsolutePath();
            System.out.println("Running in dev mode from: " + webappDir);
        }

        // Verify critical files exist
        File cssFile = new File(webappDir, "css/style.css");
        File indexFile = new File(webappDir, "index.jsp");
        System.out.println("Webapp dir: " + webappDir);
        System.out.println("css/style.css exists: " + cssFile.exists() + " (" + (cssFile.exists() ? cssFile.length() + " bytes" : "MISSING") + ")");
        System.out.println("index.jsp exists: " + indexFile.exists());

        // Add webapp with context path "/"
        Context ctx = tomcat.addWebapp("", webappDir);
        ctx.setParentClassLoader(Main.class.getClassLoader());

        // Allow Tomcat to serve static resources from the webapp directory
        // and also scan classes from the JAR for @WebServlet annotations
        if (jarPath != null) {
            WebResourceRoot resources = new StandardRoot(ctx);

            // Map classes from the JAR root so @WebServlet, @WebFilter,
            // @WebListener annotations are discovered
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
     * Extracts ALL files from META-INF/resources inside the fat JAR to a
     * temporary directory on disk. This includes JSPs, CSS, JS, images,
     * and WEB-INF contents. Embedded Tomcat needs real files on disk to
     * compile JSPs and serve static resources.
     */
    private static String extractWebapp(String jarPath, Path baseDir) throws IOException {
        Path webappDir = baseDir.resolve("webapp");
        Files.createDirectories(webappDir);

        int fileCount = 0;
        try (JarFile jar = new JarFile(jarPath)) {
            var entries = jar.entries();
            while (entries.hasMoreElements()) {
                JarEntry entry = entries.nextElement();
                String name = entry.getName();

                // Extract files from META-INF/resources/ to the webapp dir
                if (name.startsWith("META-INF/resources/")) {
                    String relativePath = name.substring("META-INF/resources/".length());
                    if (relativePath.isEmpty()) continue;

                    Path targetPath = webappDir.resolve(relativePath.replace('/', File.separatorChar));
                    if (entry.isDirectory()) {
                        Files.createDirectories(targetPath);
                    } else {
                        Files.createDirectories(targetPath.getParent());
                        try (InputStream in = jar.getInputStream(entry)) {
                            Files.copy(in, targetPath, StandardCopyOption.REPLACE_EXISTING);
                        }
                        fileCount++;
                    }
                }
            }
        }

        System.out.println("Extracted " + fileCount + " webapp files to: " + webappDir);

        // List extracted top-level contents for debugging
        try (var stream = Files.list(webappDir)) {
            stream.forEach(p -> System.out.println("  -> " + webappDir.relativize(p)));
        }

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
