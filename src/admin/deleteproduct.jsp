<%@page import = "java.sql.*"%>
<%@page language="java" contentType="text/html"  pageEncoding="UTF-8"%>	

<html>
<head>
<title>刪除產品</title>
</head>
<body>
<%
            Class.forName("com.mysql.jdbc.Driver");
			String url="jdbc:mysql://localhost/?serverTimezone=UTC";
            Connection con=DriverManager.getConnection(url,"root","1234");
			String sql="USE album";
			con.createStatement().execute(sql);
			String i = request.getParameter("goods");
			sql = "DELETE FROM `product` WHERE `name`=?";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, i);
		    pstmt.executeUpdate();
			pstmt.close();
            con.close();
			out.print("<script>alert('刪除成功！');location.href='../admin/back_delete.jsp'</script>");
		   
%>
</body>
</html>