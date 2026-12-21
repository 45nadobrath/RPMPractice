using System.Windows;
namespace Practice14
{
    public partial class SettingsWindow : Window
    {
        public SettingsWindow() { InitializeComponent(); }
        private void Ok(object sender, RoutedEventArgs e)
        {
            DialogResult = true;
        }
    }
}
