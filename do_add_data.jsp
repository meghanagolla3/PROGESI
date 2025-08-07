<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title> Add Data Content </title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-titillium-250.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script type='text/javascript' language="javascript">
function valid()
{

var na1=document.s.ccat.value;
if(na1=="--------------select--------------")
{
alert("Please Select Content Category");
document.s.ccat.focus();
return false;
}

var na2=document.s.cname.value;
if(na2=="")
{
alert("Please Enter Content Name");
document.s.cname.focus();
return false;
}

var na3=document.s.cpub.value;
if(na3=="")
{
alert("Please Enter Content Publication");
document.s.cpub.focus();
return false;
}

var na4=document.s.ccreat.value;
if(na4=="")
{
alert("Please Enter Content Creator");
document.s.ccreat.focus();
return false;
}

var na5=document.s.fname.value;
if(na5=="")
{
alert("Please Enter File Name");
document.s.fname.focus();
return false;
}


}   

function loadFileAsText()
{
	var fileToLoad = document.getElementById("file").files[0];

	var fileReader = new FileReader();
	fileReader.onload = function(fileLoadedEvent) 
	{
		var textFromFileLoaded = fileLoadedEvent.target.result;
		document.getElementById("textarea").value = textFromFileLoaded;
	};
	fileReader.readAsText(fileToLoad, "UTF-8");
}

</script>


<style type="text/css">
<!--
.style1 {font-size: 50px}
.style6 {font-size: 25px; color: #FF6600; }
.style12 {font-size: 18px}
.style13 {font-family: "Times New Roman", Times, serif}
.style14 {font-size: 20px}
.style15 {color: #990000}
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
          <p align="center" class="style6"><strong> Add Data Content </strong></p>
		  <p>&nbsp;</p>





<form name="s" action="do_add_data1.jsp" method="post" onSubmit="return valid()"  ons target="_top">
    
	<table width="615" border="1" align="center" cellspacing="0" cellpadding="10">
    
	  <tr>
        <td width="239" bgcolor="#99CCCC"><div align="left" class="style3 style7 style11 style13 style14 style15"><span class="style4 ">Data Content Category :- </span></div></td>
        <td width="330" bgcolor="#CCCC00"><select id="s1" name="ccat" class="text" style="width:170px">
                                            <option>--------------select--------------</option>
                                            <option>Military</option>
                                            <option>Judiciary</option>
											<option>Govement</option>
                                            <option>Sports</option>
											 <option>Other</option>
                                          </select>        </td>
      </tr>
	  
	  <tr>
        <td width="239" bgcolor="#99CCCC"><div align="left" class="style3 style7 style11 style13 style14 style15"><span class="style4 ">Content Name :- </span></div></td>
        <td width="330" bgcolor="#CCCC00"><input name="cname" type="text" id="cname" size="50"/></td>
      </tr>
	  
	  <tr>
        <td width="239" bgcolor="#99CCCC"><div align="left" class="style3 style7 style11 style13 style14 style15"><span class="style4 ">Content Publication :- </span></div></td>
        <td width="330" bgcolor="#CCCC00"><input name="cpub" type="text" id="cpub" size="50"/></td> 
      </tr>
	  
	  <tr>
        <td width="239" bgcolor="#99CCCC"><div align="left" class="style3 style7 style11 style13 style14 style15"><span class="style4 ">Content Creator :- </span></div></td>
        <td width="330" bgcolor="#CCCC00"><input name="ccreat" type="text" id="ccreat" size="50"/></td>
      </tr>
	  
	  
	  
	  <tr>
        <td width="239" bgcolor="#99CCCC"><div align="left" class="style3 style7 style11 style13 style14 style15"><span class="style4 ">Select<br />Content File :- </span></div></td>
        <td width="330" bgcolor="#CCCC00"><input name="cf" type="file" id="file"  onchange="loadFileAsText()" required="required" /></td>
      </tr>
	  
	  <tr>
        <td width="239" bgcolor="#99CCCC"><div align="left" class="style3 style7 style11 style13 style14 style15"><span class="style4 ">File Name :- </span></div></td>
        <td width="330" bgcolor="#CCCC00"><input name="fname" type="text" id="p8" size="50" /></td>
      </tr>
	  
      <tr>
		<td width="239" bgcolor="#99CCCC"><div align="left" class="style3 style7 style11 style13 style14 style15"><span class="style4 ">Content :- </span></div></td>
        <td bgcolor="#CCCC00"><span class="style13">
          <textarea name="ccont" id="textarea" cols="52" rows="15"></textarea>
        </span></td>
      </tr>
      
      <tr>
        <td bgcolor="#99CCCC"><div align="center"><span class="style10"><span class="style11"><span class="style12"><span class="style7"><span class="style11"><span class="style12"><span class="style13"><span class="style14"><span class="style15"></span></span></span></span></span></span></span></span></span></div></td>
        <td bgcolor="#CCCC00"><input type="submit" name="Submit" value="Upload" /></td>
      </tr>
    </table>
</form>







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
