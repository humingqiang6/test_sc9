/**
 * 学生信息类
 */
public class StudentInfo_7a8b9c {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 无参构造函数
    public StudentInfo_7a8b9c() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // 有参构造函数
    public StudentInfo_7a8b9c(String name, int age, String studentId, String major, double gpa) {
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

    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B";
        } else if (gpa >= 2.0) {
            return "C";
        } else if (gpa >= 1.0) {
            return "D";
        } else {
            return "F";
        }
    }

    // 判断是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }

    // 更新GPA
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为: " + newGpa);
        } else {
            System.out.println("无效的GPA值，请输入0.0到4.0之间的数值。");
        }
    }

    // 显示学生信息
    public void displayStudentInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("成绩等级: " + getGradeLevel());
        System.out.println("是否优秀学生: " + (isExcellentStudent() ? "是" : "否"));
        System.out.println("================");
    }

    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentInfo_7a8b9c student1 = new StudentInfo_7a8b9c("张三", 20, "S001", "计算机科学", 3.8);
        StudentInfo_7a8b9c student2 = new StudentInfo_7a8b9c();

        // 显示学生1信息
        student1.displayStudentInfo();

        // 设置学生2的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("S002");
        student2.setMajor("数学");
        student2.setGpa(3.2);

        // 显示学生2信息
        student2.displayStudentInfo();

        // 更新学生2的GPA
        student2.updateGpa(3.9);

        // 再次显示学生2信息
        System.out.println("\n更新GPA后:");
        student2.displayStudentInfo();
    }
}