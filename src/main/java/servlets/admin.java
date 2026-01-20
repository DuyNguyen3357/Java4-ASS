package servlets;

import java.io.IOException;
import java.util.List;

import dao.FavoriteDAO;
import dao.UserDAO;
import dao.VideoDAO;
import daoimpl.FavoriteDAOImpl;
import daoimpl.UserDAOImpl;
import daoimpl.VideoDAOImpl;
import entitys.Favorite;
import entitys.User;
import entitys.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/admin/home", "/admin/video", "/admin/user", "/admin/favorite",

})
public class admin extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public admin() {
		super();
	}

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String uri = req.getRequestURI();
		String page = null;

		VideoDAO videoDAO = new VideoDAOImpl();
		FavoriteDAO favoriteDAO = new FavoriteDAOImpl();
		UserDAO user = new UserDAOImpl();
		List<User> users = user.findAll();
		List<Video> videos = videoDAO.findAll();
		List<Favorite> favorites = favoriteDAO.findAll();

		req.setAttribute("list", videos);
		req.setAttribute("favorites", favorites);
		req.setAttribute("us", users);
		if (uri.contains("home")) {
			page = "/pages/page2.jsp";
		} else if (uri.contains("video")) {
			page = "/pages/videos.jsp";
		} else if (uri.contains("user")) {
			page = "/pages/nguoisudung.jsp";
		} else if (uri.contains("favorite")) {
			page = "/pages/thongke.jsp";
		}
		if (page != null) {
			req.getRequestDispatcher(page).forward(req, resp);
		}
	}

	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
}