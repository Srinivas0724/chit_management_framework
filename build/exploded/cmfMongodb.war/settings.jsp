<%@ page session="true" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("loginPage.jsp"); // Redirect if not logged in
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Settings - Chits Governance</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('Bg_image/CMF_bg_image.png') no-repeat center center/cover;
            margin: 0;
            padding: 0;
            color: #333;
        }

        .container {
            background: rgba(255, 255, 255, 0.9);
            max-width: 700px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #1ABC9C;
            font-size: 24px;
        }

        .settings-section {
            margin-bottom: 30px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 12px;
        }

        input, select {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        .btn {
            background: #1ABC9C;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            margin-top: 20px;
            transition: 0.3s;
            width: 100%;
        }

        .btn:hover {
            background: #16A085;
            transform: scale(1.03);
        }

        .icon-title {
            font-size: 18px;
            margin-bottom: 12px;
            color: #34495E;
        }

        .icon-title i {
            margin-right: 8px;
            color: #1ABC9C;
        }

        .section-divider {
            border-top: 1px solid #ccc;
            margin: 30px 0;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            color: #666;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2><i class="fas fa-cog"></i> Settings</h2>

    <!-- Profile Section -->
    <div class="settings-section">
        <div class="icon-title"><i class="fas fa-user"></i> Update Profile</div>
        <form action="updateProfile.jsp" method="post">
            <label for="email">Email</label>
            <input type="email" name="email" placeholder="your@email.com" required>

            <label for="phone">Phone Number</label>
            <input type="tel" name="phone" pattern="[0-9]{10}" required>

            <button type="submit" class="btn">Save Profile</button>
        </form>
    </div>

    <div class="section-divider"></div>

    <!-- Password Section -->
    <div class="settings-section">
        <div class="icon-title"><i class="fas fa-lock"></i> Change Password</div>
        <form action="changePassword.jsp" method="post">
            <label for="oldPassword">New Password</label>
            <input type="password" name="oldPassword" required>

            <label for="newPassword">Old Password</label>
            <input type="password" name="newPassword" required>

            <label for="confirmPassword">OTP</label>
            <input type="password" name="confirmPassword" required>

            <button type="submit" class="btn">Update Password</button>
        </form>
    </div>

    <div class="section-divider"></div>

    <!-- Preferences Section -->
    <div class="settings-section">
        <div class="icon-title"><i class="fas fa-paint-brush"></i> Preferences</div>
        <form action="updatePreferences.jsp" method="post">
            <label for="theme">Theme</label>
            <select name="theme">
                <option value="light">Light</option>
                <option value="dark">Dark</option>
            </select>

            <button type="submit" class="btn">Save Preferences</button>
        </form>
    </div>
</div>

<div class="footer">
    <p>&copy; 2025 Chits Governance Framework | All Rights Reserved</p>
</div>

</body>
</html>
