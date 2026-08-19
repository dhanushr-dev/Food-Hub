package com.foodhub.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

public final class SessionUtil {

    private SessionUtil() {
    }

    public static HttpSession rotateSession(HttpServletRequest request) {
        HttpSession oldSession = request.getSession(false);
        java.util.Map<String, Object> attributes = new java.util.HashMap<>();
        if (oldSession != null) {
            java.util.Enumeration<String> attributeNames = oldSession.getAttributeNames();
            while (attributeNames.hasMoreElements()) {
                String name = attributeNames.nextElement();
                attributes.put(name, oldSession.getAttribute(name));
            }
            oldSession.invalidate();
        }
        HttpSession newSession = request.getSession(true);
        for (java.util.Map.Entry<String, Object> entry : attributes.entrySet()) {
            newSession.setAttribute(entry.getKey(), entry.getValue());
        }
        return newSession;
    }
}
