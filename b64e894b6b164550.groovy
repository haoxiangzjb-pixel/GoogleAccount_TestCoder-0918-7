// Groovy DSL 构建任务定义

plugins {
    id 'java'
    id 'application'
}

group = 'com.example'
version = '1.0.0'

repositories {
    mavenCentral()
}

dependencies {
    implementation 'org.apache.commons:commons-lang3:3.12.0'
    testImplementation 'junit:junit:4.13.2'
}

tasks.register('buildApp') {
    description = '构建应用程序'
    group = 'build'
    
    dependsOn tasks.compileJava, tasks.processResources
    
    doLast {
        println '=== 构建任务执行中 ==='
        println "项目: ${project.name}"
        println "版本: ${project.version}"
        println '构建完成!'
    }
}

tasks.register('cleanBuild') {
    description = '清理并重新构建'
    group = 'build'
    
    dependsOn tasks.clean, tasks.buildApp
}

tasks.register('runApp') {
    description = '运行应用程序'
    group = 'application'
    
    dependsOn tasks.buildApp
    
    doLast {
        println '启动应用程序...'
    }
}

// 默认构建任务
defaultTasks 'buildApp'
