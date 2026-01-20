package daoimpl;

import java.util.List;

import dao.UserDAO;
import entitys.User;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import xjda.XJPA;

public class UserDAOImpl implements UserDAO {
	EntityManager em = XJPA.getEntityManager();

	@Override
	protected void finalize() throws Throwable {
		em.close();
	}

	@Override
	public List<User> findAll() {
		String jpql = "SELECT o FROM User o";
		TypedQuery<User> query = em.createQuery(jpql, User.class);
		return query.getResultList();
	}

	@Override
	public User findById(String id) {
		return em.find(User.class, id);
	}

	@Override
	public boolean create(User entity) {
		try {
			em.getTransaction().begin();
			em.persist(entity);
			em.getTransaction().commit();
		} catch (Exception e) {
			em.getTransaction().rollback();
		}
		return true;
	}

	@Override
	public void update(User entity) {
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
		User entity = em.find(User.class, id);
		try {
			em.getTransaction().begin();
			em.remove(entity);
			em.getTransaction().commit();
		} catch (Exception e) {
			em.getTransaction().rollback();
		}
	}

	@Override
	public List<User> findUser(String id, String pw) {
		String jpql = "SELECT o FROM User o WHERE o.id = :idd and o.password = :password";
		TypedQuery<User> query = em.createQuery(jpql, User.class);
		query.setParameter("idd", id);
		query.setParameter("password", pw);
		return query.getResultList();
	}
}
