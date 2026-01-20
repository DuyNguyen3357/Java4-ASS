package servlets;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import entitys.Video;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ChitietServlet
 */
@WebServlet("/page/chitiet")
public class ChitietServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private EntityManagerFactory emf = Persistence.createEntityManagerFactory("PolyOE");

	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String videoId = req.getParameter("Id");

		// check cookie
		boolean viewed = false;
		String viewedIds = "";
		Cookie[] cookies = req.getCookies();
		if (cookies != null) {
			for (Cookie c : cookies) {
				if ("viewed".equals(c.getName())) {
					viewedIds = c.getValue();
					if (viewedIds.contains(videoId))
						viewed = true;
					break;
				}
			}
		}
		String[] ids = viewedIds.split("\\|"); // tách theo dấu '|'

		// update lượt xem nếu chưa xem
		EntityManager em = emf.createEntityManager();
		em.getTransaction().begin();
		Video video = em.find(Video.class, videoId);
		List<Video> watchedVideos = new ArrayList<>();
		for (String id : ids) {
			Video v = em.find(Video.class, id);
			if (v != null)
				watchedVideos.add(v);
		}
		if (video == null) {
			em.close();
			resp.sendRedirect("home");
			return;
		}

		if (!viewed) {
			video.setViews(video.getViews() + 1);
			Cookie c = new Cookie("viewed", (cookies != null ? cookies[0].getValue() + "|" : "") + videoId);
			c.setMaxAge(24 * 60 * 60);
			resp.addCookie(c);
		}
		em.getTransaction().commit();
		em.close();
		req.setAttribute("vis", watchedVideos);
		req.setAttribute("vi", video);
		req.getRequestDispatcher("/pages/chitiet.jsp").forward(req, resp);
	}
}
