<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Error</title>
  </head>
  <body>
    <h2>Error: ${errorMsg}</h2>

    <p>
      <a href="${pageContext.request.contextPath}/form.jsp">Back to Add Student</a>
    </p>

    <hr/>
    <jsp:include page="list.jsp"/>
  </body>
</html>



