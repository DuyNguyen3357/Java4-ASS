package servlets;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.util.List;

import org.apache.commons.beanutils.BeanUtils;

import dao.UserDAO;
import daoimpl.UserDAOImpl;
import entitys.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/user/index", "/user/edit/*", "/user/create", "/user/update", "/user/delete", "/user/reset" })
public class userServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public userServlet() {
		super();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		request.getRequestDispatcher("/pages/nguoisudung.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		User form = new User();
		try {
			BeanUtils.populate(form, req.getParameterMap());
		} catch (IllegalAccessException | InvocationTargetException e) {
			e.printStackTrace();
		}

		UserDAO dao = new UserDAOImpl();
		String path = req.getServletPath();

		if (path.contains("edit")) {
			String id = req.getPathInfo().substring(1);
			form = dao.findById(id);
			req.setAttribute("editMode", true);

		} else if (path.contains("create")) {
			dao.create(form);
			form = new User();

		} else if (path.contains("update")) {
			dao.update(form);

		} else if (path.contains("delete")) {
			dao.deleteById(form.getId());
			form = new User();

		} else {
			form = new User();
		}

		req.setAttribute("item", form);
		List<User> list = dao.findAll();
		req.setAttribute("us", list);
		req.getRequestDispatcher("/pages/nguoisudung.jsp").forward(req, resp);
	}
}