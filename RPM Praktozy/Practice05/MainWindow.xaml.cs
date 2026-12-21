using System.Windows;

namespace Practice05
{
    public partial class MainWindow : Window
    {
        Car car1 = new Car();
        Car car2 = new Car();

        public MainWindow()
        {
            InitializeComponent();
        }

        private void ReadCars()
        {
            car1.SetParams(textBoxBrand1.Text, int.Parse(textBoxCylinders1.Text), int.Parse(textBoxPower1.Text));
            car2.SetParams(textBoxBrand2.Text, int.Parse(textBoxCylinders2.Text), int.Parse(textBoxPower2.Text));
        }

        private void Compare_Click(object sender, RoutedEventArgs e)
        {
            ReadCars();
            if (car1 > car2)
                textResult.Text = "Первая машина круче";
            else if (car1 < car2)
                textResult.Text = "Вторая машина круче";
            else
                textResult.Text = "Машины одинаковые";
        }

        private void Increment_Click(object sender, RoutedEventArgs e)
        {
            ReadCars();
            car1++;
            textResult.Text = car1.GetInfo();
        }

        private void About_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("Практическая работа 5, вариант 1\nОперации класса Car\nРазработчик: студент группы ИС-31");
        }

        private void Exit_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
