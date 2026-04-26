<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>

<html>
<head>
    <title>Product App</title>
    <style>
        body { font-family: Arial; margin: 30px; }
        input { margin: 5px; padding: 4px; }
        table { border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid black; padding: 8px 15px; }
        th { background-color: white; color: red; }
        .msg { color: green; font-weight: bold; }
        .box { border: 1px solid black; padding: 20px;
               display: inline-block; margin-right: 40px; }
    </style>
</head>
<body>

<!-- ✅ LINK TOP PE -->
<div>
    <a href="/">+ Add New Product</a>
</div>

<br>

<div style="display:flex; gap:40px;">

    <!-- TABLE -->
    <div>
        <table>
            <thead>
                <tr>
                    <th>S.No</th>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Quantity</th>
                </tr>
            </thead>

            <tbody>
                <c:forEach items="${products}" var="product" varStatus="status">

                    <!-- ✅ NULL FILTER -->
                    <c:if test="${product.name != null}">
                        <tr>
                            <td>${status.count}</td>
                            <td>${product.name}</td>
                            <td>${product.price}</td>
                            <td>${product.quantity}</td>
                        </tr>
                    </c:if>

                </c:forEach>
            </tbody>

        </table>
    </div>

</div>

</body>
</html>