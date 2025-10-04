<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*,ex5.StudentTable,ex5.Student,java.math.RoundingMode"%>
<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Student List</title>
  </head>
  <body>
    <h3>Student List</h3>
    <%
      List<Student> list = StudentTable.findAllStudents();
      if (list == null || list.isEmpty()) {
    %>
      <p>No data.</p>
    <%
      } else {
    %>
      <table border="1" cellpadding="4">
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>GPA</th>
        </tr>
        <%
          for (Student s : list) {
            String gpaText = (s.getGpa() == null) ? "" :
              s.getGpa().setScale(2, RoundingMode.HALF_UP).toString();
        %>
        <tr>
          <td><%= s.getStudentid() %></td>
          <td><%= s.getStudentname() %></td>
          <td><%= gpaText %></td>
        </tr>
        <% } %>
      </table>
    <%
      }
    %>
  </body>
</html>
