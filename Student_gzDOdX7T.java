public class Student {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 默认构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄合理性检查
            this.age = age;
        } else {
            System.out.println("Invalid age: " + age);
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA合理性检查
            this.gpa = gpa;
        } else {
            System.out.println("Invalid GPA: " + gpa + ". GPA should be between 0.0 and 4.0");
        }
    }

    // 自定义方法
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
    }

    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }

    public int yearsUntilGraduation(int currentYear, int入学Year) {
        // 假设标准本科学制为4年
        return (入学Year + 4) - currentYear;
    }

    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "S001", "计算机科学", 3.8);
        Student student2 = new Student();

        // 显示学生信息
        student1.displayInfo();
        System.out.println();

        // 测试getter和setter方法
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("S002");
        student2.setMajor("数学");
        student2.setGpa(3.2);

        System.out.println("Student 2 Info: " + student2.toString());
        System.out.println("Is " + student1.getName() + " an honor student? " + student1.isHonorStudent());
        System.out.println("Is " + student2.getName() + " an honor student? " + student2.isHonorStudent());

        // 测试GPA设置的合理性检查
        student2.setGpa(5.0); // 这应该会输出错误信息
        student2.setGpa(3.7); // 这是有效的GPA
        System.out.println("After updating GPA: " + student2.getGpa());
    }
}