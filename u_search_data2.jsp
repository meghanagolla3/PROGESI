<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Data Details</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-250.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>



<style type="text/css">
<!--
.style1 {font-size: 50px}
.style6 {font-size: 25px; color: #FF6600; }
.style12 {font-size: 18px}
.style13 {font-family: "Times New Roman", Times, serif}
.style14 {font-size: 20px}
.style17 {color: #990000}
.style18 {color: #000000}
.style19 {font-family: "Times New Roman", Times, serif; font-size: 20px; }
.style20 {font-family: "Times New Roman", Times, serif; font-size: 20px; color: #FF0000; }
-->
</style>
</head>
<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <div class="logo">
        <h1><a href="index.html" class="style1">PROGESI A PROxy Grammar to Enhance Web Application Firewall for SQL Injection Prevention</a></h1>
      </div>
      
      <div class="clr"></div>
      <div class="menu_nav">
        <ul>
          <li><a href="do_login.jsp"><span>Data Owner</span></a></li>
          <li><a href="s_login.jsp"><span>Application Server</span></a></li>
          <li><a href="sg_login.jsp"><span>Signature Generator</span></a></li>
          <li><a href="sc_login.jsp"><span>Signature Comparator</span></a></li>
		  <li class="active"><a href="u_login.jsp"><span>End User</span></a></li>
        </ul>
      </div>
      <div class="clr"></div>
      <div class="slider">
        <div id="coin-slider"> 
		  <a href="#"><img src="images/slide1.jpg" width="960" height="320" alt="" /></a>
		  <a href="#"><img src="images/slide2.jpg" width="960" height="320" alt="" /></a> 
		  <a href="#"><img src="images/slide3.jpg" width="960" height="320" alt="" /></a>
		</div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
          <p align="center" class="style6"><strong> Data Content Details </strong></p>
		  <p>&nbsp;</p>








<table width="554" border="1.5" align="center" cellpadding="0" cellspacing="0">
            
<%@page import="java.io.BufferedInputStream"%>
<%@page import="java.security.DigestInputStream"%>
<%@page import="java.io.FileInputStream"%>
<%@page import="java.io.PrintStream"%>
<%@page import="java.io.FileOutputStream"%>
<%@page import="java.math.BigInteger"%>
<%@page import="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page import="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@page import="java.security.MessageDigest"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>

<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ page import="java.sql.*"%>

<%@ include file="connect.jsp"%>			


<%
    String s1 = "", s2 = "", s3 = "", s4 = "", s5 = "", s6 = "", s7 = "", s8, s9 = "", s10, s11, s12, s13,s14,s15,s16,s17;
	int i = 0, j = 0, k = 0;
	
	int id = Integer.parseInt(request.getParameter("id"));
	String rk=request.getParameter("rank");
	String keyword=request.getParameter("key");
	String user=(String)application.getAttribute("user");
    String ss4="";


try
{
        String sql = "SELECT * FROM sk_req where user='" + user + "' ";
		Statement stmt = connection.createStatement();
		ResultSet rs2 = stmt.executeQuery(sql);
		if (rs2.next()==true)
		{
		 ss4=rs2.getString(4);
		 
		 if(ss4.equalsIgnoreCase("Requested"))
		   {
		%>
		<p class="style20"> You Cannot View The Details, </p>
		<p class="style20"> As Your Secret Key Request is Still Under Process. Wait...! </p>
        <%
		
		
		     
		   }
		  else
		   {
		  %> 
		  <p class="style19"> Your Secret Key is Accepted </p>
		  <p>&nbsp;</p>   
             <%
		   
		   
		            SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
					SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
					Date now = new Date();
				    String strDate = sdfDate.format(now);
					String strTime = sdfTime.format(now);
					String dt = strDate + "   " + strTime;
					
					/*String query2="update data_contents set rank="+rk+" where id="+id+" ";
					Statement st2=connection.createStatement();
					st2.executeUpdate(query2);
					
					String query3="update data_backup_files set rank="+rk+" where id="+id+" ";
					Statement st3=connection.createStatement();
					st2.executeUpdate(query3);
					*/

		                    String query="select * from data_contents where id="+id+" ";
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() ) 
			                {
				                 i=rs.getInt(1);
								s2=rs.getString(2);//name
								s3=rs.getString(3);//name
								s4=rs.getString(4);//mail
								s5=rs.getString(5);
								s6=rs.getString(6);//add
								s7=rs.getString(7);//dob
								s8=rs.getString(8);
								s9=rs.getString(9);
								s10=rs.getString(10);
								s11=rs.getString(11);
								s12=rs.getString(12);//
								
				String keys = "";
				keys="q2e34rrfgfgfgg2a";
      			byte[] keyValue = keys.getBytes();
      			Key key = new SecretKeySpec(keyValue, "AES");
      			Cipher c = Cipher.getInstance("AES");
      			c.init(Cipher.ENCRYPT_MODE, key);
				
				String decs8 = new String(Base64.decode(s8.getBytes()));
				
				
				    String task="Searched";
					String strQuery222 = "insert into transaction(user,dname,task,dt) values('"+user+"','"+s4+"','"+task+"','"+dt+"')";
					connection.createStatement().executeUpdate(strQuery222);
												
				                                
												
																					
										
										%>
            <tr>
              <td  width="190" height="40" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Data Content Image</div></td>
              <td width="358" rowspan="1" bgcolor="#CC6600" ><div class="style7 style22 style10 style11 style13 style14 style18" style="margin:10px 13px 10px 13px;">
                  <input  name="image" type="image" src="content_Pic.jsp?id=<%=i%>" style="width:90px; height:90px;" />
              </div></td>
            </tr>
			
            <tr>
              <td  width="190" height="40" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Data Content Name</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10">
                <%out.println(s4);%>
              </span></div></td>
            </tr>
			
            <tr>
              <td  width="190" height="40" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Category</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10"><%=s3%></span> </div></td>
            </tr>
			
            <tr>
              <td  width="190" height="40"  valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Publication</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10"><%=s5%></span> </div></td>
            </tr>
			
			<tr>
              <td  width="190" height="40"  valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Creator</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10"><%=s6%></span> </div></td>
            </tr>
			
			<tr>
              <td  width="190" height="40"  valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">File Name</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10"><%=s7%></span> </div></td>
            </tr>
			
            <tr>
              <td  width="190" height="40" align="left" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Content</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;">
                  <textarea name="textarea" cols="40" rows="7" readonly><%= decs8 %></textarea>
              </div></td>
            </tr>
			
            <tr>
              <td  width="190" height="40" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;"> Upload Date </div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10">
                <%out.println(s10);%>
              </span> </div></td>
            </tr>
            <tr>
              <td  width="190" height="40" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;"> Digital Signature(MAC) </div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10">
                <%out.println(s11);%>
              </span> </div></td>
            </tr>
			
            <tr>
              <td  width="190" height="40" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;"> Rank</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style10 style22 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10">
                <%out.println(s12);%>
                </span> </div></td>
            </tr>
			
            <tr>
              <td  width="190" height="40" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style17 style21 style9 style10 style11 style4 style13 style14" style="margin-left:20px;"> Ratings </div></td>
              <td bgcolor="#CC6600"><span class="style8 style22 style11 style12"><span class="style22 style13 style14 style18">
                <%
		int rank=Integer.parseInt(s12);
					 
    if(rank==3)
    {
    	%>
                <input  name="image2" type="image" src="Gallery/1.png" width="30" height="30" />
                <%
    }
    if(rank>3 && rank<=6)
    {
    	%>
                <input  name="image2" type="image" src="Gallery/2.png" width="80" height="30" />
                <%
    }
    if(rank>6 && rank<=9)
    {
    	%>
                <input  name="image2" type="image" src="Gallery/3.png" width="100" height="30" />
                <%
    }
    if(rank>9 && rank<=12)
    {
    	%>
                <input  name="image2" type="image" src="Gallery/4.png" width="120" height="30" />
                <%
    }
    if(rank>12 && rank<=15)
    {
    	%>
                <input  name="image2" type="image" src="Gallery/5.png" width="140" height="30" />
                <%
    }
    if(rank>15)
    {
    	%>
                <input  name="image2" type="image" src="Gallery/6.png" width="170" height="30" />
                <%
    }
    %>
              </span></span></td>
            </tr>
            <%

       }
		   
		   }
		 
		 
		 
		}
		else
		{
		%>
		<p class="style20"> You Cannot View The Details, </p>
		<p class="style20"> As You Have Not Requested For Secret Key Yet. </p>
        <%
		}
		
		
		
		
		
										
					        
	  
}
					
					catch(Exception e)
					{						  
						out.println(e.getMessage());
					}
					

%>
          </table>








		  
		  
		  







        <p>&nbsp;</p>
		<p align="right"><a href="u_search_data.jsp" class="style12"> Back </a></p>
		</div>
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>User</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu">
		    <li><a href="u_main.jsp"><span> User Main </span></a></li>
			<li><a href="u_login.jsp"><span> Log Out </span></a></li>
          </ul>
        </div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="fbg">
    <div class="fbg_resize">
      <div class="col c1">
        <h2><span>Image</span> Gallery</h2>
        <a href="#"><img src="images/gal1.jpg" width="75" height="75" alt="" class="gal" /></a> <a href="#"><img src="images/gal2.jpg" width="75" height="75" alt="" class="gal" /></a> <a href="#"><img src="images/gal3.jpg" width="75" height="75" alt="" class="gal" /></a> <a href="#"><img src="images/gal4.jpg" width="75" height="75" alt="" class="gal" /></a> <a href="#"><img src="images/gal5.jpg" width="75" height="75" alt="" class="gal" /></a> <a href="#"><img src="images/gal6.jpg" width="75" height="75" alt="" class="gal" /></a> </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="footer">
    <div class="footer_resize">
      <div style="clear:both;"></div>
    </div>
  </div>
</div>
<div align=center></div>
</body>
</html>
