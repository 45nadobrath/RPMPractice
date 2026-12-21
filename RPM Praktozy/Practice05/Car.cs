namespace Practice05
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

        public static bool operator >(Car a, Car b)
        {
            // Сравниваем оба параметра, учитывая возможное равенство одного из них.
            return a.Cylinders > b.Cylinders && a.Power > b.Power ||
                a.Cylinders == b.Cylinders && a.Power > b.Power ||
                a.Power == b.Power && a.Cylinders > b.Cylinders;
        }

        // Оператор < выполняет обратное сравнение через оператор >.
        public static bool operator <(Car a, Car b)
        {
            return b > a;
        }

        public static Car operator ++(Car a)
        {
            a.Power++;
            return a;
        }

        public string GetInfo()
        {
            return Brand + ": цилиндров " + Cylinders + ", мощность " + Power;
        }
    }
}
