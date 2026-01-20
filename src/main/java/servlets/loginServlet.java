package servlets;

import java.io.IOException;

import dao.UserDAO;
import daoimpl.UserDAOImpl;
import entitys.User;
import filters.AuthFilter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class loginServlet
 */
@WebServlet("/loginServlet")
public class loginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public loginServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		String id = request.getParameter("username");
		String password = request.getParameter("password");
		String error = "";
		UserDAO dao = new UserDAOImpl();
		User us = dao.findById(id);
		if (us != null) {
			if (us.getPassword().equals(password)) {
				HttpSession session = request.getSession();
				session.setAttribute("user", us);
				String securityUri = (String) session.getAttribute(AuthFilter.SECURITY_URI);
				if (securityUri != null) {
					response.sendRedirect(securityUri);
					return;
				} else {
					response.sendRedirect(request.getContextPath() + "/page/home");
				}

			} else {
				error = "Sai mật khẩu";
			}

		} else {
			error = "Không tìm thấy username";
		}
		request.setAttribute("error", error);

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
