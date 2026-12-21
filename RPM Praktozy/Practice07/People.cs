namespace Practice07
{
    // Интерфейс задаёт общие свойства и методы для классов людей.
    interface IHuman
    {
        string LastName { get; }
        string GetInfo();
    }

    // Student реализует интерфейс человека, сравнение и клонирование.
    class Student : IHuman, IComparable, ICloneable
    {
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public int Course { get; set; }

        public Student(string firstName, string lastName, int course)
        {
            FirstName = firstName;
            LastName = lastName;
            Course = course;
        }

        // Виртуальный метод формирует информацию о студенте.
        public virtual string GetInfo()
        {
            return "Студент: " + FirstName + " " + LastName + ", курс " + Course;
        }

        // CompareTo сравнивает двух студентов по фамилии.
        public int CompareTo(object obj)
        {
            Student other = (Student)obj;
            return string.Compare(LastName, other.LastName);
        }

        // Clone создаёт копию текущего объекта.
        public object Clone()
        {
            return MemberwiseClone();
        }
    }

    // StudentFather наследует данные студента и добавляет количество детей.
    class StudentFather : Student
    {
        public int Children { get; set; }

        // Конструктор передаёт общие данные в конструктор базового класса.
        public StudentFather(string firstName, string lastName, int course, int children)
            : base(firstName, lastName, course)
        {
            Children = children;
        }

        // Переопределённый метод дополняет информацию о студенте.
        public override string GetInfo()
        {
            return base.GetInfo() + ", детей: " + Children;
        }
    }
}
