package dao;

import java.util.List;

import entitys.Video;

public interface VideoDAO {
	/** Truy vấn tất cả */
	List<Video> findAll();

	/** Truy vấn theo mã */
	Video findById(String id);

	/** Thêm mới */
	void create(Video item);

	/** Cập nhật */
	void update(Video item);

	/** Xóa theo mã */
	void deleteById(String id);
}
