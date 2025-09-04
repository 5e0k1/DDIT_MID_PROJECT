package kr.or.ddit.planit.admin.controller.dateServlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.google.gson.Gson;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.planit.admin.service.AdminServiceImpl;
import kr.or.ddit.planit.admin.service.IAdminService;

@WebServlet("/admin/adjustmentList.do")
public class AdjustmentList extends HttpServlet {

    IAdminService service = AdminServiceImpl.getInstance();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String year = req.getParameter("year");   // 예: "2025"
        String month = req.getParameter("month"); // 예: "4"

        // month가 1자리일 경우 앞에 0을 붙여서 2자리로 만듦
        if (month.length() == 1) {
            month = "0" + month;
        }

        // yyyy-MM 형식 만들기
        String yyyymm = year + "-" + month;

        // 전체 리스트 불러오기
        List<Map<String, Object>> allSalesList = service.adjustmentList();

        // 원하는 월의 데이터만 필터링
        List<Map<String, Object>> filteredList = allSalesList.stream()
            .filter(map -> {
                Object regDate = map.get("SALES_REG"); // 날짜 형식 문자열: "2025-04-01"
                return regDate != null && regDate.toString().startsWith(yyyymm);
            })
            .toList();

        int nowFee = service.nowFee();

        Map<String, Object> result = new HashMap<>();
        result.put("nowFee", nowFee);
        result.put("salesList", filteredList);

        Gson gson = new Gson();
        String data = gson.toJson(result);

        resp.setContentType("application/json;charset=utf-8");
        PrintWriter out = resp.getWriter();
        out.print(data);
        out.flush();
    }
}
