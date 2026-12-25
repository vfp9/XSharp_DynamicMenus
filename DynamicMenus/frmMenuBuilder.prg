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
    Public Partial Class frmMenuBuilder Inherit System.Windows.Forms.Form

        Hidden _oToolStripMenuItem As ToolStripMenuItem

        Internal Virtual Property oToolStripMenuItem As ToolStripMenuItem
			Get
				Return _oToolStripMenuItem
            End Get

            Set
                _oToolStripMenuItem = Value
            End Set
		End Property

        Public Constructor() Strict
            oToolStripMenuItem = ToolStripMenuItem{}
            InitializeComponent()
            Return
        End Constructor

        Hidden Method cmdClose_Click(sender As System.Object, e As System.EventArgs) As Void Strict
            *!* 关闭当前窗体的 MDI 父窗体
            *!*
            *!* X# 中访问当前窗体（当前实例）成员，默认可以省略 This
            *!* 显式写 This 不是错误，只是冗余；此外，也可以利用 IntelliSense 更快的输入代码
            This.MdiParent.Close()
            Return
        End Method

        Hidden Method cmdAdd_Click(sender As System.Object, e As System.EventArgs) As Void Strict
            This.AddItem()
            Return
        End Method

        Hidden Method AddItem() As Void Strict
	        Local tsmiMenu As ToolStripMenuItem

            If !Empty(This.txtPrompt.Text)
                tsmiMenu = ToolStripMenuItem{}
                tsmiMenu.Text    = This.txtPrompt.Text
                tsmiMenu.Tag     = This.txtMessage.Text

                This.oToolStripMenuItem.DropDownItems.Add(tsmiMenu)

                This.listItems.Items.Add(This.txtPrompt.Text)

                This.txtPrompt.Text     = ""
                This.txtMessage.Text    = ""

            Else
                Local cultureName As String
                cultureName = Thread.CurrentThread.CurrentCulture.Name

                *!* 注意：If...Endif 语句中的 Messagebox() 函数的第二个参数使用的是在 XSharp.VFP.dll 定义的常量！
                If cultureName  == "zh-CN"
                    Messagebox("请键入需要动态添加的菜单项！", MB_ICONSTOP, "添加菜单项")

                Else
                    Messagebox("Please enter a menu prompt for your dynamic menu item.", MB_ICONSTOP, "Add Item")
                Endif
            Endif

            Return
        End Method

        Hidden Method cmdRemove_Click(sender As System.Object, e As System.EventArgs) As Void Strict
            This.RemoveItem()
            Return
        End Method

        Hidden Method RemoveItem() As Void Strict
            Var selectedIndex = This.listItems.SelectedItem
            
            Try
                This.listItems.Items.Remove(selectedIndex)                
                *!*  .Net 里，计数是从 0 开始的，这和编译器选项 /az 的设置无关
                This.listItems.SelectedIndex = -1       && 当前没有选中任何项
            Catch e
                
                Nop                                     && 参看：https://www.xsharp.eu/help_ZH-CN/new-feat-nop.html
            Endtry
            


            Return
        End Method

        Hidden Method RebuildMenu() As Void Strict
            Begin Checked
                Local bound As Int, menuItems As ToolStripMenuItem[]
                bound       = This.listItems.Items.Count
                menuItems   = ToolStripMenuItem[]{bound}

                This.oToolStripMenuItem.DropDownItems.CopyTo(menuItems, 0)

                ((frmMain)ParentForm).AddDynamicMenuItems(menuItems)

                This.listItems.Items.Clear()

                oToolStripMenuItem = ToolStripMenuItem{}
            End Checked

            Return
        End Method

        Hidden Method cmdRefresh_Click(sender As System.Object, e As System.EventArgs) As Void Strict
            With This
                .RebuildMenu()
                .txtPrompt.Focus()
            Endwith
            Return
        End Method
    End Class
End Namespace
