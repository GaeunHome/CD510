<%@page contentType="text/html;charset=utf-8" language="java" import="java.sql.*"%>
<%@include file="../config.jsp" %>
<%request.setCharacterEncoding("utf-8");%>
<%
if(session.getAttribute("username") != null ){
    if(request.getParameter("username")!=null){

	sql = "UPDATE `vip` SET `sex` = ?,`email` = ?,`phone` = ?,`vip_name` = ?,`vip_password`= ? WHERE vip_account = ?";
	PreparedStatement pstmt = con.prepareStatement(sql);
	pstmt.setString(1, request.getParameter("gender"));
	pstmt.setString(2, request.getParameter("location"));
	pstmt.setString(3, request.getParameter("phone"));
	pstmt.setString(4, request.getParameter("name"));
	pstmt.setString(5, request.getParameter("password"));
	pstmt.setString(6, request.getParameter("username"));
	pstmt.executeUpdate();
	pstmt.close();
	con.close();//結束資料庫連結
	out.print("<script>alert('更新成功 ! ');location.href='../auth/setup.jsp'</script>");
	}
	else{
	  con.close();//結束資料庫連結	
	  out.print("<script>alert('更新失敗! ');location.href='../auth/setup.jsp'</script>");
	}
}
else{
	con.close();//結束資料庫連結
	out.print("<meta http-equiv='refresh' content='3; url=../auth/login.jsp'>");
}

%>

