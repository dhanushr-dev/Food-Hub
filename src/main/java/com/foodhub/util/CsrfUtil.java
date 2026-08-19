package com.foodhub.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.util.UUID;

public final class CsrfUtil {

    public static final String TOKEN_ATTR = "csrfToken";
    public static final String TOKEN_PARAM = "csrfToken";

    private CsrfUtil() {
    }

    public static void generateToken(HttpSession session) {
        session.setAttribute(TOKEN_ATTR, UUID.randomUUID().toString());
    }

    public static void ensureToken(HttpSession session) {
        if (session.getAttribute(TOKEN_ATTR) == null) {
            generateToken(session);
        }
    }

    public static boolean validateToken(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) {
            return false;
        }
        String sessionToken = (String) session.getAttribute(TOKEN_ATTR);
        String requestToken = request.getParameter(TOKEN_PARAM);
        return sessionToken != null && sessionToken.equals(requestToken);
    }
}
