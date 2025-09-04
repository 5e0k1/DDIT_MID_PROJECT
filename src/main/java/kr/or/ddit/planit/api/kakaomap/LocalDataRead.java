package kr.or.ddit.planit.api.kakaomap;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.net.URL;
import java.net.URLEncoder;

import javax.net.ssl.HttpsURLConnection;

import org.json.simple.JSONArray;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

public class LocalDataRead {
	
	public static void main(String[] args) throws Exception {
		// 지역명
		String[] regions = {
			"서울", "인천", "대전", "광주", "대구",
			"부산", "울산", "세종",	"강원", "강릉",
			"동해", "삼척", "속초", "원주", "춘천",
			"태백", "경기", "고양", "과천", "광명",
			"광주", "구리", "군포", "김포", "남양주",
			"동두천", "부천", "성남", "수원", "시흥",
			"안산", "안성", "안양", "양주", "여주",
			"오산", "용인", "의왕", "의정부", "이천",
			"파주", "평택", "포천", "하남", "화성",
			"경남", "김해", "밀양", "사천", "양산",
			"진주", "창원", "통영",	"경북", "경주",
			"구미", "김천", "문경", "상주", "안동",
			"영주", "영천", "포항",	"전남", "광양",
			"나주", "목포", "순천", "여수", "전북",
			"군산", "김제", "남원", "익산", "전주",
			"정읍", "충남", "계룡", "공주", "논산",
			"당진", "보령", "서산", "아산", "천안",
			"충북", "제천", "청주", "충주", "경산", "거제"
		};
		String name = "";
		
		for(int i = 20; i < regions.length; i++) {
			if(i == 8 || i == 16 || i == 45 || i == 53 || i == 63 || i == 69 || i == 79 || i == 88) {
				continue;
			}
			Thread.sleep(3000);
			name = URLEncoder.encode(regions[i], "UTF-8");
			// 구분 명소 : 1 / 식당 : 2 / 카페 : 3 / 숙소 : 4
			
			String categoryStr = "";
			int category = 0;
			
			for(int j = 1; j<5; j++) {
				Thread.sleep(3000);
				if(j == 1) {
					category = 1;
					categoryStr = URLEncoder.encode("AT4", "UTF-8");
				}
				if(j == 2) {
					category = 2;
					categoryStr = URLEncoder.encode("FD6", "UTF-8");
				}
				if(j == 3) {
					category = 3;
					categoryStr = URLEncoder.encode("CE7", "UTF-8");
				}
				if(j == 4) {
					category = 4;
					categoryStr = URLEncoder.encode("AD5", "UTF-8");
				}
				
				String url = "https://dapi.kakao.com/v2/local/search/keyword.json?" + "category_group_code=" + categoryStr + "&query=" + name;
				String jsonString = new String();
				
				String buf;
				
				URL Url = new URL(url);
				
				HttpsURLConnection conn = (HttpsURLConnection) Url.openConnection();
				String auth = "KakaoAK 7f52852a1dd0c6041ba729bf55673b52";
				conn.setRequestMethod("GET");
				conn.setRequestProperty("X-Requested-With", "curl");
				conn.setRequestProperty("Authorization", auth);
				
				BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
				while ((buf = br.readLine()) != null) {
					jsonString += buf;
				}
				
				String address_name			= "' '";
				String id                  = "' '";
				String phone					= "' '";
				String place_name          = "' '";
				String place_url           = "' '";
				String x                   = "' '";
				String y                   = "' '";
				
				JSONParser jparser = new JSONParser();
				JSONObject jobj = (JSONObject) jparser.parse(jsonString);
				
				JSONArray documents = (JSONArray) jobj.get("documents");
				
				for(int k=0; k<documents.size(); k++) {
					JSONObject data = (JSONObject) documents.get(k);
					address_name 		  = (String) data.get("address_name");
					id                  = (String) data.get("id");
					phone               = (String) data.get("phone");
					place_name          = (String) data.get("place_name");
					place_url           = (String) data.get("place_url");
					x                   = (String) data.get("x");
					y                   = (String) data.get("y");
					System.out.print("INSERT INTO PLACE");
					System.out.print(" VALUES(");
					System.out.print(id);
					System.out.print(","+ (i + 1));
					System.out.print(","+"'"+place_name+"'");
					System.out.print(","+"'"+phone+"'");
					getAddress(address_name);
					System.out.print(","+"'"+place_url+"'");
					// 구분 코드
					System.out.print(","+category);
					System.out.print(","+x);
					System.out.print(","+y);
					System.out.println(",1);");
				}
			}
		}
	}

	public static void getAddress (String address_name) throws Exception {
			// 주소
			String query = URLEncoder.encode(address_name, "UTF-8");
							 
			String url = "https://dapi.kakao.com/v2/local/search/address.json?analyze_type=exact&page=1&size=15&query=" + query;
			String jsonString = new String();

			String buf;

			URL Url = new URL(url);

			HttpsURLConnection conn = (HttpsURLConnection) Url.openConnection();
			String auth = "KakaoAK 7f52852a1dd0c6041ba729bf55673b52";
			conn.setRequestMethod("GET");
			conn.setRequestProperty("X-Requested-With", "curl");
			conn.setRequestProperty("Authorization", auth);
			
			BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), "UTF-8"));
			while ((buf = br.readLine()) != null) {
				jsonString += buf;
			}
			
			String zone_no = "''";

			JSONParser jparser = new JSONParser();
			JSONObject jobj = (JSONObject) jparser.parse(jsonString);
			
			JSONArray documents = (JSONArray) jobj.get("documents");
					
			for(int i=0; i<documents.size(); i++) {
				if(i>=1) break;
				JSONObject data = (JSONObject) documents.get(i);
				if(data.get("road_address") != null) {
					JSONObject road_address  = (JSONObject) data.get("road_address");
					zone_no = (String) road_address.get(zone_no);
				}
			}
			System.out.print(","+zone_no);
			System.out.print(","+"'"+address_name+"'");
			System.out.print(", ''");
	}
}
