package kr.or.ddit.planit.file.dao;

import kr.or.ddit.planit.util.mybatis.MybatisDao;
import kr.or.ddit.planit.vo.FileVo;

public class FileDao extends MybatisDao{
	private static FileDao instance;

	private FileDao() {
	}

	public static FileDao getInstance() {
		if (instance == null) {
			instance = new FileDao();
		}
		return instance;
	}

	public FileVo download(FileVo file) {
		return selectOne("file.download",file);
	}
	
	public int upload(FileVo file) {
		return update("file.upload", file);
	}
	
	public int getFileNo() {
		return selectOne("file.getFileNo");
	}
}
