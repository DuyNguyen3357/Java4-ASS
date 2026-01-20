package servlets;

import java.io.IOException;
import java.util.UUID;

import dao.UserDAO;
import daoimpl.UserDAOImpl;
import entitys.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class dangkiServlet
 */
@WebServlet("/dangkiServlet")
public class dangkiServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String email = request.getParameter("email");

		String id = UUID.randomUUID().toString();

		User user = new User();
		user.setId(id);
		user.setFullname(username);
		user.setPassword(password);
		user.setEmail(email);
		user.setAdmin(false);

		UserDAO dao = new UserDAOImpl();
		boolean xn = dao.create(user);

		if (xn) {
			response.sendRedirect("pages/login.jsp");
		} else {
			request.setAttribute("error", "Đăng ký thất bại!");
			request.getRequestDispatcher("pages/register.jsp").forward(request, response);
		}
	}
}
