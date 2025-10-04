<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Success</title>
  </head>
  <body>

    <p>
      <strong>ID: ${student.studentid}</strong><br/>
      <strong>Name: ${student.studentname}</strong><br/>
      <strong>GPA: ${student.gpa}</strong><br/>
      <strong>is added</strong>
    </p>

    <p>
      <a href="${pageContext.request.contextPath}/form.jsp">Add Another Student</a>
    </p>

    <hr/>
    <jsp:include page="list.jsp"/>
  </body>
</html>
