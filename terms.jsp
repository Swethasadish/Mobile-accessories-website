<%@ page import="javax.xml.parsers.*" %>
<%@ page import="org.w3c.dom.*" %>
<%@ page import="java.io.*" %>

<%
    // Load XML file
    File xmlFile = new File(application.getRealPath("/") + "terms.xml");

    DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
    DocumentBuilder builder = factory.newDocumentBuilder();
    Document doc = builder.parse(xmlFile);

    NodeList sections = doc.getElementsByTagName("section");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Terms & Conditions</title>
    <style>
        body {
            font-family: Segoe UI, sans-serif;
            background: #f4f6f9;
            padding: 30px;
        }
        h2 {
            text-align: center;
            color: #112d4e;
            margin-bottom: 30px;
        }
        .box {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
            margin-bottom: 20px;
        }
        .title {
            font-weight: 600;
            color: #3f72af;
            margin-bottom: 8px;
        }
        .desc {
            color: #333;
            font-size: 14px;
            line-height: 1.6;
            white-space: pre-line;
        }
    </style>
</head>

<body>

<h2>Terms & Conditions</h2>

<%
    for(int i = 0; i < sections.getLength(); i++) {
        Element section = (Element) sections.item(i);

        String title = section.getElementsByTagName("title").item(0).getTextContent();
        String desc  = section.getElementsByTagName("description").item(0).getTextContent();
%>

    <div class="box">
        <div class="title"><%= title %></div>
        <div class="desc"><%= desc %></div>
    </div>

<%
    }
%>

</body>
</html>