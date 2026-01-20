package entitys;

import java.util.List;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "Video")
@NoArgsConstructor
@AllArgsConstructor
@Data
@Builder
public class Video {

	@Id
	@Column(name = "Id")
	private String id;

	@Column(name = "Title")
	private String title;

	@Column(name = "Poster")
	private String poster;

	@Column(name = "Views")
	private Integer views;

	@Column(name = "Description")
	private String description;

	@Column(name = "Active")
	private Boolean active;

	@OneToMany(mappedBy = "video", fetch = FetchType.EAGER)
	private List<Favorite> favorites;

	@OneToMany(mappedBy = "video")
	private List<Share> shares;

}
