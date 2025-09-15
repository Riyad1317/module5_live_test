// Problem 1: Student class
class Student {
  String name;
  int roll;

  // Constructor
  Student(this.name, this.roll);

  // Method to display student info
  void displayInfo() {
    print("Student Name: $name");
    print("Student Roll: $roll");
  }
}

// Problem 2: Inheritance (Person -> Teacher)
class Person {
  String name;

  // Constructor
  Person(this.name);
}

class Teacher extends Person {
  String subject;

  // Constructor with super keyword to initialize parent class
  Teacher(String name, this.subject) : super(name);

  void displayTeacherInfo() {
    print("Teacher Name: $name");
    print("Subject: $subject");
  }
}

// Problem 3: Abstraction with Shape
abstract class Shape {
  double? _area;

  // Abstract method
  void area();

  // Setter for area
  void setArea(double a) {
    _area = a;
  }

  // Getter for area
  double getArea() {
    return _area ?? 0.0;
  }
}

// Circle subclass of Shape
class Circle extends Shape {
  double radius;

  Circle(this.radius);

  // Implement area() method
  @override
  void area() {
    double calculatedArea = 3.1416 * radius * radius;
    setArea(calculatedArea);
  }
}

void main() {
  // Problem 1: Test Student class
  Student s1 = Student("Alice", 101);
  s1.displayInfo();

  print("\n");

  // Problem 2: Test Teacher class
  Teacher t1 = Teacher("Mr. Smith", "Mathematics");
  t1.displayTeacherInfo();

  print("\n");

  // Problem 3: Test Circle and abstraction
  Circle c1 = Circle(5.0);
  c1.area(); // calculate and set area
  print("Circle Area: ${c1.getArea()}");
}
