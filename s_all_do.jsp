<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>All Data Owners</title>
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
.style15 {color: #990000}
.style16 {color: #000000}
.style19 {color: #0000FF}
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
          <li class="active"><a href="s_login.jsp"><span>Application Server</span></a></li>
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
          <p align="center" class="style6"><strong> View All Data Owners and Authorize </strong></p>
		  <p>&nbsp;</p>






<table width="610" border="1.5" cellpadding="0" cellspacing="0" align="center">
         <tr bgcolor="#00FF33">
           <td width="39" height="54" bgcolor="#CCCC00"><div align="center" class="style10 style8 style13 style14 style15">Si.No.</div></td>
		   <td width="127" bgcolor="#CCCC00"><div align="center" class="style10 style8 style13 style14 style15">Data Owner Image</div></td>
           <td width="129" bgcolor="#CCCC00"><div align="center" class="style10 style8 style13 style14 style15">Data Owner Name</div></td>
           <td width="138" bgcolor="#CCCC00"><div align="center" class="style10 style8 style13 style14 style15"> Full Details</div></td>
		   <td width="93" bgcolor="#CCCC00"><div align="center" class="style10 style8 style13 style14 style15">Status</div></td>
		 </tr>

<%@ include file="connect.jsp" %>                      
<%	  
			  
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9="",s10,s11,s12,s13;
	int i=0,j=1,k=0;

 try 
	{		
      	                    String query="select * from d_owners "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() ) 
			                {
				                 i=rs.getInt(1);
								s2=rs.getString(2);//name
								s4=rs.getString(4);//mail
								s5=rs.getString(5);
								s6=rs.getString(6);//add
								s7=rs.getString(7);//dob
								s8=rs.getString(8);
								s9=rs.getString(9);
								s10=rs.getString(10);
								s11=rs.getString(11);
								s12=rs.getString(12);//
		
		
		%>
                    
                    <tr>
                      <td bgcolor="#CC6600"><div align="center" class="style10 style11 style8 style13 style14 style16"><%=j%></div></td>
                      <td bgcolor="#CC6600" align="center"><input  name="image" type="image" style="width:100px; height:90px;" src="do_Pic.jsp?id=<%=i%>" /></td>
					  <td bgcolor="#CC6600"><div align="center" class="style10 style11 style8 style13 style14 style16"><%=s2%></div></td>
					  <td width="138" align="center" bgcolor="#CC6600"><a href="s_do_profile.jsp?user=<%=s2%>&type=<%="one"%>" class="style10 style11 style8 style13 style14 style16">Click here</a></td>
					  <%
						if(s12.equalsIgnoreCase("waiting"))
						{
						
						%>
              <td bgcolor="#CC6600"><div align="center" class="style10 style11 style8 style13 style14 style16">
                <a href="s_do_Status.jsp?id=<%=i%>" class="style19">waiting</a> </div></td>
              <%
						}
						else
						{
						%>
              <td width="70" bgcolor="#CC6600"><div align="center" class="style10 style11 style8 style13 style14 style16">
                    <%=s12%>
                </div></td>
              <%
						}
						%>
	      </tr>
					  
        <%
		
	  j=j+1;}
           connection.close();
          }
         
          catch(Exception e)
          {
            out.println(e.getMessage());
          }
%>
        </table>







        <p>&nbsp;</p>
		<p align="right"><a href="s_main.jsp" class="style12"> Back </a></p>
		</div>
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>Server</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu">
		    <li><a href="s_main.jsp"><span> Server Main </span></a></li>
			<li><a href="s_login.jsp"><span> Log Out </span></a></li>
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
