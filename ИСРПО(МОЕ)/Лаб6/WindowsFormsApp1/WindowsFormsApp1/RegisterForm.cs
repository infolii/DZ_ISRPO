using System;
using System.Linq;
using System.Windows.Forms;

namespace WindowsFormsApp1
{
    public partial class RegisterForm : Form
    {
        public RegisterForm()
        {
            InitializeComponent();
        }

        private void btnSave_Click(object sender, EventArgs e)
        {
            var fullName = txtFullName.Text.Trim();
            var login = txtLogin.Text.Trim();
            var email = txtEmail.Text.Trim();
            var password = txtPassword.Text;
            var password2 = txtPassword2.Text;
            var department = txtDepartment.Text.Trim();

            // Валидация
            if (string.IsNullOrWhiteSpace(fullName) ||
                string.IsNullOrWhiteSpace(login) ||
                string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(password))
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Заполните все обязательные поля.";
                return;
            }

            if (password != password2)
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Пароли не совпадают.";
                return;
            }

            if (password.Length < 6)
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Пароль должен быть не короче 6 символов.";
                return;
            }

            try
            {
                using (var context = new TicketDBEntities())   // EF6; для EF Core — HelpDeskDbContext
                {
                    // Проверка уникальности логина / email
                    if (context.users.Any(u => u.login == login))
                    {
                        lblStatus.ForeColor = System.Drawing.Color.Red;
                        lblStatus.Text = "Пользователь с таким логином уже существует.";
                        return;
                    }

                    if (context.users.Any(u => u.email == email))
                    {
                        lblStatus.ForeColor = System.Drawing.Color.Red;
                        lblStatus.Text = "Пользователь с таким e-mail уже существует.";
                        return;
                    }

                    // Хеширование пароля
                    var hash = BCrypt.Net.BCrypt.HashPassword(password);

                    var newUser = new users
                    {
                        full_name = fullName,
                        login = login,
                        password_hash = hash,
                        role = "user",         
                        department = string.IsNullOrWhiteSpace(department) ? null : department,
                        email = email
                    };

                    context.users.Add(newUser);
                    context.SaveChanges();
                }

                lblStatus.ForeColor = System.Drawing.Color.Green;
                lblStatus.Text = "Регистрация успешна!";
                MessageBox.Show("Пользователь зарегистрирован.", "Готово",
                    MessageBoxButtons.OK, MessageBoxIcon.Information);

                // Закрыть форму через 1.5 сек (или сразу)
                this.Close();
            }
            catch (Exception ex)
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Ошибка: " + ex.Message;
            }
        }
    }
}