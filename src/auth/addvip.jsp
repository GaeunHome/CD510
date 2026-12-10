<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
   <meta charset="UTF-8">
   <meta http-equiv="X-UA-Compatible" content="IE=edge">
   <meta name="viewport" content="width=device-width, initial-scale=1.0">
   <title>addvip</title>
</head>
<body>
<%request.setCharacterEncoding("utf-8");%>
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
		
         sql="USE album";
         con.createStatement().execute(sql);
         //從表格傳遞中文到資料庫, 必須使用getBytes("ISO-8859-1"),"UTF-8"編碼
   
         String new_username = request.getParameter("username");
         String new_password = request.getParameter("password");
         String new_name = request.getParameter("name");
         String new_phone = request.getParameter("phone");
         String new_email = request.getParameter("location");
         String new_gender = request.getParameter("gender");
         sql="select `vip_account` FROM `vip` WHERE `vip_account`=?";
         boolean ismuilt = false;
		   PreparedStatement pstmt = con.prepareStatement(sql);
		   pstmt.setString(1, new_username);
		   ResultSet ris = pstmt.executeQuery();
//Step 4: 執行 SQL 指令	
			while(ris.next())
			{
            ismuilt=true;
         };
		   ris.close();
		   pstmt.close();
		   if(request.getParameter("username") !=null && !request.getParameter("username").equals("") 
	          && request.getParameter("password") != null && !request.getParameter("password").equals(""))
             {
           sql= "SELECT * FROM `vip` WHERE `vip_account`=? AND `vip_password`=?";
	          pstmt = con.prepareStatement(sql);
	          pstmt.setString(1, request.getParameter("username"));
	          pstmt.setString(2, request.getParameter("password"));
	          ResultSet rs = pstmt.executeQuery();
	          rs.close();
	          pstmt.close();
		
		
			if(ismuilt){
				out.print("帳號重複，3秒後回註冊頁");
				out.print("<meta http-equiv='refresh' content='3;url=../auth/signup.jsp'>");
			}
			else{
            sql="INSERT `vip`(`vip_name`, `vip_account`, `vip_password`, `email`, `phone`, `sex`)";
            sql+="VALUES(?, ?, ?, ?, ?, ?)";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, new_name);
            pstmt.setString(2, new_username);
            pstmt.setString(3, new_password);
            pstmt.setString(4, new_email);
            pstmt.setString(5, new_phone);
            pstmt.setString(6, new_gender);
            pstmt.execute();
            pstmt.close();
            out.println("註冊成功，三秒後自動回到登入頁面");
            out.print("<meta http-equiv='refresh' content='3; url=../auth/login.jsp'>");
			}
	}
	else{
	out.print("<script>alert('帳號或密碼不能為空 ! ');location.href='../auth/signup.jsp'</script>");
}
//Step 6: 關閉連線
           con.close();
//Step 5: 顯示結果 
          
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
   
</body>
</html>


