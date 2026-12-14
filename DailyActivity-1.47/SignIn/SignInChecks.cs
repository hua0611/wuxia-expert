using System;
using System.Collections.Generic;
using static Activity147.SignInRules;

namespace Activity147
{
    public static class SignInChecks
    {
        public static void Run(Action<string> log)
        {
            int checks = 0;
            void Verify(bool pass, string note)
            {
                if (!pass) throw new InvalidOperationException(note);
                checks++;
            }

            // 人工輸入的三個連續通知。輪次和天數皆由外部指定。
            Verify(Seven(2, 3, false) == (true, false), "過去格");
            Verify(Seven(3, 3, false) == (false, true), "今天");
            Verify(Seven(4, 3, false) == (false, false), "尚未到期");
            Verify(SevenRed(3, 7, 3, false, true, true), "一般紅點");
            Verify(!SevenRed(3, 7, 3, false, false, true), "一般功能關閉");
            Verify(!SevenRed(3, 7, 3, false, true, false), "一般活動關閉");
            Verify(!SevenRed(3, 2, 3, false, true, true), "無第三格");
            Verify(Seven(3, 3, true) == (true, false), "已領資料");
            Verify(!SevenRed(3, 7, 3, true, true, true), "一般已領紅點消失");
            Verify(Seven(1, 1, false) == (false, true), "外部切換輪次");
            var signed = new[] { 1, 3 };
            Verify(Novice(1, 2, signed) == (true, false), "新手已領");
            Verify(Novice(2, 2, signed) == (false, true), "之前未領");
            Verify(Novice(4, 2, signed) == (false, false), "第四天未到");
            Verify(NoviceRed(2, 2, signed, true, true), "新手紅點");
            Verify(!NoviceRed(2, 2, signed, false, true), "新手功能關閉");
            Verify(!NoviceRed(2, 2, signed, true, false), "新手活動關閉");
            Verify(!NoviceRed(2, 2, new[] { 1, 2, 3 }, true, true), "新手已領紅點消失");
            Verify(!NoviceRed(8, 8, signed, true, true), "沒有第八個紅點");

            byte[] daily = { 1, 3 }, total = { 2 };
            Verify(!IsSignInEnd(1, 2, 100, 100), "天數不足");
            Verify(!IsSignInEnd(2, 2, 100, 99), "刷新前");
            Verify(IsSignInEnd(2, 2, 100, 100), "等於刷新秒");
            Verify(!CanSignIn(true, false, daily, total), "每日不可領");
            Verify(CanSignIn(false, false, daily, total), "累積可領");
            Verify(!CanSignIn(false, true, daily, total), "已結束");
            Verify(CanSignIn(false, false, total, daily), "每日可領");

            var login = new Dictionary<int, byte> { [1]=3, [2]=1, [3]=2, [4]=4 };
            Verify(LoginRed(login) && LoginCount(login) == 2, "登入計數");
            Verify(!LoginOver(new[] { 1, 3 }, login), "尚有未領");
            login[3] = 3;
            Verify(!LoginRed(login) && LoginOver(new[] { 1, 3 }, login), "全數領取");
            Verify(!LoginOver(new[] { 1, 5 }, login), "缺少日期");
            Verify(!LoginOver(null, login) && LoginOver(Array.Empty<int>(), login), "無設定與零項");
            log($"SignIn passed {checks} synthetic checks across four UI paths. No live award data.");
        }
    }
}
