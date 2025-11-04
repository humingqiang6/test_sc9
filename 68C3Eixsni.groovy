// 示例Groovy DSL定义构建任务
def buildTask = {
    name = "exampleBuild"
    description = "一个示例构建任务"
    
    // 定义构建步骤
    steps {
        println "执行构建前准备..."
        compile {
            sourceDir = "src/main/groovy"
            targetDir = "build/classes"
            println "编译Groovy源代码..."
        }
        test {
            testDir = "src/test/groovy"
            println "运行单元测试..."
        }
        packageTask {
            sourceDir = "build/classes"
            output = "build/example-app.jar"
            println "打包应用程序..."
        }
    }
    
    // 定义依赖关系
    dependencies {
        compile "org.codehaus.groovy:groovy:3.0.9"
        test "org.spockframework:spock-core:2.0-groovy-3.0"
    }
}

// 执行构建任务
def executeBuild() {
    println "开始执行构建任务: ${buildTask.name}"
    buildTask.steps.compile()
    buildTask.steps.test()
    buildTask.steps.packageTask()
    println "构建任务完成: ${buildTask.name}"
}

// DSL构建器类
class BuildTaskBuilder {
    def name
    def description
    def steps = [:]
    def dependencies = [:]
    
    def steps(Closure closure) {
        def stepBuilder = new StepBuilder()
        closure.delegate = stepBuilder
        closure()
        steps = stepBuilder.steps
    }
    
    def dependencies(Closure closure) {
        def depBuilder = new DependencyBuilder()
        closure.delegate = depBuilder
        closure()
        dependencies = depBuilder.deps
    }
}

class StepBuilder {
    def steps = [:]
    
    def compile(Closure closure = null) {
        def config = [:]
        if(closure) {
            closure.delegate = config
            closure()
        }
        steps.compile = config
        println config.containsKey('println') ? config.println : "编译步骤配置完成"
    }
    
    def test(Closure closure = null) {
        def config = [:]
        if(closure) {
            closure.delegate = config
            closure()
        }
        steps.test = config
        println config.containsKey('println') ? config.println : "测试步骤配置完成"
    }
    
    def packageTask(Closure closure = null) {
        def config = [:]
        if(closure) {
            closure.delegate = config
            closure()
        }
        steps.packageTask = config
        println config.containsKey('println') ? config.println : "打包步骤配置完成"
    }
}

class DependencyBuilder {
    def deps = [:]
    
    def compile(String dependency) {
        deps.compile = dependency
        println "添加编译依赖: $dependency"
    }
    
    def test(String dependency) {
        deps.test = dependency
        println "添加测试依赖: $dependency"
    }
}

// 使用构建器创建任务
def createBuildTask = {
    def builder = new BuildTaskBuilder()
    builder.name = "myBuildTask"
    builder.description = "使用DSL构建器创建的构建任务"
    
    builder.steps {
        compile {
            sourceDir = "src/main/groovy"
            targetDir = "build/classes"
            println "正在编译源代码..."
        }
        test {
            testDir = "src/test/groovy"
            println "正在运行测试..."
        }
        packageTask {
            sourceDir = "build/classes"
            output = "build/my-app.jar"
            println "正在打包应用..."
        }
    }
    
    builder.dependencies {
        compile "org.codehaus.groovy:groovy:3.0.9"
        test "org.spockframework:spock-core:2.0-groovy-3.0"
    }
    
    return builder
}

// 执行示例
println "创建并执行构建任务..."
def task = createBuildTask()
println "任务名称: ${task.name}"
println "任务描述: ${task.description}"
println "依赖项: ${task.dependencies}"