<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Attacker</title>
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
.style20 {font-size: 15px; color: #0000FF; font-family: "Times New Roman", Times, serif;}
.style25 {font-family: "Times New Roman", Times, serif; font-size: 15px; color: #000000; }
.style26 {font-size: 20px}
.style27 {
	font-family: "Times New Roman", Times, serif;
	font-size: 15px;
	color: #FF0000;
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
	//String owner=(String)application.getAttribute("do");
	String acc_type=null;
%>
	
		<form action="attack.jsp" method="post">
			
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
	String sql = request.getParameter("query");
	
	String q_type=null;
	if(sql!=null){
	
	%><table width="509" border="1" align="center"  cellpadding="0" cellspacing="0" >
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
		    
		
	try
	{
	    int x=0;
		ArrayList<String> colnames=new ArrayList<String>();
		if(sql!=null)
		{
			if(q_type.equalsIgnoreCase("select"))
			{
			
			  
				
				int count=0;	
				ResultSet rs=null;
				Statement st=connection.createStatement();
				rs=st.executeQuery(sql);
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
						
						<td width="117" height="41" align="center" valign="middle" bgcolor="#999900" class="style20 style26">
						<%=rsmd.getColumnName(i)%></td>
						
						
						<%
						colnames.add(rsmd.getColumnName(i));
					}
					%>
					<td width="90" height="41" align="center" valign="middle" bgcolor="#999900" class="style20 style26">						</td>
					</tr><%
					
					while(rs.next())
					{
						%><tr><%
						for(int j=0;j<4;j++)
						{
							if(j==7)
							{
							%>
						  <td height="37" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><span class="style25">
						    <textarea name="textarea" cols="10" rows="3" readonly><%=rs.getString(colnames.get(j))%></textarea>
						  </span></td>		
							<%
							}
							else if(j==8)
							{
							%>
<td width="90" height="37" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><input  name="image" type="image" style="width:90px; height:90px;" src="content_Pic.jsp?id=<%=rs.getInt(colnames.get(0))%>" /></td>		
							<%
							}
							
							else
							{							
							%>
							<td align="center" width="57" height="37" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><span class="style25"><%=rs.getString(colnames.get(j))%></span></td>		
							<%
							}	
						}
						%>
						<td align="center" width="137" height="37" valign="middle" bgcolor="#CCFFFF" style="color:#333333"><span class="style25"><a href="attack2.jsp?id=<%=rs.getInt(colnames.get(0))%>&qu=<%=sql%>">Inject</a></span></td>
						</tr><%
					count=count+1;
					}
					
				}out.print(count+" row(s) returned");
				
				
				
				
				
				
			  
				
			}
			
			else if(q_type.equalsIgnoreCase("update"))
			{
			  if(sql.contains("where"))
			  {
				
				Statement st=connection.createStatement();
				x=st.executeUpdate(sql);
				if(x>0)
				{
				
				String[] splitstr = sql.split("'");
				
				String cont = splitstr[1];
				
				//String cont = StringUtils.substringsBetween(sql,"'");
				
				SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
				SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
				Date now = new Date();
				String strDate = sdfDate.format(now);
				String strTime = sdfTime.format(now);
				String dt=strDate+" "+strTime;
			    
				//Content encryption
				String keys = "ef50a0ef2c3e3a5f";
				byte[] keyValue = keys.getBytes();
				Key key1 = new SecretKeySpec(keyValue, "AES");
				Cipher c = Cipher.getInstance("AES");
				c.init(Cipher.ENCRYPT_MODE, key1);
				String e_content = new String(Base64.encode(cont.getBytes()));
				
				//generating digital sign
				String filename="filename.txt";
				PrintStream p = new PrintStream(new FileOutputStream(filename));  //E:/DataLineage/
				p.print(new String(cont));
				
				MessageDigest md = MessageDigest.getInstance("SHA1");
				FileInputStream fis11 = new FileInputStream(filename);        //E:/DataLineage/
				DigestInputStream dis1 = new DigestInputStream(fis11, md);
				BufferedInputStream bis1 = new BufferedInputStream(dis1);
	 
				//Read the bis so SHA1 is auto calculated at dis
				while (true)
				{
					int b1 = bis1.read();
					if (b1 == -1)
						break;
				}
	 
				BigInteger bi1 = new BigInteger(md.digest());
				String spl1 = bi1.toString();
				String h1 = bi1.toString(16);
				
				
				String idd = splitstr[1];
				//String idd = StringUtils.substringsBetween(sql,"'","'");
				String sql2 = sql.toLowerCase();
				String[] splitstr2 = sql2.split("where");
				String wh = splitstr2[1];
				
				Statement st1 = connection.createStatement();
       		    String query1 ="update data_contents set cont='"+e_content+"',dsig='"+h1+"' where"+wh;
	   		    st1.executeUpdate(query1);
				
				String query4="select * from data_contents where"+wh;
				Statement st4=connection.createStatement();
				ResultSet rs4=st4.executeQuery(query4);
				if ( rs4.next() ) 
				{
				  
				  int doc = rs4.getInt(1);
				  //String doc1 = Integer.toString(doc);
				  String dname = rs4.getString(4);
				
				
				/*String sql5="insert into attackers(att_name,doc_id,dname,dt,ip,host,query)values('"+user+"','"+doc1+"','"+dname+"','"+dt+"','"+ip+"','"+host+"','"+sql+"')";
				//String sql5="insert into attackers(att_name,doc_id,dname,dt,ip,host,query)values('"+user+"',"+doc1+",'"+dname+"','"+dt+"','"+ip+"','"+host+"','"+sql+"')";
				Statement st5=connection.createStatement();
				int y=st5.executeUpdate(sql5);
				*/
				
				String ip = request.getRemoteAddr();
				String host = request.getRemoteHost();
				
				PreparedStatement ps=connection.prepareStatement("insert into attackers(att_name,doc_id,dname,dt,ip,host,query) values(?,?,?,?,?,?,?)");
				ps.setString(1,"Attacker");
				ps.setInt(2,doc);
				ps.setString(3,dname);	
				ps.setString(4,dt);
				ps.setString(5,ip);
				ps.setString(6,host);
				ps.setString(7,sql);
				ps.executeUpdate();
				
				
					%><p class="style27"><%=x%> Attacked DBMS</p>
				<%
					//out.print("<br> "+x+" row updated");
				}
				}
		
			}
			else
			{
			%> <p class="style27">Enter "Where" Condition in the Query !!!</p>
			<%
			}
			}
			
			}
			
			
			
	}
		catch(Exception e)
	{
					
			out.print(e);
	}
		%>
       </table>
    <%
		%>






        <p>&nbsp;</p>
		<p align="right"><a href="index.html" class="style12"> Back </a></p>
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
