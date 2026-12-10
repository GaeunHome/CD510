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
			String orid  = request.getParameter("orders");
			sql = "SELECT * FROM `orders` WHERE `order_id`=?";
			PreparedStatement pstmt = con.prepareStatement(sql);
			pstmt.setString(1, orid);
			ResultSet rs = pstmt.executeQuery();
			while(rs.next()){
				sql = "INSERT `returns`(`id`,`good_id`,`vip_id`,`count`)"+"VALUE(?,?,?,?)";
				PreparedStatement insertReturn = con.prepareStatement(sql);
				insertReturn.setString(1, rs.getString(1));
				insertReturn.setString(2, rs.getString(2));
				insertReturn.setString(3, rs.getString(3));
				insertReturn.setInt(4, rs.getInt(4));
				insertReturn.executeUpdate();
				insertReturn.close();
			}
			rs.close();
			pstmt.close();
			sql = "DELETE FROM `orders` WHERE `order_id`=?";
			pstmt = con.prepareStatement(sql);
			pstmt.setString(1, orid);
		    pstmt.executeUpdate();
			pstmt.close();
            con.close();
			out.print("<script>alert('退貨成功！');location.href='../cart/order.jsp'</script>");
		   
%>
</body>
</html>