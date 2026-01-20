package daoimpl;

import java.util.List;

import dao.FavoriteDAO;
import entitys.Favorite;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import xjda.XJPA;

public class FavoriteDAOImpl implements FavoriteDAO {
	EntityManager em = XJPA.getEntityManager();

	@Override
	protected void finalize() throws Throwable {
		em.close();
	}

	@Override
	public List<Favorite> findAll() {
		String jpql = "SELECT o FROM Favorite o";
		TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
		return query.getResultList();
	}

	@Override
	public List<Favorite> findByUserId(String userId) {
		String jpql = "SELECT f FROM Favorite f WHERE f.user.id = :userId";
		return em.createQuery(jpql, Favorite.class).setParameter("userId", userId).getResultList();
	}

	@Override
	public void create(Favorite entity) {
		try {
			em.getTransaction().begin();
			em.persist(entity);
			em.getTransaction().commit();
		} catch (Exception e) {
			em.getTransaction().rollback();
		}
	}

	@Override
	public void update(Favorite entity) {
		try {
			em.getTransaction().begin();
			em.merge(entity);
			em.getTransaction().commit();
		} catch (Exception e) {
			em.getTransaction().rollback();
		}
	}

	@Override
	public void deleteById(String id) {
		Favorite entity = em.find(Favorite.class, id);
		try {
			em.getTransaction().begin();
			em.remove(entity);
			em.getTransaction().commit();
		} catch (Exception e) {
			em.getTransaction().rollback();
		}
	}

	@Override
	public Favorite findById(String id) {
		return em.find(Favorite.class, id);
	}

}
