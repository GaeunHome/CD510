<%@page import = "java.sql.*"%>
<%@page language="java" contentType="text/html"  pageEncoding="UTF-8"%>	

<html>
<head>
<title>產品修改</title>
</head>
<body>
<%          
            String img = request.getParameter("img");
			String name = request.getParameter("name");
            String singer = request.getParameter("singer");
            String singer_img = request.getParameter("singer_img");
	        String singer_intro = request.getParameter("singer_intro");
			String price = request.getParameter("price");
			String amount = request.getParameter("amount");
			String introduce = request.getParameter("introduction");
			String kind = request.getParameter("kind");
			String company = request.getParameter("company");
			String pubtime = request.getParameter("pubtime");
			
		   if(img=="")
		   {
			   out.print("<script>alert('修改失敗！圖片路徑不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(name=="")
		   {
            out.print("<script>alert('修改失敗！產品名稱不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(singer=="")
		   {
                out.print("<script>alert('修改失敗！唱片歌手不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
           if(singer_img=="")
		   {
                out.print("<script>alert('修改失敗！歌手圖片不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(singer_intro=="")
		   {
            out.print("<script>alert('修改失敗！歌手簡介不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(price=="")
		   {
            out.print("<script>alert('修改失敗！產品價格不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(amount=="")
		   {
                out.print("<script>alert('修改失敗！產品庫存不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(introduce=="")
		   {
                out.print("<script>alert('修改失敗！產品介紹不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(kind=="")
		   {
                out.print("<script>alert('修改失敗！類別不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(company=="")
		   {
                out.print("<script>alert('修改失敗！唱片公司不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }
		   if(pubtime=="")
		   {
                out.print("<script>alert('修改失敗！發片時間不能為空!請重新輸入');location.href='../admin/back_reset.jsp'</script>");
			   return;
		   }

           Class.forName("com.mysql.jdbc.Driver");
           String url="jdbc:mysql://localhost/?serverTimezone=UTC";
           Connection con=DriverManager.getConnection(url,"root","1234");
           String sql="use album";
           con.createStatement().execute(sql);

           PreparedStatement pstmt;
           String sql1 = "UPDATE `product` SET `img`=? WHERE`name`=?";
           pstmt = con.prepareStatement(sql1); pstmt.setString(1, img); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql2 = "UPDATE `product` SET `name`=? WHERE`name`=?";
           pstmt = con.prepareStatement(sql2); pstmt.setString(1, name); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
	       String sql3 = "UPDATE `product` SET `singer`=? WHERE`name`=?";
	       pstmt = con.prepareStatement(sql3); pstmt.setString(1, singer); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql4 = "UPDATE `product` SET `singer_img`=? WHERE`name`=?";
           pstmt = con.prepareStatement(sql4); pstmt.setString(1, singer_img); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql5 = "UPDATE `product` SET `singer_intro`=? WHERE`name`=?";
           pstmt = con.prepareStatement(sql5); pstmt.setString(1, singer_intro); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql7 = "UPDATE `product` SET `price`=? WHERE`name`=?";
           pstmt = con.prepareStatement(sql7); pstmt.setString(1, price); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql8 = "UPDATE `product` SET `amount`=? WHERE`name`=?";
           pstmt = con.prepareStatement(sql8); pstmt.setString(1, amount); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
	       String sql9 = "UPDATE `product` SET `introduction`=? WHERE`name`=?";
	       pstmt = con.prepareStatement(sql9); pstmt.setString(1, introduce); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql10 = "UPDATE `product` SET `kind`=? WHERE `name`=?";
	       pstmt = con.prepareStatement(sql10); pstmt.setString(1, kind); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql11 = "UPDATE `product` SET `company`=? WHERE `name`=?";
	       pstmt = con.prepareStatement(sql11); pstmt.setString(1, company); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   String sql12 = "UPDATE `product` SET `pubtime`=? WHERE `name`=?";
	       pstmt = con.prepareStatement(sql12); pstmt.setString(1, pubtime); pstmt.setString(2, name); pstmt.execute(); pstmt.close();
		   
	       
           out.print("<script>alert('修改成功');location.href='../admin/back_reset.jsp'</script>");
		   
		   con.close();
%>

</body>
</html>