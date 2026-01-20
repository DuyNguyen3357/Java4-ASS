package servlets;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.util.List;

import org.apache.commons.beanutils.BeanUtils;

import dao.VideoDAO;
import daoimpl.VideoDAOImpl;
import entitys.Video;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/video/index", "/video/edit/*", "/video/create", "/video/update", "/video/delete", "/video/reset" })
public class videoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public videoServlet() {
		super();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.getRequestDispatcher("/pages/videos.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Video form = new Video();
		try {
			// Populate dữ liệu từ form vào entity Video
			BeanUtils.populate(form, req.getParameterMap());
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}

		VideoDAO dao = new VideoDAOImpl();
		String path = req.getServletPath();

		if (path.contains("edit")) {
			String id = req.getPathInfo().substring(1); // lấy YouTube ID từ URL
			form = dao.findById(id);
			req.setAttribute("editMode", true);

		} else if (path.contains("create")) {
			dao.create(form);
			form = new Video(); // reset form sau khi tạo

		} else if (path.contains("update")) {
			dao.update(form);

		} else if (path.contains("delete")) {
			dao.deleteById(form.getId());
			form = new Video(); // reset form sau khi xóa

		} else {
			form = new Video(); // reset mặc định
		}

		// Gửi dữ liệu về JSP
		req.setAttribute("item", form);
		List<Video> list = dao.findAll();
		req.setAttribute("list", list);
		req.getRequestDispatcher("/pages/videos.jsp").forward(req, resp);
	}
}