package kr.or.ddit.planit.util;

import java.io.BufferedReader;

import jakarta.servlet.http.HttpServletRequest;

public class RequestDataChange {

	public static String dataChange(HttpServletRequest req) {

		BufferedReader reader;

		String data = null;
		try {

			reader = req.getReader();
			String line = null;
			StringBuffer sbf = new StringBuffer();
			while((line = reader.readLine()) != null) {
				sbf.append(line);
			}
			data = sbf.toString();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return data;
	}
}
