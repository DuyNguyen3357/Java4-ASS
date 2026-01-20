package dao;

import java.util.List;

import entitys.User;

public interface UserDAO {
	/** Truy vấn tất cả */
	List<User> findAll();

	/** Truy vấn theo mã */
	User findById(String id);

	boolean create(User item);

	/** Cập nhật */
	void update(User item);

	/** Xóa theo mã */
	void deleteById(String id);

	List<User> findUser(String id, String pw);
}
