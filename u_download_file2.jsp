<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Account Registration status</title>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"	pageEncoding="ISO-8859-1"%>
<%@page import="java.util.*"%>
<%@ include file="connect.jsp"%>
<%@ page import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream"%>
<%@ page import="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page	import="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
<%			       
									
					
try {
						
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="",s8,s9="",s10,s11,s12,s13;
	int i=0,j=1,k=1,count=0;
	
						String uname=(String)application.getAttribute("user");
						int id = Integer.parseInt(request.getParameter("id"));
						
						SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
						SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
						Date now = new Date();
						String strDate = sdfDate.format(now);
						String strTime = sdfTime.format(now);
						String dt = strDate + "   " + strTime;
						
						    String query="select * from data_contents where id="+id+" "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() ) 
			                {
				                 i=rs.getInt(1);
								s2=rs.getString(2);//
								s3=rs.getString(3);//
								s4=rs.getString(4);//name
								s5=rs.getString(5);
								s6=rs.getString(6);//add
								s7=rs.getString(7);//dob
								s8=rs.getString(8);
								s9=rs.getString(9);
								s10=rs.getString(10);
								s11=rs.getString(11);
								s12=rs.getString(12);//
						
			 			String query1="select * from down_req where user='"+uname+"' and dname='"+s4+"' "; 
						Statement st1=connection.createStatement();
						ResultSet rs1=st1.executeQuery(query1);
					    if ( rs1.next() )
					    {
					   		%> 
             <p class="style13">Already You Have Requested. </p>
			 <p class="style13">Wait For The Permission. </p>
             <%
							
							
				%>
                    <p align="left"><a href="u_download_file.jsp" class="style5 style14">Back</a></p>
                    <%
				
					   }
					   else
					   {
					   
                        PreparedStatement ps=connection.prepareStatement("insert into down_req(user,dname,doname,status) values(?,?,?,?)");
						ps.setString(1,uname);
						ps.setString(2,s4);
						ps.setString(3,s2);
						ps.setString(4,"Requested");
						
						int x=ps.executeUpdate();
						if(x>0)
						{
						
						  response.sendRedirect("u_download_file.jsp");
						}
			
					   }
					   
					   }
					   
					   
					   
					   
					   }
					catch (Exception e) 
					{
						out.println(e.getMessage());
					}
			%>
                    