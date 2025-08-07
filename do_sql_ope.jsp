<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>SQL Operations</title>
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
var na1=document.s.keyword.value;
if (na1=="")
{
alert("Please Enter Query");
document.s.keyword.focus();
return false;
}

}      
</script>


<style type="text/css">
<!--
.style1 {font-size: 50px}
.style6 {font-size: 25px; color: #FF6600; }
.style12 {font-size: 18px}
.style19 {font-family: "Times New Roman", Times, serif; font-size: 18px; }
.style27 {
	font-family: "Times New Roman", Times, serif;
	font-size: 15px;
	color: #FF0000;
}
.style38 {font-family: "Times New Roman", Times, serif}
.style39 {font-size: 15px}
.style40 {color: #0000FF}
.style41 {font-size: 20px}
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
          <p align="center" class="style6"><strong> Enter DBMS Query </strong></p>
		  <p align="center" class="style19"> (SQL Operetion can be Done Only on Your Files<br /> 
		  and By Default there is  "Where" Condition Written in the Query) </p>
		  <p>&nbsp;</p>




<%@ page import="java.util.*" %>
<%@page import="com.oreilly.servlet.*,java.sql.*,java.lang.*,java.text.SimpleDateFormat,java.util.*,java.io.*,javax.servlet.*,javax.servlet.http.*" %>
<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date" %>
<%@page
	import="java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page
	import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream"%>
<%@ page
	import="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page
	import="java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
<%
	String owner=(String)application.getAttribute("do");
	String acc_type=null;
%>
	
		<form action="do_sql_ope.jsp" method="post">
			
		    <div align="left">
			    <p>
			      <textarea rows="5%" cols="80%" name="query"></textarea>
		      </p>
			    <p>
			      <input type="submit" value="Execute" />
              </p>
		    </div>
		</form>
		</p>
	


<%
	String sql=request.getParameter("query");
	String q_type=null;
	if(sql!=null){
	
	%><table width="559" border="1" align="center"  cellpadding="0" cellspacing="0" >
  <%
	
	 String q_key=sql.toLowerCase().substring(0,2);
	 if(q_key.equalsIgnoreCase("in"))
	 {
	 	q_type="insert";
	 }
	 else if(q_key.equalsIgnoreCase("de"))
	 {
	 	q_type="delete";
	 }
	 else if(q_key.equalsIgnoreCase("se"))
	 {
	 	q_type="select";
	 }
	 else if(q_key.equalsIgnoreCase("up"))
	 {
	 	q_type="update";
	 }
		}
		    SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
			SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
			Date now = new Date();
			String strDate = sdfDate.format(now);
			String strTime = sdfTime.format(now);
			String dt=strDate+" "+strTime;
		
	try
	{
	    int x=0;
		ArrayList<String> colnames=new ArrayList<String>();
		if(sql!=null)
		{
			if(q_type.equalsIgnoreCase("select"))
			{
			
			  if(sql.contains("where"))
			  {
				
				int count=0;	
				ResultSet rs=null;
				Statement st=connection.createStatement();
				rs=st.executeQuery(sql+" and downer='"+owner+"'");
				if(rs!=null)
				{
					ResultSetMetaData rsmd=rs.getMetaData();
					int i=0;
					%>
						<tr bgcolor="#CCCCCC">
					<%
					while(i<4)
					{
						i++;
						%>	
						
						<td width="247" height="41" align="center" valign="middle" bgcolor="#999900" class="style20 style26 style38 style40 style41">
						<%=rsmd.getColumnName(i)%></td>
						
						<%
						colnames.add(rsmd.getColumnName(i));
					}
					%>
					<td width="308" height="41" align="center" valign="middle" bgcolor="#999900" class="style20 style26 style38 style40 style41"></td>
					</tr><%
					
					while(rs.next())
					{
						%><tr><%
						for(int j=0;j<4;j++)
						{
							if(j==7)
							{
							
							}
							else if(j==8)
							{
							
							}
							
							else
							{							
							%>
						  	<td align="center" width="247" height="48" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><span class="style25 style38 style39"><%=rs.getString(colnames.get(j))%></span></td>
							<%
							}
								
						}
						
						%>
						<td align="center" width="308" height="48" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><span class="style25 style38 style39"><a href="do_sql_ope2.jsp?id=<%=rs.getString(colnames.get(0))%>">View Details</a></span></td>
						</tr><%
					count=count+1;
					}
					
				}out.print(count+" row(s) returned");
				
				
				
				
				
				}
			  else
			  {
				
				int count=0;	
				ResultSet rs=null;
				Statement st=connection.createStatement();
				rs=st.executeQuery(sql+" where downer='"+owner+"'");
				if(rs!=null)
				{
					ResultSetMetaData rsmd=rs.getMetaData();
					int i=0;
					%>
						<tr bgcolor="#CCCCCC">
					<%
					while(i<4)
					{
						i++;
						%>	
						
						<td width="247" height="41" align="center" valign="middle" bgcolor="#999900" class="style20 style26 style38 style40 style41">
						<%=rsmd.getColumnName(i)%></td>
						
						<%
						colnames.add(rsmd.getColumnName(i));
					}
					%>
					<td width="308" height="41" align="center" valign="middle" bgcolor="#999900" class="style20 style26 style38 style40 style41"></td>
					</tr><%
					
					while(rs.next())
					{
						%><tr><%
						for(int j=0;j<4;j++)
						{
							if(j==7 || j==10)
							{
							
							}
							else if(j==8)
							{
							
							}
							
							else
							{							
							%>
              <td align="center" width="247" height="48" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><span class="style25 style38 style39"><%=rs.getString(colnames.get(j))%></span></td>					                            <%
							}	
						}
						%>
				  <td align="center" width="308" height="48" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><span class="style25 style38 style39"><a href="do_sql_ope2.jsp?id=<%=rs.getString(colnames.get(0))%>">View Details</a></span></td>
						</tr><%
					count=count+1;
					}
					
				}
				%><p class="style27"><%=count%> Row(s) Returned</p>
				<%
				//out.print(count+" row(s) returned");
				
				
				
				
				
				}
				
			}
			else if(q_type.equalsIgnoreCase("update"))
			{
				
				
				Statement st=connection.createStatement();
				   if(sql.contains("where"))
			       {
				     x=st.executeUpdate(sql+" and downer='"+owner+"'");
				   }
				   else
			       {
				     x=st.executeUpdate(sql+" where downer='"+owner+"'");
				   }	
				if(x>0)
				{
					%><p class="style27"><%=x%> Row(s) Updated</p>
				<%
					//out.print("<br> "+x+" row updated");
				
				}
		
			}
			else if(q_type.equalsIgnoreCase("delete"))
			{
				Statement st=connection.createStatement();
				   if(sql.contains("where"))
			       {
				     x=st.executeUpdate(sql+" and downer='"+owner+"'");
				   }
				   else
			       {
				     x=st.executeUpdate(sql+" where downer='"+owner+"'");
				   }
				if(x>0)
				{
					%><p class="style27"><%=x%> Row(s) Deleted</p>
				<%
					//out.print("<br> "+x+" row deleted");
				}
								
			}
			else if(q_type.equalsIgnoreCase("insert"))
			{
				Statement st=connection.createStatement();
				 x=st.executeUpdate(sql);
				if(x>0)
				{
					%><p class="style27"><%=x%> Row(s) Inserted</p>
				<%
					//out.print("<br>"+x + " row inserted");
				}
				
			}
		}
	}
		catch(Exception e)
	{
				String ip = request.getRemoteAddr();
				String host = request.getRemoteHost();
				String sql5="insert into attackers(att_name,query,dt,ip,host) values('"+owner+"','"+sql+"','"+dt+"','"+ip+"','"+host+"')";
				Statement st5=connection.createStatement();
				st5.executeUpdate(sql5);	
			    
			
			out.print(e);
	}
		%>
       </table>
    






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
