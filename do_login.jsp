<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Data Owner Login</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-250.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script language="javascript" type="text/javascript">      
function valid()
{
var na3=document.s.userid.value;
if(na3=="")

{
alert("Please Enter Name");
document.s.userid.focus();
return false;
}
else
{

}
var na4=document.s.pass.value;
if(na4=="")

{
alert("Please Enter Password");
document.s.pass.focus();
return false;
}


}
</script>

<style type="text/css">
<!--
.style1 {font-size: 24px}
.style4 {
	font-weight: bold;
	font-family: "Times New Roman", Times, serif;
}
.style5 {font-size: 25px}
.style6 {font-size: 25px; color: #FF6600; }
.style7 {font-family: "Times New Roman", Times, serif}
.style9 {font-size: 20px}
.style10 {color: #990000}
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
          <li><a href="s_login.jsp"><span>WEB Server</span></a></li>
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
          <p align="center" class="style6"><strong> Data Owner LogIn </strong></p>
		  <p>&nbsp;</p>





<form name="s" action="do_authentication.jsp" method="post" onSubmit="return valid()"  ons target="_top">  
            
    <table align="center" border="1" width="51%" height="165">
	
      <tr>
        <td width="48%" height="36" bgcolor="#99CC66" class="style5 style2"> <span class="style6 style2 style4 style7 style9 style10"><span class="style2 style5 style7"><strong>Name</strong></span></span></td>
        <td width="55%" height="36" bgcolor="#99CC66"><input  name="userid" type="text" size="15" /></td>
      </tr>
      <tr>
        <td width="48%" height="36" bgcolor="#99CC66" class="style5 style2"> <span class="style6 style2 style4 style7 style9 style10"><span class="style2 style5 style7"><strong>Password</strong></span></span></td>
        <td width="55%" height="36" bgcolor="#99CC66"><input  name="pass" type="password" size="15" /></td>
      </tr>
      <tr>
        <td height="78" colspan="2" bgcolor="#999999"><p align="center">
            <input type="submit"  value="Login" name="B1" />
            <input type="reset" value="Reset" name="B2" />
        </td>
      </tr>
    </table>
	<p align="center" class="style9"><span class="style7">New User? </span> <a href="do_register.jsp" class="style8">Register Here</a> </p>
</form>		  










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
