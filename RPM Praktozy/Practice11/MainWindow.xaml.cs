using System.Text.RegularExpressions;
using System.Windows;

namespace Practice11
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
        }

        private void First_Click(object sender, RoutedEventArgs e)
        {
            string[] words = textBox1.Text.Split(' ');
            string result = "";
            for (int i = 0; i < words.Length; i++)
            {
                // Шаблон разрешает только буквы h, c или e между a и b.
                if (Regex.IsMatch(words[i], "^a[hce]b$"))
                    result = result + words[i] + " ";
            }
            textResult.Text = result;
        }

        private void Second_Click(object sender, RoutedEventArgs e)
        {
            string[] words = textBox2.Text.Split(' ');
            string result = "";
            for (int i = 0; i < words.Length; i++)
            {
                // Шаблон ищет буквы a по краям и любое количество цифр между ними.
                if (Regex.IsMatch(words[i], "^a\\d*a$"))
                    result = result + words[i] + " ";
            }
            textResult.Text = result;
        }

        private void About_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("Практическая работа 11, вариант 1\nРегулярные выражения\nРазработчик: студент группы ИС-31");
        }

        private void Exit_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
