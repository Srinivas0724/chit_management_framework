<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bank Transaction</title>
    <style>
        body {
           display: flex;
           height: 100vh;
           background:url('Bg_image/CMF_bg_image.png') no-repeat center center / cover;
           color: #333;
           margin: 0;
           padding: 0;
        }

        .container {
            max-width: 500px;
            background-color: #fff;
            margin: 60px auto;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #555;
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 12px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 8px;
            box-sizing: border-box;
            font-size: 15px;
            background-color: #fafafa;
        }

        input[type="submit"] {
            background-color: #007bff;
            color: white;
            padding: 12px;
            margin-top: 25px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            width: 100%;
            transition: background 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }

        .note {
            font-size: 12px;
            color: #888;
            margin-top: 5px;
        }

        @media (max-width: 600px) {
            .container {
                padding: 20px;
                margin: 20px;
            }
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Enter Bank Transaction Details</h2>
        <form action="processTransaction.jsp" method="post">
            <label for="accountHolder">Account Holder Name</label>
            <input type="text" id="accountHolder" name="accountHolder" placeholder="e.g., John Doe" required>

            <label for="bankName">Bank Name</label>
            <input type="text" id="bankName" name="bankName" placeholder="e.g., State Bank of India" required>

            <label for="accountNumber">Account Number</label>
            <input type="text" id="accountNumber" name="accountNumber" pattern="\\d{10,18}" title="Enter 10 to 18 digit account number" placeholder="e.g., 123456789012" required>
            <div class="note">Must be 10 to 18 digits.</div>

            <label for="ifscCode">IFSC Code</label>
            <input type="text" id="ifscCode" name="ifscCode" pattern="[A-Z]{4}0[A-Z0-9]{6}" title="Enter a valid IFSC code" placeholder="e.g., SBIN0001234" required>
            <div class="note">Format: 4 letters, 0, then 6 digits/letters.</div>

            <label for="amount">Amount (₹)</label>
            <input type="number" id="amount" name="amount" min="1" placeholder="e.g., 5000" required>

            <input type="submit" value="Submit Transaction">
        </form>
    </div>

</body>
</html>
