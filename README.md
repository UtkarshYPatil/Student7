# Student 7 - FSD-II Practical Exam

## Program 1 (E10): Servlet Filter for Login Authentication

Folder: `Student7_P1`

Create a servlet filter that protects a URL such as /dashboard. In doFilter(), check whether the user's HttpSession contains a logged-in username. If the user is authenticated, continue the request with FilterChain.doFilter(); otherwise, redirect to the login page. Demonstrate access both before and after login, and explain init(), doFilter() and destroy().

Web app: open the folder in IntelliJ as a Maven project and deploy it to Tomcat 10/11 (e.g. SmartTomcat).

## Program 2 (H10): Secure a Multi-Page Web Application Using Servlet Filter and Session

Folder: `Student7_P2`

Develop a JSP/Servlet application with login, dashboard, profile and logout pages. Implement authentication with HttpSession and a servlet Filter that protects all restricted URL patterns. The filter must verify both the session and required user attributes, allow valid requests through FilterChain.doFilter(), and redirect unauthenticated users to login. Include a logout servlet that invalidates the session. Test direct URL access, expired/invalid sessions and normal authenticated navigation; explain filter lifecycle and request flow.

Web app: open the folder in IntelliJ as a Maven project and deploy it to Tomcat 10/11 (e.g. SmartTomcat).
