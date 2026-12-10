<%@ page pageEncoding="UTF-8" import="java.util.*, java.sql.*" %>
<%
	Class.forName("com.mysql.jdbc.Driver");
	String url = "jdbc:mysql://localhost/?serverTimezone=UTC";
	Connection con = DriverManager.getConnection(url,"root","1234");
	String sql = "USE `album`";
	con.createStatement().execute(sql);
	try{
		int cancel = Integer.parseInt(request.getParameter("cancel"));		
		sql = "DELETE FROM `car` WHERE `mem_id`=? AND `procar_id`=?";
		PreparedStatement pstmt = con.prepareStatement(sql);
		pstmt.setString(1, (String) session.getAttribute("username"));
		pstmt.setInt(2, cancel);
		pstmt.execute();
		pstmt.close();
		out.print("<script> window.location='../cart/car.jsp'</script>");
	}			
	catch(Exception e){
		out.println(e);
		out.println(sql);
	}

%>