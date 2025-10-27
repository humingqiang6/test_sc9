/**
 * 学生信息类
 * 包含学生的基本信息和相关操作方法
 */
public class StudentInfo_8394728 {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 默认构造函数
    public StudentInfo_8394728() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // 带参数的构造函数
    public StudentInfo_8394728(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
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
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    // 显示学生信息的方法
    public void displayStudentInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("===============");
    }

    // 判断学生是否为优秀学生（GPA >= 3.5）
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 根据GPA判断学生等级
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "C+";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "D";
        }
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentInfo_8394728 student1 = new StudentInfo_8394728("张三", 20, "2023001", "计算机科学", 3.8);
        StudentInfo_8394728 student2 = new StudentInfo_8394728();

        // 显示学生1的信息
        student1.displayStudentInfo();

        // 设置学生2的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2023002");
        student2.setMajor("软件工程");
        student2.setGpa(3.2);

        // 显示学生2的信息
        student2.displayStudentInfo();

        // 测试学生等级和优秀学生判断
        System.out.println(student1.getName() + " 的等级: " + student1.getGradeLevel());
        System.out.println(student1.getName() + " 是优秀学生: " + student1.isExcellentStudent());

        System.out.println(student2.getName() + " 的等级: " + student2.getGradeLevel());
        System.out.println(student2.getName() + " 是优秀学生: " + student2.isExcellentStudent());
    }
}