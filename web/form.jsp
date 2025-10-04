<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Form</title>
  </head>
  <body>
    <h2>Add Student</h2>
    <form action="student" method="post">
      ID: <input type="text" name="id"><br/>
      Name: <input type="text" name="name"><br/>
      GPA: <input type="text" name="gpa"><br/>
      <input type="submit" value="Send">
    </form>

    <hr/>
    <jsp:include page="list.jsp"/>
  </body>
</html>

