using System.Windows;

namespace Practice04
{
    public partial class MainWindow : Window
    {
        Car car = new Car();

        public MainWindow()
        {
            InitializeComponent();
        }

        private void Create_Click(object sender, RoutedEventArgs e)
        {
            int cylinders = int.Parse(textBoxCylinders.Text);
            int power = int.Parse(textBoxPower.Text);
            car.SetParams(textBoxBrand.Text, cylinders, power);
            textResult.Text = car.GetInfo();
        }

        private void ChangeBrand_Click(object sender, RoutedEventArgs e)
        {
            car.SetParams(textBoxBrand.Text);
            textResult.Text = car.GetInfo();
        }

        private void About_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("Практическая работа 4, вариант 1\nКласс Car\nРазработчик: студент группы ИС-31");
        }

        private void Exit_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
