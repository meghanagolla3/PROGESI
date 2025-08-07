<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Inject File</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-250.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script type="text/javascript" language="javascript">
function valid()
{
var n1=document.s.textarea.value;
if(n1=="")
 {
  alert("Please Write Content");
  document.s.textarea.focus();
  return false;
 }
}
</script>


<style type="text/css">
<!--
.style1 {font-size: 50px}
.style6 {font-size: 25px; color: #FF6600; }
.style12 {font-size: 18px}
.style13 {font-family: "Times New Roman", Times, serif}
.style14 {font-size: 20px}
.style17 {color: #990000}
.style18 {color: #000000}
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
		  <li><a href="u_login.jsp"><span>End User</span></a></li>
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
          <p align="center" class="style6"><strong> Inject File (Edit Content)</strong>- SEPTIC </p>
		  <p>&nbsp;</p>


<% int id = Integer.parseInt(request.getParameter("id"));
   String sqll = request.getParameter("qu");
 %>


<form name="s" action="attack3.jsp?id=<%=id%>&key=<%=sqll%>" method="post" onSubmit="return valid()"  ons target="_top">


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
	
	
	//String rk=request.getParameter("rank");
	//String keyword=request.getParameter("key");
	//String user=(String)application.getAttribute("user");
    String ss4="";


try
{
        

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
				
										
%>
            
			
            <tr>
              <td  width="190" height="66" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Data Content Name</div></td>
              <td  width="358" height="66" valign="middle" bgcolor="#CC6600" style="color:#000000;"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;"> <span class="style10">
                <input name="text" type="text" value="<%=s4%>" id="cname" size="38" readonly=""/>
              </span></div></td>
            </tr>
			
            
			
            <tr>
              <td  width="190" height="40" align="left" valign="middle" bgcolor="#CCCC00" style="color: #2c83b0;"><div align="left" class="style20 style5 style21 style9 style10 style11 style4 style13 style14 style17" style="margin-left:20px;">Content</div></td>
              <td  width="358" height="40" valign="middle" bgcolor="#CC6600"><div align="left" class="style23 style6 style22 style10 style11 style13 style14 style18" style="margin-left:20px;">
                  <textarea name="textarea" cols="40" rows="7"><%= decs8 %></textarea>
              </div></td>
            </tr>
			
			<tr>
              <td height="49" colspan="2" align="center" bgcolor="#666666"><input name="submit" type="submit" value="Inject" /></td>
            </tr>
			
</table>
</form>        
			
			
			
<%

   		
		
		
		
										
					        
}	  
}
					
					catch(Exception e)
					{						  
						out.println(e.getMessage());
					}
					

%>
          








		  
		  
		  







        <p>&nbsp;</p>
		<p align="right"><a href="attack1.jsp?id=<%=id%>" class="style12"> Back </a></p>
		</div>
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>Sidebar</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu">
		    <li><a href="index.html"><span>Home Page</span></a></li>
            <li><a href="do_login.jsp"><span>Data Owner</span></a></li>
            <li><a href="s_login.jsp"><span>Application Server</span></a></li>
            <li><a href="sg_login.jsp"><span>Signature Generator</span></a></li>
            <li><a href="sc_login.jsp"><span>Signature Comparator</span></a></li>
		    <li><a href="u_login.jsp"><span>End User</span></a></li>
			<li><a href="attack.jsp"><span>Attacker</span></a></li>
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
