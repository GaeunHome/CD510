<%@ page import = "java.sql.*" %> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
	
	if(session.getAttribute("access")==null)
	{
		out.print("<script>alert('請先登錄');window.location='../auth/login.jsp'</script>");
	}
    else
	{
    	String pro_id = request.getParameter("pro_id");
    	String count = request.getParameter("count");
        try 
        {
            //Step 1: 載入資料庫驅動程式
            Class.forName("com.mysql.jdbc.Driver");   
            try 
            {
                //Step 2: 建立連線 
                String url="jdbc:mysql://localhost/?serverTimezone=UTC";
                Connection con=DriverManager.getConnection(url,"root","1234");                  
                if(con.isClosed())
                    out.println("連線建立失敗");
                else
                {   
					String getuser = "";
					Object ob_get_user = session.getAttribute("username");
					if(ob_get_user != null)
					getuser = ob_get_user.toString();
					if(session.getAttribute("username") != null ){

                    	con.createStatement().execute("USE album");
                    String sql = "";
				
					sql = "select `buy_count` FROM `car` WHERE `mem_id`=? AND `procar_id`=?";
					boolean ismuilt = false;
					PreparedStatement pstmt = con.prepareStatement(sql);
					pstmt.setString(1, getuser);
					pstmt.setString(2, pro_id);
					ResultSet cc = pstmt.executeQuery();
					while(cc.next())
					{
						ismuilt = true;
						String number = cc.getString(1);
						int number1 = Integer.parseInt(number);
						int number2 = Integer.parseInt(count);
						int number3 = (number1+number2);
						//原本在這裡組了一句 UPDATE 但從來沒有執行（欄位 porcar 也不存在），已在購物車的商品不會累加數量；維持原行為，只拿掉沒執行的 SQL 字串
					}
					cc.close();
					pstmt.close();
					if(ismuilt){

					}
					else {
						sql = "INSERT `car`(procar_id, mem_id, buy_count) "+"VALUES(?,?,?)";
						pstmt = con.prepareStatement(sql);
						pstmt.setString(1, pro_id);
						pstmt.setString(2, getuser);
						pstmt.setString(3, count);
                    	int no = pstmt.executeUpdate(); 
						pstmt.close();
					}
					con.close();
                    out.print("<meta http-equiv='refresh' content='0;url=../cart/car.jsp'>");
					}
					else{
			 			con.close();//結束資料庫連結
						response.sendRedirect("../auth/login.jsp") ;
		 			}
					
                        
                }
            }
            catch(SQLException sExec) 
            {
                out.println("SQL錯誤"+sExec.toString());
            }
        }        
        catch(ClassNotFoundException err) 
        {
            out.println("class錯誤"+err.toString());
        }
    
	}
	
%>