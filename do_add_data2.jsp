<title>Upload Status</title>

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
					ArrayList list = new ArrayList();
					ServletContext context = getServletContext();
					String dirName =context.getRealPath("Gallery\\");
					String paramname=null;
					String file=null;
					String a=null,b=null,d=null,image=null;
					String ee[]=null;
					String checkBok=" ";
					int ff=0,n = 0,n1 = 0,i2=0,id=1;
					String bin = "";
					String uname=null;     
        			String pass=null;
					String age=null;
					String email=null;
					String mno=null;
					String addr=null;
					String dob=null;
				    String location=null;
					String status="Waiting";
					String gender=null;
					String pincode=null;
					
					String p1=null,p2=null,p3=null,p4=null,p5=null,p6=null,p8=null,p9=null,p10=null;
					String keys = "";
				
					FileInputStream fs=null;
					File file1 = null;	
					
					try {
					
						MultipartRequest multi = new MultipartRequest(request, dirName,	10 * 1024 * 1024); // 10MB
						Enumeration params = multi.getParameterNames();
						while (params.hasMoreElements()) 
						{
							paramname = (String) params.nextElement();
							
							if(paramname.equalsIgnoreCase("ccat"))
							{
								p1=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("cname"))
							{
								p2=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("cpub"))
							{
								p3=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("ccreat"))
							{
								p4=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("fname"))
							{
								p5=multi.getParameter(paramname);
							}
							if(paramname.equalsIgnoreCase("ccont"))
							{
								p6=multi.getParameter(paramname);
							} 
							
						}
						int f = 0;
						Enumeration files = multi.getFileNames();	
						while (files.hasMoreElements()) 
						{
							paramname = (String) files.nextElement();
							
							
							if(paramname != null)
							{
								f = 1;
								image = multi.getFilesystemName(paramname);
								String fPath = context.getRealPath("Gallery\\"+image);
								file1 = new File(fPath);
								fs = new FileInputStream(file1);
								list.add(fs);
							
								String ss=fPath;
								FileInputStream fis = new FileInputStream(ss);
								StringBuffer sb1=new StringBuffer();
								int i = 0;
								while ((i = fis.read()) != -1) {
									if (i != -1) {
										//System.out.println(i);
										String hex = Integer.toHexString(i);
										// session.put("hex",hex);
										sb1.append(hex);
										// sb1.append(",");
									
										String binFragment = "";
										int iHex;
			 
										for(int i1= 0; i1 < hex.length(); i1++){
											iHex = Integer.parseInt(""+hex.charAt(i1),16);
											binFragment = Integer.toBinaryString(iHex);
			
											while(binFragment.length() < 4){
												binFragment = "0" + binFragment;
											}
											bin += binFragment;
											//System.out.print(bin);
										}
									}	
								}
							}		
						}
						FileInputStream fs1 = null;
						//name=dirName+"\\Gallery\\"+image;
						int lyke=0;
						//String as="0";
						//image = image.replace(".", "_b.");
			 								
				keys="q2e34rrfgfgfgg2a";
      			byte[] keyValue = keys.getBytes();
      			Key key = new SecretKeySpec(keyValue, "AES");
      			Cipher c = Cipher.getInstance("AES");
      			c.init(Cipher.ENCRYPT_MODE, key);
				
				
				String encp6 = new String(Base64.encode(p6.getBytes()));
				
				
				SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
				SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
				Date now = new Date();
				String strDate = sdfDate.format(now);
				String strTime = sdfTime.format(now);
				String dt = strDate + "   " + strTime;
				
					
		   String query="select * from data_contents where dname='"+p2+"' "; 
           Statement st=connection.createStatement();
           ResultSet rs=st.executeQuery(query);
	       if ( rs.next() )
	       {
		    out.println("Data Content Name Already Exist");
		   }
		   else
		   {
		    String user2 = (String)application.getAttribute("do");
			String user = user2.toLowerCase();
			
		   PreparedStatement ps=connection.prepareStatement("insert into data_contents(downer,dcat,dname,dpub,dcreat,fname,cont,image,dt,dsig,rank) values(?,?,?,?,?,?,?,?,?,?,?)");
						ps.setString(1,user);
						ps.setString(2,p1);
						ps.setString(3,p2);
						ps.setString(4,p3);	
						ps.setString(5,p4);
						ps.setString(6,p5);
						ps.setString(7,encp6);
						ps.setBinaryStream(8, (InputStream)fs, (int)(file1.length()));	
						ps.setString(9,dt);
						ps.setString(10,"Not Generated");
						ps.setString(11,"0");

						
						if(f == 0)
							ps.setObject(10,null);
						else if(f == 13)
						{
							fs1 = (FileInputStream)list.get(0);
							ps.setBinaryStream(10,fs1,fs1.available());
						}
					   
						
						int x=ps.executeUpdate();
						if(x>0){
						
PreparedStatement ps2=connection.prepareStatement("insert into data_backup_files select * from data_contents where (downer='"+user+"' and dname='"+p2+"') ");
ps2.executeUpdate();
						
								out.println("Successfully Uploaded Data Content");							
							
					            }
		   }
		  
		   
		   
					
					
%>
<p><a href="do_add_data.jsp">Back</a></p>
<%
						
						
						
						
						
} 
catch (Exception e) 
{
out.println(e.getMessage());
e.printStackTrace();
}
%>
