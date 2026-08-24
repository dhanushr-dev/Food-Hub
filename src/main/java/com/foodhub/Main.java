package com.foodhub;

import org.apache.catalina.Context;
import org.apache.catalina.WebResourceRoot;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import java.io.File;
import java.net.URISyntaxException;
import java.nio.file.Files;
import java.nio.file.Path;

public class Main {

    public static void main(String[] args) throws Exception {
        // Render sets the PORT environment variable
        String portEnv = System.getenv("PORT");
        int port = (portEnv != null) ? Integer.parseInt(portEnv) : 8080;

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(port);
        tomcat.getConnector(); // Trigger connector initialization

        // Create a temporary directory for Tomcat's work
        Path tempDir = Files.createTempDirectory("tomcat-foodhub-");
        tomcat.setBaseDir(tempDir.toAbsolutePath().toString());

        // Determine the webapp directory
        // When running from a fat JAR, webapp resources are in META-INF/resources inside the JAR.
        // We need to extract or point to a webapp directory.
        String webappDir = getWebappDir();

        Context ctx = tomcat.addWebapp("", webappDir);
        ctx.setParentClassLoader(Main.class.getClassLoader());

        // If running from a JAR, add the JAR itself as a resource so JSPs in
        // META-INF/resources are found
        String jarPath = getJarPath();
        if (jarPath != null) {
            WebResourceRoot resources = new StandardRoot(ctx);
            // The JAR contains META-INF/resources/* which maps to the webapp root
            resources.addJarResources(new org.apache.catalina.webresources.JarResourceSet(
                    resources, "/", jarPath, "/META-INF/resources"));
            ctx.setResources(resources);
        }

        System.out.println("Starting FoodHub on port " + port + "...");
        tomcat.start();
        System.out.println("FoodHub is running at http://localhost:" + port + "/");
        tomcat.getServer().await();
    }

    private static String getWebappDir() {
        // First, try to find the webapp directory in the source tree (for dev mode)
        File devWebapp = new File("src/main/webapp");
        if (devWebapp.exists()) {
            return devWebapp.getAbsolutePath();
        }

        // For production (fat JAR), create a minimal temp directory.
        // Actual resources are served from META-INF/resources inside the JAR.
        try {
            Path tempWebapp = Files.createTempDirectory("webapp-foodhub-");
            return tempWebapp.toAbsolutePath().toString();
        } catch (Exception e) {
            throw new RuntimeException("Cannot create webapp directory", e);
        }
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
