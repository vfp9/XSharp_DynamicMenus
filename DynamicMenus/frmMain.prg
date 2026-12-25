Using System
Using System.Collections.Generic
Using System.ComponentModel
Using System.Data
Using System.Drawing
Using System.Text
Using System.Windows.Forms
Using System.IO
Using System.Threading
Using System.Threading.Tasks

Begin Namespace DynamicMenus
    /// <summary>
    /// 加载动态菜单的表单
    /// </summary>
    /// <remark>
    /// X# 中的文档大纲功能不完整，太长的 prg 查看起来有些麻烦。开发组计划在 3.2 版予以解决。
    /// 参见：https://github.com/X-Sharp/XSharpPublic/issues/1613
    /// </remark>
    Public Partial Class frmMain Inherit System.Windows.Forms.Form
        /// <summary>
        /// 声明名为 _mnuDynamic 的 ToolStripMenuItem 类型(实例)字段
        /// </summary>
        /// <remark>
        /// 在 VFP 中，与"字段"对应的概念是没有 Access 或 Assign 方法的(自定义)属性。
        ///
        /// Hidden：访问修饰符，比 Protected 更严格，因为它限制了成员(_mnuDynamic)的可见性，只对声明该成员的类型(frmMain)内的代码可见（而不是对继承自该类型的类可见）
        /// Protected 和 Hidden 的含义与在 VFP 中的含义基本一致。Protected 允许在继承类中访问，而 Hidden 则不允许。
        /// 参见：https://www.xsharp.eu/help_ZH-CN/modifiers_visibility.html
        /// </remark>
        Hidden _mnuDynamic     As ToolStripMenuItem
        Hidden _mnuSeparator   As ToolStripSeparator
        Hidden _mnuClear       As ToolStripMenuItem

        /// <summary>
        /// 声明名为 mnuDynamic 的 ToolStripMenuItem 类型属性
        /// </summary>
        /// <remark>
        /// 在 VFP 中，与"属性"对应的概念是有 Access 或 Assign 方法的(自定义)属性。
        /// Get 关键字相当于 VFP 中的 Access 方法，用于访问属性的值。
        /// Set 关键字相当于 VFP 中的 Assign 方法，用于设置属性的值。
        ///
        /// Internal：可见性修饰符，表示该成员对同一程序集(dll 或 exe)中的所有代码可见，但对其他程序集中的代码不可见。
        /// 在 VFP 中没有与其对应的概念。Internal 的含义与在 C# 中的含义基本一致。
        /// 参见：https://www.xsharp.eu/help_ZH-CN/modifiers_visibility.html
        ///
        /// Virtual：层次结构修饰符。它的核心概念与 C# 是一致的，但是也有一些差异[/vo3 编译器选项和重写（Override）规则的微妙不同]
        /// 具体描述参见：https://www.xsharp.eu/help_ZH-CN/modifiers_classhierarchy.html
        ///
        /// 字段和属性的最核心区别在于，字段是直接存储数据的，而属性是通过访问器方法（Get 和 Set）来访问和修改数据的。
        /// 属性可以包含逻辑，例如在设置值时进行验证或触发事件，而字段通常只是简单地存储数据。
        /// </remark>
        Internal Virtual Property mnuDynamic As ToolStripMenuItem
            Get
                Return _mnuDynamic
            End Get

            Set
                *!* X# 中，事件的订阅和取消订阅使用 "+=" 和 "-=" 运算符。
                *!* 订阅：使用 += 运算符将一个事件处理程序（委托实例）添加到事件的调用列表中。事件触发时，调用列表中的所有事件处理程序会依次被调用。
                *!* 取消订阅：使用 -= 运算符将一个事件处理程序从事件的调用列表中移除。这样，当事件触发时，该事件处理程序将不再被调用。
                *!*
                *!* 按照 VFP 程序员的思维方式理解：
                *!* 订阅：把“某对象的某方法”挂到“事件源的事件”上，类似 BINDEVENT()。
                *!* 取消订阅：把这条挂接撤掉，类似取消 BINDEVENT()。
                *!* 备注：如果 WinForm 应用的编译器选项与控制台应用保持一致，订阅或取消订阅时，需要明确使用 This.，否则在执行是会抛出错误：XSharp.Error:Variable does not exist
               If _mnuDynamic != Null
                    _mnuDynamic.MouseHover -= This.Handle_MouseHover
                    _mnuDynamic.MouseLeave -= This.Handle_MouseLeave
                Endif

                _mnuDynamic = Value

                If _mnuDynamic != Null
                    _mnuDynamic.MouseHover += This.Handle_MouseHover
                    _mnuDynamic.MouseLeave += This.Handle_MouseLeave
                Endif
            End Set
        End Property

        Internal Virtual Property mnuSeparator As ToolStripSeparator
            Get
                Return _mnuSeparator
            End Get

            Set
                If _mnuSeparator != Null
                    _mnuSeparator.MouseHover -= This.Handle_MouseHover
                    _mnuSeparator.MouseLeave -= This.Handle_MouseLeave
                Endif

                _mnuSeparator = Value

                If _mnuSeparator != Null
                    _mnuSeparator.MouseHover += This.Handle_MouseHover
                    _mnuSeparator.MouseLeave += This.Handle_MouseLeave
                Endif
            End Set
        End Property

        Internal Virtual Property mnuClear As ToolStripMenuItem
            Get
                Return _mnuClear
            End Get

            Set
                If _mnuClear != Null
                    _mnuClear.MouseHover -= This.Handle_MouseHover
                    _mnuClear.MouseLeave -= This.Handle_MouseLeave
                    _mnuClear:Click      -= This.mnuClear_Click
                Endif

                _mnuClear = Value

                If _mnuClear != Null
                    _mnuClear.MouseHover += This.Handle_MouseHover
                    _mnuClear.MouseLeave += This.Handle_MouseLeave
                    _mnuClear:Click      += This.mnuClear_Click
                Endif
            End Set
        End Property

        /// <summary>
        /// 构造函数
        /// </summary>
        /// <remark>
        /// 构造函数 是在创建 类实例或 结构 时运行时调用的方法。
        /// VFP 中与其对应的是 Init()
        /// </remark>
        Constructor() Strict
            *!* InitializeComponent 方法是由系统生成的，用于初始化窗体组件的方法。
            InitializeComponent()
            Return
        End Constructor

        /// <summary>
        /// 当鼠标指针停留在控件上时发生。
        /// </summary>
        /// <param name="sender">事件源</param>
        /// <param name="e">不包含事件数据的对象</param>
        Hidden Method Handle_MouseHover(sender As System.Object, e As System.EventArgs) As Void Strict
            This.sbrMain.Items[0].Text = sender.Tag

            Return
        End Method

        Hidden Method Handle_MouseLeave(sender As System.Object, e As System.EventArgs) As Void Strict
            This.sbrMain.Items[0].Text = ""
            Return
        End Method

        /// <summary>
        /// Load 事件
        /// </summary>
        /// <param name="sender">事件源。</param>
        /// <param name="e">不包含事件数据的对象。</param>
        /// <remark>
        /// Strict：调用约定。参见：https://www.xsharp.eu/help_ZH-CN/calling-conventions.html
        /// </remark>
        Hidden Method frmMain_Load(sender As System.Object, e As System.EventArgs) As Void Strict
            Local frmMenu As System.Windows.Forms.Form

            *!* .NET 风格的类实例化
            frmMenu = frmMenuBuilder{}
            frmMenu.MdiParent = This
            frmMenu.Show()

            *!* X# 3.1 也可以使用 VFP 中的 Thisform 代替此处的 This
            This.InitializeDynamicMenu()

            Return
        End Method

        Hidden Method InitializeDynamicMenu() As Void  Strict
            Local cultureName As String
            cultureName = Thread.CurrentThread.CurrentCulture.Name

            *!* X# 可以使用 With...EndWith 结构，但在编辑时，在结构内部键入点操作符并不能利用 IntelliSense
            *!* 开发组计划在 3.2 版中予以支持。
            *!* 参见：https://github.com/X-Sharp/XSharpPublic/issues/1561
            With This
                .mnuDynamic         = ToolStripMenuItem{}
                .mnuSeparator       = ToolStripSeparator{}
                .mnuClear           = ToolStripMenuItem{}

                If cultureName  == "zh-CN"
                    .mnuDynamic.Text    = "动态菜单(&D)"
                    .mnuClear.Text      = "释放此菜单"
                Else
                    .mnuDynamic.Text    = "&Dynamic Items"
                    .mnuClear.Text      = "Release this Menu"
                End
            Endwith

            Return
        End Method

        Hidden Method mnuClear_Click(sender As System.Object, e As System.EventArgs) As Void Strict
            With This
                .ReleaseMenu()
                .ClearStatusBarMessage()
                .InitializeDynamicMenu()
            Endwith

            Return
        End Method

        Hidden Method HandleClick_DynamicItem(sender As System.Object, e As System.EventArgs) As Void Strict
            MessageBox(((ToolStripMenuItem)sender).Text, 64, This.Text)
            This.ClearStatusBarMessage()

            Return
        End Method

        Hidden Method mnuExit_Click(sender As System.Object, e As System.EventArgs) As Void Strict
            This.Close()
            Return
        End Method

        Hidden Method mnuStatusBar_Click(sender As System.Object, e As System.EventArgs) As Void Strict
            Local showChecked As Logic
            showChecked := !Self:mnuStatusBar:Checked

            With This
                .mnuStatusBar.Checked   = showChecked
                .sbrMain.Visible        = showChecked

                .ClearStatusBarMessage()
            Endwith

            Return
        End Method

        Hidden Method mnuMain_ItemClicked(sender As System.Object, e As System.Windows.Forms.ToolStripItemClickedEventArgs) As Void Strict
            Return
        End Method

        Public Method AddDynamicMenuItems(Items As ToolStripMenuItem[] ) As Void  Strict
            This.ReleaseMenu()

            *!* 以下 Foreach...Endfor 中使用 += 订阅失败，执行时抛出异常：System.NullReferenceException:“未将对象引用设置到对象的实例。”
            *!* Foreach Item As ToolStripMenuItem In Items
            *!*    Item.MouseHover += Handle_MouseHover
            *!*    Item.MouseLeave += Handle_MouseLeave
            *!*    Item.Click      += HandleClick_DynamicItem
            *!* Endfor
            *!* todo：需要提交 Issue
            *!* 暂时的变通方法：
            Var i = 1
            Var counts = Alen(Items)

            For i = 1 To counts
                Items[i].MouseHover += This.Handle_MouseHover
                Items[i].MouseLeave += This.Handle_MouseLeave
                Items[i].Click      += This.HandleClick_DynamicItem
            Endfor


            With This.mnuDynamic.DropDownItems
                .AddRange(Items)
                .Add(This.mnuSeparator)
                .Add(This.mnuClear)
            Endwith

            This.mnuMain.Items.Add(This.mnuDynamic)
        End Method

        Hidden Method ClearStatusBarMessage() As Void Strict
            Return
        End Method

        Hidden Method ReleaseMenu() As Void  Strict
            Try
                *!* 以下 For...Endfor 中使用 += 订阅失败，执行时抛出异常：System.NullReferenceException:“未将对象引用设置到对象的实例。
                *!* For Var lnI = 1 To This.mnuDynamic.DropDownItems.Count
                *!*     With This.mnuDynamic.DropDownItems
                *!*         .Item[lnI].MouseHover -= Handle_MouseHover
                *!*         .Item[lnI].MouseLeave -= Handle_MouseLeave
                *!*
                *!*        Try
                *!*           .Item[lnI].Click -= HandleClick_DynamicItem
                *!*       Catch
                *!*           Nop
                *!*       Endtry
                *!*     Endwith
                *!* Endfor
                *!* todo：需要提交 Issue
                *!* 变通方法：
                For Var lnI = 1 To This.mnuDynamic.DropDownItems.Count
                    This.mnuDynamic.DropDownItems.Item[lnI].MouseHover -= This.Handle_MouseHover
                    This.mnuDynamic.DropDownItems.Item[lnI].MouseLeave -= This.Handle_MouseLeave

                    Try
                        This.mnuDynamic.DropDownItems.Item[lnI].Click -= This.HandleClick_DynamicItem
                    Catch
                        Nop
                    Endtry
                Endfor
            Catch
                Nop
            Endtry

            This.mnuMain.Items.Remove(This.mnuDynamic)

            Return
        End Method
    End Class
End Namespace