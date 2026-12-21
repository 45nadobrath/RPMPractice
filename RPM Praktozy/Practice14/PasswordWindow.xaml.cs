using System.Windows;
namespace Practice14
{
    public partial class PasswordWindow : Window
    {
        public PasswordWindow() { InitializeComponent(); }
        private void Ok(object sender, RoutedEventArgs e)
        {
            DialogResult = true;
        }
    }
}
