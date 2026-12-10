<%@ page import = "java.sql.*, java.util.*"%>
<%@ page import = "java.util.Date, java.text.SimpleDateFormat"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>

<%
try {
//Step 1: 載入資料庫驅動程式 
    Class.forName("com.mysql.jdbc.Driver");
    try {
//Step 2: 建立連線 	
        String url="jdbc:mysql://localhost/?serverTimezone=UTC";
        String sql="";
        Connection con=DriverManager.getConnection(url,"root","1234");
        if(con.isClosed())
           out.println("連線建立失敗");
        else {
//Step 3: 選擇資料庫  
		if(session.getAttribute("username") != null )
		{
			sql="use album";
			con.createStatement().execute(sql);
			//從表格傳遞中文到資料庫, 必須使用getBytes("ISO-8859-1"),"UTF-8"編碼
			sql = "SELECT * FROM `car` WHERE `mem_id`=?";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, session.getAttribute("username").toString());
			ResultSet rs = pstmt.executeQuery();
			String local = request.getParameter("local");
			String pay = request.getParameter("pay");
			Date d = new Date();
			SimpleDateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
			String now = df.format(d);
			while(rs.next())
			{
				sql = "INSERT `orders`(`pro_id`,`vip_id`,`pro_count`,`pay`,`local`,`time`) "+"VALUE(?,?,?,?,?,?)";
				PreparedStatement insertOrder = con.prepareStatement(sql);
				insertOrder.setString(1, rs.getString(1));
				insertOrder.setString(2, rs.getString(2));
				insertOrder.setInt(3, rs.getInt(3));
				insertOrder.setString(4, pay);
				insertOrder.setString(5, local);
				insertOrder.setString(6, now);
				insertOrder.executeUpdate();
				insertOrder.close();
				sql = "SELECT `amount` FROM `product` WHERE `id`=?";
				PreparedStatement selectStock = con.prepareStatement(sql);
				selectStock.setInt(1, rs.getInt(1));
				ResultSet re = selectStock.executeQuery();
				int stock = 0;
				while(re.next())
				{
					stock = re.getInt(1);
				}
				re.close();
				selectStock.close();
				stock = stock - rs.getInt(3);
				sql = "UPDATE `product` SET `amount`=? WHERE `id`=?";
				PreparedStatement updateStock = con.prepareStatement(sql);
				updateStock.setInt(1, stock);
				updateStock.setInt(2, rs.getInt(1));
				updateStock.executeUpdate();
				updateStock.close();
			}
			rs.close();
			pstmt.close();
			sql = "DELETE FROM `car` WHERE `mem_id`=?";
		pstmt = con.prepareStatement(sql);
		pstmt.setString(1, session.getAttribute("username").toString());
		pstmt.executeUpdate();
		pstmt.close();
//Step 6: 關閉連線
		con.close();
		}
			out.println("下單成功，三秒後自動回到首頁");
		  out.print("<meta http-equiv='refresh' content='3; url=../pages/index.jsp'>");
//Step 5: 顯示結果 
          //直接顯示最新的資料
        
		 }
		
		 }
		 catch (SQLException sExec) {
           out.println("SQL錯誤"+sExec.toString());
}
   
    }
catch (ClassNotFoundException err) {
   out.println("class錯誤"+err.toString());
}
%>
