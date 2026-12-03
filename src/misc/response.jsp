<%@ page import = "java.sql.*, java.util.*"%>
<%@ page language="java" contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>訂單管理</title>

    <style>
        @import url('../assets/css/back.css');
        @import url(https://fonts.googleapis.com/earlyaccess/cwtexyen.css);
    </style>
</head>
<body>
    
    <div id="meau">

        <ul class="meau_area">

            <div class="meau_left">

                <li class="logo">後台管理系統</li>

                <li><a href="../admin/back_new.jsp" class="meau_choice">新增產品</a></li>
        
                <li><a href="../admin/back_delete.jsp" class="meau_choice">產品刪除</a></li>
            
                <li><a href="../admin/back_reset.jsp" class="meau_choice">產品修改</a></li>

                <li><a href="../admin/back_manage.jsp" class="meau_choice">訂單管理</a></li>

                <li><a href="../misc/response.jsp" class="meau_choice">回饋表單意見</a></li>

            </div>

            <div class="meau_right">
                <form action="../auth/logout.jsp" method="POST">
                <li><button type="submit" class="btnlog">登出</button></li>
                </form>
            </div>
        
        </ul>

    </div>
    <h1 class="title2" style="text-align:center">回饋表單意見</h1>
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
            sql="USE `album`";
            con.createStatement().execute(sql);
            String r = "SELECT * FROM `response`";
            ResultSet rs = con.createStatement().executeQuery(r);
            while(rs.next())
            {   
                out.print("<div class='big'><div class='mid'>");
                out.print("<div class='list1'>");
                out.print("<div>訪客姓名："+rs.getString(2)+"</div><br>");
                out.print("<div>聯絡email："+rs.getString(3)+"</div><br>");           
                out.print("<div>傳送日期："+rs.getString(4)+"</div><br>");
                out.print("<div>內容："+rs.getString(5)+"</div><br>");
                out.print("</div></div></div>");
            }
//Step 6: 關閉連線
            con.close();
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