<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Download File</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-250.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script type='text/javascript'>

function saveTextAsFile()
{
	var textToWrite = document.getElementById("textarea").value;
	var textFileAsBlob = new Blob([textToWrite], {type:'text/plain'});
	var fileNameToSaveAs =document.getElementById("fn").value;

	var downloadLink = document.createElement("a");
	downloadLink.download = fileNameToSaveAs;
	downloadLink.innerHTML = "Download File";
	if (window.webkitURL != null)
	{
		// Chrome allows the link to be clicked
		// without actually adding it to the DOM.
		downloadLink.href = window.webkitURL.createObjectURL(textFileAsBlob);
	}
	else
	{
		// Firefox requires the link to be added to the DOM
		// before it can be clicked.
		downloadLink.href = window.URL.createObjectURL(textFileAsBlob);
		downloadLink.onclick = destroyClickedElement;
		downloadLink.style.display = "none";
		document.body.appendChild(downloadLink);
	}

	downloadLink.click();
}

function destroyClickedElement(event)
{
	document.body.removeChild(event.target);
}



</script>


<style type="text/css">
<!--
.style1 {font-size: 50px}
.style6 {font-size: 25px; color: #FF6600; }
.style12 {font-size: 18px}
.style13 {
	font-family: "Times New Roman", Times, serif;
	font-size: 18px;
	color: #990000;
}
.style14 {
	font-family: "Times New Roman", Times, serif;
	font-size: 18px;
	color: #993300;
}
.style15 {
	font-family: "Times New Roman", Times, serif;
	font-size: 20px;
	color: #FF0000;
}
.style16 {
	font-family: "Times New Roman", Times, serif;
	font-size: 20px;
}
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
		  <a href="#"><img src="images/slide3.jpg" width="960" height="302" alt="" /></a>		</div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        <div class="article">
          <p align="center" class="style6"><strong> Download File </strong></p>
		  <p>&nbsp;</p>







<%@page import="java.util.*"%>
<%@page import="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream"%>
<%@ page import="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page import="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%> 
<%@ include file="connect.jsp"%>
                     
<%	  
			  
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9="",s10="",s11="",s12="",s13="";
	int i=0,j=1,k=1,count=0;
	String user = (String)application.getAttribute("user");
	int id = Integer.parseInt(request.getParameter("id"));

try 
	{		
      	                    String query="select * from data_contents where id="+id+" "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() ) 
			                {
								s7=rs.getString(7);//fname
								s8=rs.getString(8);//content
								s11=rs.getString(11);//dsig
								s13=rs.getString(12);//dsig
								
								String query2="select * from data_backup_files where id="+id+" "; 
						   	    Statement st2=connection.createStatement();
						   	    ResultSet rs2=st2.executeQuery(query2);
					   		    if ( rs2.next() ) 
			                    {
								   s12=rs2.getString(11);//dsig
								   
								   
								   
								   if(s11.equalsIgnoreCase(s12))
								   {
					int UpdateRank=Integer.parseInt(s13)+1;
								   
					String query4="update data_contents set rank="+UpdateRank+" where id="+id+" ";
					Statement st4=connection.createStatement();
					st4.executeUpdate(query4);
					
					String query3="update data_backup_files set rank="+UpdateRank+" where id="+id+" ";
					Statement st3=connection.createStatement();
					st2.executeUpdate(query3);
								   
								                String keys="q2e34rrfgfgfgg2a";
												byte[] keyValue1 = keys.getBytes();
												Key key1 = new SecretKeySpec(keyValue1, "AES");
												Cipher c1 = Cipher.getInstance("AES");
												c1.init(Cipher.DECRYPT_MODE, key1);
												
												String decryptedValue = new String(Base64.decode(s8.getBytes()));
								   
								    %>
									<p align="center" class="style16">(Digital Signature Verified)</p>
									<p>&nbsp;</p>
									<p align="center" class="style13"> File Content </p>
									
									<td> <input type="hidden" id="fn" value="<%=s7 %>" ></input> </td>
									
									<div align="center"> 
									<p><textarea name="text" id="textarea" cols="45" rows="17"><%=decryptedValue%></textarea></p>
									</div>
									
									<p align="center" class="style14"> <%=s7%> </p>
									
									<p>&nbsp;</p>
									<div align="center"> <button onClick="saveTextAsFile()"> Download </button> </div>
									
									<%
								   }
								   else
								   {
								    %>
									  <p align="center" class="style15">You Cannot Download This File.</p>
								    <p align="center" class="style15"> File is Attacked !!! Contents are not Original !!! Contents are Changed !!! </p>
									<%
								   }
								   
			                    }
								
			                }
	  
	  
connection.close();
}
         
catch(Exception e)
{
out.println(e.getMessage());
}
%>







        <p>&nbsp;</p>
		<p align="right"><a href="u_download_file.jsp" class="style12"> Back </a></p>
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
