namespace Practice04
{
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

        public void SetParams(string brand)
        {
            Brand = brand;
        }

        public string GetInfo()
        {
            return "Марка: " + Brand + "; цилиндров: " + Cylinders + "; мощность: " + Power;
        }
    }
}
