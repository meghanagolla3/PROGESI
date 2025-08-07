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
<%@ include file="connect.jsp"%>
<%
  		
   	try {
		   
			
			//String id=request.getParameter("id");
			int id = Integer.parseInt(request.getParameter("id"));
			String s1="";
			String h1="";
	        String filename="filename.txt";

			
			                String query="select cont from data_contents where id="+id+" ";
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() ) 
			                {
							  s1=rs.getString(1);//name
							  
							  String keys="";
							  keys="q2e34rrfgfgfgg2a";
      			              byte[] keyValue = keys.getBytes();
							  Key key = new SecretKeySpec(keyValue, "AES");
							  Cipher c = Cipher.getInstance("AES");
							  c.init(Cipher.ENCRYPT_MODE, key);
				
							  String decs1 = new String(Base64.encode(s1.getBytes()));
							  
			//generating MAC based on content decs1
			PrintStream p = new PrintStream(new FileOutputStream(filename));
			p.print(new String(decs1));
			
			MessageDigest md = MessageDigest.getInstance("SHA1");
			FileInputStream fis11 = new FileInputStream(filename);
			DigestInputStream dis1 = new DigestInputStream(fis11, md);
			BufferedInputStream bis1 = new BufferedInputStream(dis1);
 
			//Read the bis so SHA1 is auto calculated at dis
			while (true) {
				          int b1 = bis1.read();
				          if (b1 == -1)
					      break;
			             }
 
			BigInteger bi1 = new BigInteger(md.digest());
			String spl1 = bi1.toString();
			h1 = bi1.toString(16);
			
			
			
       		Statement st1 = connection.createStatement();
       		String query1 ="update data_contents set dsig='"+h1+"' where id="+id+" ";
	   		st1.executeUpdate (query1);
			
			Statement st2 = connection.createStatement();
       		String query2 ="update data_backup_files set dsig='"+h1+"' where id="+id+" ";
	   		st1.executeUpdate (query2);
			

%>
<p> Succesfully Generated Digital Signature Based On File Content.</p>
<p><a href="sg_all_data_contents1.jsp?id=<%=id%>"> Back </a></p>
<%



			                }

			connection.close();
       	}
      	catch(Exception e)
     	{
			out.println(e.getMessage());
   		}
   		
	%>
