Using System
Using System.Collections.Generic
Using System.Linq
Using System.Text
Using System.Windows.Forms

Using DynamicMenus

[STAThread] ;
Function Start() As Void
    *!* 项目中添加了 XSharp.VFP 包，其中包括 XSharp.VFP.UI.dll ，并启用了 /ins 编译器选项
    *!* 所以生成解决方案时，此处的代码会触发编译器警告：XS9043
    *!* 可以忽略或者使用显式限定，消除警告(System.Windows.Forms.Application)
    Application.EnableVisualStyles()
    Application.SetCompatibleTextRenderingDefault( False )
    *!* frmMain，主窗体
    *!* X# 对象初始化语法：Type{constructorArgs}{initializerMembers}
    *!* 第一对花括号是构造函数参数，第二对花括号是初始化成员
    *!* 参见：https://www.xsharp.eu/help_ZH-CN/new-feat-initializers.html
    Application.Run( frmMain{} )

    Return
End Function

*!* X# 并没有内置使用 VFP 方言的 Windows Forms Application 模板，
*!* 它是通过依据 Core 方言的 Windows Forms Application 模板创建并更改 dialect 编译器选项做到的，
*!* Core 方言的模板是一个最小化的模板，它只包含了一个入口函数和一个窗体类。
*!* 对于 SDK 样式的解决方案，也是如此。
*!* 参见：https://www.xsharp.eu/help_ZH-CN/opt-dialect.html