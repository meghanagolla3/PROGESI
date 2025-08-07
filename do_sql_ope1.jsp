<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>File Details</title>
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
.style13 {
	font-family: "Times New Roman", Times, serif;
	font-size: 15px;
	color: #000000;
}
.style14 {font-family: "Times New Roman", Times, serif}
.style15 {font-size: 20px}
.style16 {color: #FF0000}
.style17 {color: #0000FF}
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
          <li class="active"><a href="do_login.jsp"><span>Data Owner</span></a></li>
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
          <p align="center" class="style6"><strong> Data Content Details </strong></p>
		  <p>&nbsp;</p>





<form name="s" action="do_sql_ope2.jsp" method="post" onSubmit="return valid()"  ons target="_top">   

                  <TABLE ALIGN="center" >
				  
                    <TR>
                      <TD width="182"><div align="center">
                        <div align="right">
                          <div align="center" class="style3 style9 style10 style14 style15 style13">  </div>
                        </div>
                      </div></TD>
					  
                      <TD width="144"><div align="left"><INPUT TYPE="text" name="keyword" style="width:400px" /></div></TD>
					  <TD width="173"><INPUT name="submit" TYPE="submit" VALUE="GO"/></TD>
                    </TR>
					
                    <TR>
					  <td></td>
                      <TD COLSPAN="3"><div></div></TD>
                    </TR>
                  </TABLE>
                <P>&nbsp;</P>
</form>	  


<%@ include file="connect.jsp" %>
<%@ page import="java.util.*"%>
<%@ page import="java.text.*"%>
<%@ page import="java.util.Date"%>
<%@ page import="java.sql.*"%>
<%@ page import="com.oreilly.servlet.*,java.lang.*,java.text.SimpleDateFormat,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
<%@ page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
<%@ page import="org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.util.Random,java.io.PrintStream, java.io.FileOutputStream, java.io.FileInputStream, java.security.DigestInputStream, java.math.BigInteger, java.security.MessageDigest, java.io.BufferedInputStream" %>

<%



try
{

                            

								String s1="",keyword="",s2="",s3="",s4,s5="",s6="",s7,s8,s9,s10,s11,s12;
								String strDate="",strTime="",dt="";
								int i=0,rank=0,count=0,m=1;
								
							    keyword= request.getParameter("keyword");	
								
								if(keyword!=null)
								{
								
								String sql2=keyword;
								Statement st2=connection.createStatement();
								ResultSet rs2=st2.executeQuery(sql2);
								while(rs2.next())
										{
									
										    i = rs2.getInt(1);
										   s2 = rs2.getString(2);
										   s3 = rs2.getString(3);
										   s4 = rs2.getString(4).toLowerCase();//name
										   s5 = rs2.getString(5);
										   s6 = rs2.getString(6);
										   s7 = rs2.getString(7);
										   s8 = rs2.getString(8);//desc
										   s9 = rs2.getString(9);
										   s10 = rs2.getString(10);
										   s11 = rs2.getString(11);
										   s12 = rs2.getString(12);
										   
										   
						                        String keys="q2e34rrfgfgfgg2a";
												byte[] keyValue1 = keys.getBytes();
												Key key1 = new SecretKeySpec(keyValue1, "AES");
												Cipher c1 = Cipher.getInstance("AES");
												c1.init(Cipher.DECRYPT_MODE, key1);
												
												String decryptedValues8 = new String(Base64.decode(s8.getBytes())).toLowerCase();//desc
												
				if(m==1)
				{
				%>
				  <p>&nbsp;</p>
				  <p align="center" class="style6"><strong> Displaying Results </strong></p>
		  
				<%
				}
				m=2;			
																	
										
									%>
									
                </P>
 </p>
         <table width="297" align="center">
              <tr>
	            <td width="143" height="47" bgcolor="#fc6400"> <div align="left" class="style6 style5 style13 style14 style3 style20 style18 style17 style15">Data Content Name:  </div></td>
			     <td width="142" bgcolor="#fc6400"><span class="style15 style13 style12 style19 style21 style8 style6 style10"><span class="style15 style21 style10 style14 style19"><%=s4%></span></span> </td>
              </tr>
			   
			   <tr>
		         <td width="143" height="45" bgcolor="#fc6400"> <div align="left" class="style6 style5 style13 style14 style3 style20 style18 style17 style15">Category : </div></td>
			     <td width="142" bgcolor="#fc6400"><span class="style15 style13 style12 style19 style21 style8 style6 style10"><span class="style15 style21 style10 style14 style19"><%=s3%></span></span> </td>
			   </tr>
		</table>
                <p>
            <div align="center" class="style5 style14"><span class="style11 style12">  <a href="attack1.jsp?id=<%=i%>">View Details</a></span></div>
                </p>
                <p></p>
				<div>
				  <div align="center">--------------------------------------------------------</div>
				</div>
				 <p></p>
				<%
				
						  	     
								
								
									   
									    count++;}
							           
						 
					
					if(count==0)
					{
					%><p align="center" class="style14 style15 style16">There is No Matching Files for Your Query</p>
				<%
					}
								
					}		
						
					}
					
					catch(Exception e)
					{						  
					    %><p align="center" class="style14 style15 style16">Incomplete Query</p>
				<%
					
					
					
					
					
					
					
					
					
					}
%>






        <p>&nbsp;</p>
		<p align="right"><a href="do_main.jsp" class="style12"> Back </a></p>
		</div>
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>Data Owner</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu">
		    <li><a href="do_main.jsp"><span> Data Owner Main </span></a></li>
			<li><a href="do_login.jsp"><span> Log Out </span></a></li>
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
