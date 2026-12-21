namespace Practice06
{
    // Lorry наследует свойства и методы базового класса Car.
    class Lorry : Car
    {
        public int Capacity { get; set; }

        public void SetParams(string brand, int cylinders, int power, int capacity)
        {
            // Вызываем метод базового класса для установки первых трёх свойств.
            SetParams(brand, cylinders, power);
            Capacity = capacity;
        }

        public void ChangeCapacity(int capacity)
        {
            Capacity = capacity;
        }

        // Добавляем грузоподъёмность к информации базового класса.
        public string GetLorryInfo()
        {
            return GetInfo() + ", грузоподъёмность: " + Capacity;
        }
    }
}
