package kr.or.ddit.planit.file.service;

import kr.or.ddit.planit.file.dao.FileDao;
import kr.or.ddit.planit.vo.FileVo;

public class FileService {
	private static FileService instance;

	private FileService() {
	}

	public static FileService getInstance() {
		if (instance == null) {
			instance = new FileService();
		}
		return instance;
	}

	FileDao fileDao = FileDao.getInstance();
	
	public FileVo download(FileVo file) {
		return fileDao.download(file);
	}
	
	public boolean upload(FileVo file) {
		return fileDao.upload(file)>0;
	}
	
	public int getFileNo() {
		return fileDao.getFileNo();
	}
}
