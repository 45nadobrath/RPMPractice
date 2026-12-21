using System.Windows;
namespace Practice15 {
    public partial class MainWindow : Window {
        public MainWindow() { InitializeComponent(); }
        private void About(object sender, RoutedEventArgs e)
        { MessageBox.Show("Вариант 1\n№15. Проверка ввода"); }
        private void ExitApp(object sender, RoutedEventArgs e) { Close(); }
    }
}
