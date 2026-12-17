package com.filter;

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

// runs before every request to /dashboard
@WebFilter("/dashboard")
public class AuthFilter implements Filter {

    // init(): called once when the application starts
    @Override
    public void init(FilterConfig config) {
        System.out.println("[AuthFilter] init() called");
    }

    // doFilter(): called for every matching request, before the servlet
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("username") != null) {
            System.out.println("[AuthFilter] access allowed for " + session.getAttribute("username"));
            chain.doFilter(request, response); // continue to DashboardServlet
        } else {
            System.out.println("[AuthFilter] not logged in, redirecting to login");
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        }
    }

    // destroy(): called once when the application stops
    @Override
    public void destroy() {
        System.out.println("[AuthFilter] destroy() called");
    }
}
