using System.Windows;

namespace Practice01
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
        }

        private void Calculate_Click(object sender, RoutedEventArgs e)
        {
            // Разделяем введённую строку на отдельные числа по пробелам.
            string[] text = textBoxNumbers.Text.Split(' ');
            int[] mas = new int[text.Length];
            int sum = 0;
            for (int i = 0; i < mas.Length; i++)
            {
                mas[i] = int.Parse(text[i]);
                if (mas[i] > 5)
                    sum = sum + mas[i];
            }
            textResult.Text = "Сумма: " + sum;
        }
    }
}
