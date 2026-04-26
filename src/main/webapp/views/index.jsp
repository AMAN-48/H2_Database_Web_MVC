<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<html>
<head>
    <title>Product App</title>
    <style>
        body { font-family: Arial; margin: 30px; }
        input { margin: 5px; padding: 4px; }
        table { border-collapse: collapse; margin-t op: 20px; }
        th, td { border: 1px solid black; padding: 8px 15px; }
        th { background-color: white; color: red; }
        .msg { color: green; font-weight: bold; }
        .box { border: 1px solid black; padding: 20px;
               display: inline-block; margin-right: 40px; }
    </style>
</head>
<body>

<div style="display:flex; gap:40px;">

    <!-- LEFT: FORM -->
    <div class="box">
     <span class="msg">${msg}</span>
        <form:form action="/save" method="post" modelAttribute="product">
            <table>
                <tr>
                    <td>Name :</td>
                    <td><form:input path="name"/></td>
                </tr>
                <tr>
                    <td>Price :</td>
                    <td><form:input path="price"/></td>
                </tr>
                <tr>
                    <td>Quantity :</td>
                    <td><form:input path="quantity"/></td>
                </tr>
                <tr>
                    <td colspan="2">
                        <input type="submit" value="Save"/>
                    </td>
                </tr>
            </table>
        </form:form>
        <a href="products">view products</a>

    </div>



</div>

</body>
</html>