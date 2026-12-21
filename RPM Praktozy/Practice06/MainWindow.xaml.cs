using System.Windows;

namespace Practice06
{
    public partial class MainWindow : Window
    {
        Lorry lorry = new Lorry();

        public MainWindow()
        {
            InitializeComponent();
        }

        private void Create_Click(object sender, RoutedEventArgs e)
        {
            lorry.SetParams(textBoxBrand.Text, int.Parse(textBoxCylinders.Text),
                int.Parse(textBoxPower.Text), int.Parse(textBoxCapacity.Text));
            textResult.Text = lorry.GetLorryInfo();
        }

        private void Brand_Click(object sender, RoutedEventArgs e)
        {
            // Используем метод ChangeBrand, унаследованный от класса Car.
            lorry.ChangeBrand(textBoxBrand.Text);
            textResult.Text = lorry.GetLorryInfo();
        }

        private void Capacity_Click(object sender, RoutedEventArgs e)
        {
            lorry.ChangeCapacity(int.Parse(textBoxCapacity.Text));
            textResult.Text = lorry.GetLorryInfo();
        }

        private void About_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("Практическая работа 6, вариант 1\nНаследование Car и Lorry\nРазработчик: студент группы ИС-31");
        }

        private void Exit_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
