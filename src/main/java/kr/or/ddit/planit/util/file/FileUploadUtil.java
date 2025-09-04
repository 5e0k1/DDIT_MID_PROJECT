package kr.or.ddit.planit.util.file;

import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.UUID;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.Part;
import kr.or.ddit.planit.file.service.FileService;
import kr.or.ddit.planit.vo.FileVo;

public class FileUploadUtil {
	
	private static FileService fileService = FileService.getInstance();
	static String rootPath = "D:/upload/";
	
	public static List<FileVo> uploadUtil(HttpServletRequest req) throws IOException, ServletException {
		System.out.println("회원이 올린 파일 서버에 업로드");
		SimpleDateFormat sdf = new SimpleDateFormat("yyyy/MM/dd");
		
		Date date = new Date();
		String folder = sdf.format(date);
		
		File f = new File(rootPath+folder);
		
		List<FileVo> fileList = new ArrayList<FileVo>();
			
		
		if(!f.exists()) f.mkdirs();
		
		
		for(Part part : req.getParts()) {
			FileVo file = new FileVo();
			System.out.println(part.getName());
			
			String orgName = part.getSubmittedFileName();
			System.out.println(orgName);
			if(orgName == null || orgName.isEmpty()) {
				continue;
			}
			System.out.println("파일명"+orgName);
			UUID uuid = UUID.randomUUID();
			String saveName = folder+"/"+uuid.toString();
			String[] temp = orgName.split("\\.");
			String ext = temp[temp.length-1];
			int fileNo = fileService.getFileNo();
			long size = part.getSize();
			
			file.setFileNo(fileNo);
			file.setFileOrgName(orgName);
			file.setFileSaveName(saveName);
			file.setFileExt(ext);
			file.setFileSize(size);
			
			boolean pass = fileService.upload(file);
			if(pass) {
				System.out.println("파일이 DB에 저장됨");
				fileList.add(file);
			}
			part.write(rootPath+saveName);					// 다운로드 정상작동 확인 후 DB쿼리문 아래로 내리기
			
//			String name = part.getName(); //inputTag의 name에 해당
//			System.out.println("확장자 : "+temp[temp.length-1]);
//			System.out.println("uploadfile : "+orgName);
//			System.out.println("name : "+name);
//			System.out.println("size : "+size);
			
			System.out.println(file);
			
			// 파일이 실제 서버(경로)에 저장되는 메소드
		}
		
		// 여기서 호출
		
		return fileList;
	}
	
}
