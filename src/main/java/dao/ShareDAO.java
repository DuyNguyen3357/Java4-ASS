package dao;

import java.util.List;

import entitys.Share;

public interface ShareDAO {
	/** Truy vấn tất cả */
	List<Share> findAll();

	/** Truy vấn theo mã */
	Share findById(String id);

	/** Thêm mới */
	void create(Share item);

	/** Cập nhật */
	void update(Share item);

	/** Xóa theo mã */
	void deleteById(String id);
}
