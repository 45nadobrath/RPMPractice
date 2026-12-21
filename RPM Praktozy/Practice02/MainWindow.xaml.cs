using System.Windows;
namespace Practice02 {
    public partial class MainWindow : Window {
        public MainWindow() { InitializeComponent(); }
        private void Calculate(object sender, RoutedEventArgs e) {
            string[] rows = Matrix.Text.Trim().Split('\n');
            Result.Text = "0";
            for (int i = 0; i < rows.Length; i++)
            {
                int plus = 0, minus = 0;
                foreach (string s in rows[i].Trim().Split(' ')) {
                    int x;
                    if (!int.TryParse(s, out x)) { Result.Text = "Ошибка ввода"; return; }
                    if (x > 0) plus++;
                    if (x < 0) minus++;
                }
                if (plus == minus) { Result.Text = (i + 1).ToString(); return; }
            }
        }
        private void About(object sender, RoutedEventArgs e)
        { MessageBox.Show("Вариант 1\n№2. Первая строка с равным числом плюсов и минусов"); }
        private void ExitApp(object sender, RoutedEventArgs e) { Close(); }
    }
}
