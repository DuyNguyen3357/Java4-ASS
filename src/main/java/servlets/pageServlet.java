package servlets;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;
import java.util.UUID;

import dao.FavoriteDAO;
import dao.VideoDAO;
import daoimpl.FavoriteDAOImpl;
import daoimpl.VideoDAOImpl;
import entitys.Favorite;
import entitys.User;
import entitys.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class pageServlet
 */
@WebServlet({ "/page/home", "/page/favorites", "/page/login", "/page/fgpassword", "/page/registration", "/page/logoff",
		"/page/Change", "/page/Edit", "/page/like" })
public class pageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public pageServlet() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String uri = req.getRequestURI();
		String page = null;
		VideoDAO dao = new VideoDAOImpl();
		List<Video> Vi = dao.findAll();
		FavoriteDAO dao1 = new FavoriteDAOImpl();
		if (uri.contains("home")) {
			page = "/pages/page.jsp";
		} else if (uri.contains("favorites")) {
			HttpSession session = req.getSession();
			User userId = (User) session.getAttribute("user");
			String id = userId.getId();
			List<Favorite> fa = dao1.findByUserId(id);
			req.setAttribute("fa", fa);
			page = "/pages/yeuthich.jsp";
		} else if (uri.contains("login")) {
			page = "/pages/login.jsp";
		} else if (uri.contains("fgpassword")) {
			page = "/pages/doimk.jsp";
		} else if (uri.contains("registration")) {
			page = "/pages/dangki.jsp";
		} else if (uri.contains("logoff")) {
			HttpSession session = req.getSession();
			session.removeAttribute("user");
			resp.sendRedirect(req.getContextPath() + "/page/home");
			return;
		} else if (uri.contains("Change")) {
			page = "/pages/doimk.jsp";
		} else if (uri.contains("Edit")) {
			page = "/pages/edit.jsp";
		} else if (uri.contains("like")) {
			String id = req.getParameter("id");
			Video vde = dao.findById(id);

			HttpSession session = req.getSession();
			User userId = (User) session.getAttribute("user");

			Favorite fav = new Favorite();
			fav.setId(UUID.randomUUID().toString());
			fav.setUser(userId);
			fav.setVideo(vde);
			fav.setLikeDate(new Timestamp(System.currentTimeMillis()));

			dao1.create(fav);
			resp.sendRedirect(req.getContextPath() + "/page/favorites");
		}
//		} else if (uri.contains("chitiet")) {
//			String id = req.getParameter("Id");
//			Video vi = dao.findById(id);
//			req.setAttribute("vi", vi);
//			page = "/pages/chitiet.jsp";
//		}
		req.setAttribute("list", Vi);
		if (page != null) {
			req.getRequestDispatcher(page).forward(req, resp);
		}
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
