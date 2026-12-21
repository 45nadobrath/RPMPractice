using System.Windows;

namespace Practice07
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
        }

        private void Demo_Click(object sender, RoutedEventArgs e)
        {
            Student student = new Student("Иван", "Иванов", 2);
            StudentFather father = new StudentFather("Пётр", "Петров", 3, 1);
            // Вызываем Clone и приводим результат к типу StudentFather.
            StudentFather copy = (StudentFather)father.Clone();
            textResult.Text = student.GetInfo() + "\n" + father.GetInfo() +
                "\nКопия: " + copy.GetInfo() +
                "\nСравнение фамилий: " + student.CompareTo(father);
        }

        private void About_Click(object sender, RoutedEventArgs e)
        {
            MessageBox.Show("Практическая работа 7, вариант 1\nИнтерфейсы, сравнение и клонирование\nРазработчик: студент группы ИС-31");
        }

        private void Exit_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
