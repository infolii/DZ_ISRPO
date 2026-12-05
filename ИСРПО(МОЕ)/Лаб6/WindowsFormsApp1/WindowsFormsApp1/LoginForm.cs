using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace WindowsFormsApp1
{
    public partial class LoginForm : Form
    {
        public LoginForm()
            {
                InitializeComponent();
            }
        
        private void btnLogin_Click(object sender, EventArgs e)
        {
            var login = txtLogin.Text.Trim();
            var password = txtPassword.Text;

            if (string.IsNullOrWhiteSpace(login) || string.IsNullOrWhiteSpace(password))
            {
                lblStatus.Text = "Введите логин и пароль.";
                return;
            }

            try
            {
                using (var context = new TicketDBEntities())   // EF6
                {
                    var user = context.users.FirstOrDefault(u => u.login == login);

                    if (user == null)
                    {
                        lblStatus.Text = "Пользователь не найден.";
                        return;
                    }

                    if (!BCrypt.Net.BCrypt.Verify(password, user.password_hash))
                    {
                        lblStatus.Text = "Неверный пароль.";
                        return;
                    }

                    lblStatus.ForeColor = System.Drawing.Color.Green;
                    lblStatus.Text = $"Успешный вход: {user.full_name} ({user.role})";
                }
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Ошибка: " + ex.Message;
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {
            new RegisterForm().ShowDialog();
        }
    }
}
