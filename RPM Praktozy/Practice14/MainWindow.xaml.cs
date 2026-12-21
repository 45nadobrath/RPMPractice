using System.Windows;
namespace Practice14 {
    public partial class MainWindow : Window {
        public MainWindow() {
            InitializeComponent();
            Matrix.ItemsSource = new[] { new { A=5, B=1, C=9 }, new { A=4, B=2, C=6 }, new { A=3, B=3, C=1 } };
            Matrix.CurrentCellChanged += SelectCell;
        }
        private void SelectCell(object sender, System.EventArgs e) {
            if (Matrix.CurrentColumn != null)
                Cell.Text = $"Ячейка {Matrix.Items.IndexOf(Matrix.CurrentItem)+1}, {Matrix.CurrentColumn.DisplayIndex+1}";
        }
        private void Password(object sender, RoutedEventArgs e) {
            new PasswordWindow().ShowDialog();
        }
        private void Settings(object sender, RoutedEventArgs e) {
            new SettingsWindow().ShowDialog();
        }
        protected override void OnClosing(System.ComponentModel.CancelEventArgs e)
        { e.Cancel = new CloseWindow().ShowDialog() != true; }
        private void About(object sender, RoutedEventArgs e)
        { MessageBox.Show("Вариант 1\n№14. Столбцы по убыванию"); }
        private void ExitApp(object sender, RoutedEventArgs e) { Close(); }
    }
}
