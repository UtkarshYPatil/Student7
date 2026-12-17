package com.secure;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/*
 * Request flow: browser -> AuthFilter.doFilter() -> (if logged in) servlet -> JSP -> browser
 * Lifecycle: init() once at startup, doFilter() on every matching request, destroy() once at shutdown.
 */
@WebFilter({"/dashboard", "/profile"})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig config) {
        System.out.println("[AuthFilter] init()");
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        // getSession(false) returns null if there is no session or it has expired
        HttpSession session = request.getSession(false);
        boolean loggedIn = session != null
                && session.getAttribute("username") != null
                && session.getAttribute("fullName") != null;

        if (loggedIn) {
            chain.doFilter(request, response);
        } else {
            System.out.println("[AuthFilter] blocked " + request.getRequestURI());
            response.sendRedirect(request.getContextPath() + "/login.jsp?expired=" + (request.getRequestedSessionId() != null));
        }
    }

    @Override
    public void destroy() {
        System.out.println("[AuthFilter] destroy()");
    }
}
