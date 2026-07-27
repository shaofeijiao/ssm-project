# SSM 项目（登录注册 + 角色管理）

## 功能特性

- **用户登录 / 注册**：基础认证功能
- **角色管理**：管理员可查看、筛选、统计用户
- **个人主页**：查看和编辑个人信息
- **头像上传**（新增）：个人主页点击头像区域即可更换头像，支持 jpg/png/gif/bmp/webp 格式，上限 5MB，上传后即时预览无需刷新

## 启动方式（推荐 IDEA）

### 1. 用 IntelliJ IDEA 打开项目
1. 打开 IDEA，选择 `File -> Open...`
2. 选中 `ssm-project` 文件夹，点击 OK
3. IDEA 会自动识别 Maven 项目，等待右下角 Maven 依赖下载完成

### 2. 配置 Tomcat 并运行
1. 点击右上角 `Add Configuration...`
2. 点击 `+` 号，选择 `Tomcat Server -> Local`
3. 在 `Deployment` 标签页中，点击 `+` 号选择 `Artifact`
4. 选择 `ssm-project:war exploded`，点击 OK
5. 回到 `Server` 标签页，确认 URL 为 `http://localhost:8080/`
6. 点击右上角的绿色运行按钮即可启动

### 3. 访问系统
浏览器打开 `http://localhost:8080/`，自动跳转到登录页。

**测试账号：** `admin` / `123456`

---

## 数据库配置

修改 `src/main/resources/jdbc.properties`：

```properties
jdbc.url=jdbc:mysql://localhost:3306/ssm_demo?...
jdbc.username=你的MySQL用户名
jdbc.password=你的MySQL密码
```

然后执行 `sql/init.sql` 创建数据库。

---

## 如果你想用命令行运行（需安装 Maven）

### 安装 Maven
1. 下载 Maven: https://maven.apache.org/download.cgi
2. 解压到 `C:\apache-maven-3.9.x`
3. 配置环境变量：
   - 新建系统变量 `MAVEN_HOME`，值为 `C:\apache-maven-3.9.x`
   - 编辑 `Path`，新增 `%MAVEN_HOME%\bin`
4. 打开新的 CMD，输入 `mvn -v` 验证

### 命令行运行
```bash
cd ssm-project
mvn clean compile
mvn tomcat7:run
```
