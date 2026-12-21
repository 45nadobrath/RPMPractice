namespace Practice06
{
    // Базовый класс хранит общие параметры любого автомобиля.
    class Car
    {
        public string Brand { get; set; } = "";
        public int Cylinders { get; set; }
        public int Power { get; set; }

        public void SetParams(string brand, int cylinders, int power)
        {
            Brand = brand;
            Cylinders = cylinders;
            Power = power;
        }

        public void ChangeBrand(string brand)
        {
            Brand = brand;
        }

        public string GetInfo()
        {
            return Brand + ", цилиндров: " + Cylinders + ", мощность: " + Power;
        }
    }
}
