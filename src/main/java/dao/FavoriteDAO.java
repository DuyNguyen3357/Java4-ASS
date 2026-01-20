package dao;

import java.util.List;

import entitys.Favorite;

public interface FavoriteDAO {
	/** Truy vấn tất cả */
	List<Favorite> findAll();

	/** Truy vấn theo mã */
	Favorite findById(String id);

	/** Thêm mới */
	void create(Favorite item);

	/** Cập nhật */
	void update(Favorite item);

	/** Xóa theo mã */
	void deleteById(String id);

	List<Favorite> findByUserId(String userId);
}
