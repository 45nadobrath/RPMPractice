using System.Windows;
namespace Practice14
{
    public partial class CloseWindow : Window
    {
        public CloseWindow() { InitializeComponent(); }
        private void Ok(object sender, RoutedEventArgs e)
        {
            DialogResult = true;
        }
    }
}
