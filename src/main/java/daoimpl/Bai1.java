package daoimpl;

import java.util.List;

import entitys.User;
import entitys.Video;
import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;
import jakarta.persistence.TypedQuery;
import xjda.XJPA;

public class Bai1 {
	EntityManager em = XJPA.getEntityManager();

	@Override
	protected void finalize() throws Throwable {
		em.close();
	}

	String jpql1 = "SELECT o FROM Video o WHERE o.title LIKE :keyword";
	String jpql2 = "select o.video, count(o) from Favorite o group by o.video order by count(o) desc";
	String jpql3 = "SELECT v FROM Video v WHERE v.id NOT IN (SELECT f.video.id FROM Favorite f)";
	String jpql4 = "SELECT o.video FROM Share o WHERE YEAR(o.shareDate) = 2024 ORDER BY o.shareDate DESC";
	String jpql5 = "SELECT o.video.title, COUNT(o),MIN(s.shareDate),MAX(o.shareDate FROM Share o GROUP BY o.video.title ORDER BY COUNT(o) DESC";

	public List<User> findUserByIdorEmail(String id) {
		String jpql = "SELECT o FROM User o WHERE o.id = :idd OR o.email = :idd";
		TypedQuery<User> query = em.createQuery(jpql, User.class);
		query.setParameter("idd", id);
		return query.getResultList();
	}

	public List<Video> findVideoByTitle(String key) {
		TypedQuery<Video> query = em.createQuery(jpql1, Video.class);
		query.setParameter("keyword", '%' + key + '%');
		return query.getResultList();
	}

	public List<Object[]> findVideoByShare() {
		String jpql6 = "SELECT s.video.title, COUNT(s.id), MAX(s.shareDate),MIN(s.shareDate) FROM Share s GROUP BY s.video.title ORDER BY COUNT(s.id) DESC";
		Query query = em.createQuery(jpql6);
		return query.getResultList();
	}

}
