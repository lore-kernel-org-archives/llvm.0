Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709393;
	b=hIktqrt3O4zzCOPcCZHg3swFPuLXKyWMaBZBEyOE5BtKsc2p7Ym0uFfzyOlhUmslNnyt
	 FJbgrOwPCRst+yToHvCIfWTdzZRmSp7auq9LXoo4qx0Wg71tY2CdoNQzRS35qYr2Ou6JS
	 OaZLXehEdEowAksyAd3QjHn92ragGTWPZxtLJn5BgxjzoqAACLkut+++upp+AnWipzY1c
	 91wqWJPO0mgB6VuF4WBFTsIrwxWOHsxleZ/qzQOK6EiAQsfpyzvc4rTFj5fMWvf+PKlWj
	 OI6fIbj2N5BiikTVDQMxMyZ9CgfqwclFzeC92ODhGO8NCeMHyeCN+d58NqHu34Sn3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709393;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TBFc706/F946ycRbm8X8ssfMAOBHlYPKApulRGorw0U=;
	b=gKkxBIwfcCiykg1oBZs6NV71z6ryMwk4sqLLoxNgLNvLNuO1Ph2dK1qHISZKZn4CQ1zk
	 lhPwtqfy0mJjVxpnEnz0cvx24vznuWMrpogy1XlDCtmUSApVhF4qW/BE/PatQV4exIi06
	 k1Jf2Pf595JZNZOPYmk99X5uOty02/eTx9xUuZnnGYmL5eXsxvPl+8vbJ1ecm4X9dQ1I0
	 X+JeU7LFXnOqHbF17DKgGn0YmpvodDKq5W44zLznjsaShPuKPEZtV2SKioWwLUjhFG1hr
	 fU4wTjHIUQmItKD458uRyq9y76aNbrrjJAQRK9jnOWUnK8FrgUS00Ivs/480Z+S4zEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BweqMbgq;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556F2606A683
	for <llvm@lists.linux.dev>; Thu, 31 Dec 2026 09:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556F2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BweqMbgq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798709390; bh=TBFc706/F946ycRbm8X8ssfMAOBHlYPKApulRGorw0U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BweqMbgqxQl2llbrKcvJ/ouTvNoBIbctOv0PP9A265xqcgMpZ7EI1DrPcJUegKVKe
	 YGW8BvSwg0IpccJeALuaGOdpngEoaSfmL2DK8t+3MDGN1Dzf/rJZA3DvsYleEmGepd
	 lykppentMtJ7BONz/R74ySGRyCEB++/qALMn9Dco=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 76D8765C; Thu, 31 Dec 2026 17:29:45 +0800
X-QQ-mid: xmsmtpt1798709385t2ikelm86
Message-ID: <tencent_29EE18D2092CCBF2C84D14B87262A513B708@qq.com>
X-QQ-XMAILINFO: M0vdiI0AC4YkblyvplrQmZ6Gx3yx5eGeO1aaQSEH4MOdBxNhcF4esvSuhzS247
	 sGfRSy1AzrY4AFsGwdpsZxG/BZjw6zCwLQdHjI4JD70W6k+K7HUlgRVA0Voyhxa/wsQtBDjv77yx
	 SkI/TOvcyjMKpy5hREv7oquZZIsU+Ip3FnOgNP7zetoheQKP5NVJzirOn/f3eX1X6voF9Y9WnT0v
	 wQTHHLjgMeeLM/+Q+QYybL8FXfuTNgAVRPyaNDRjwmAD1ePNnRrcE0H/J+WoZcKkFrRmTowM/wbh
	 D1P76Wl4mViX+sf10h5MG8uVInPAiKn60Fer2kB2t+Bfl07618S8pgn1Sh1ymMZGSMOtGrkV5nwX
	 M6XGnMrvY4bC1SlrZC8k+UDMa5uB0e0eCvbqt0nU/ivRt4+TsvqcC/hNfLYt9+ltsNWVx4f0hfdg
	 kGnXG0urz4eAszKpGGRaMH60Z1C2RriPCpNtz5vK9WIj//EhUI1S2EY8kJs36b1pDK5UjKGtn8Wg
	 n2VlmVlPBzM3gUaBit9LcbcaNjV2N5gcCMyHfrvy+tK4n6eL0WgOW3GE1Uwjwh6K9QIg5TWGXgtl
	 i79FKEK5OODdPk6NOzZ7ZzkYC5SZ03koHHJg6zfGCo2zfwW/cZ6wHd6Zpi0/HVkxYO9SxjxbxzId
	 jWusVw5rKDDd/4NMC100TG8ALnOG2B9K/qzfhALLJiMV6bgZzgMzhp/qX4V/N3HHb8C/oMGLLiTI
	 py6ARUUtppx46SKlHrsEiuPgdqSn3sEWxep4ml+R1zNogNgr6D3IE0qZjVLqhDVHDF+hk9x9Eq7E
	 jaH7tFcygbxxsDXl/m29AYdSH7YUXYSBM9QqeH3gaZj/QswrX0A86f77YhiR0Ocx6gE7wPkGRjG9
	 MIHGfzDzBSuzkI2TshcpKGyRkbpSHZH5cbqw8w9pLNzqGF9W+BWjgZvfjzwn/gEkFpBMGLvoJcOI
	 yqKks46Nv6h5Y284PABjfLLBTVTRsKrxUhKKSdfgeYvKC+7pPrd9FGYeOTjyoCz67uamPPOEiUYg
	 fWOH9a+1Uo6PvwuQE3JHjjfALz3pcvZyGx2z5Cj5j1d6wqFdYyH1VxS7qjYE5ab8MxMp0EpMOx/e
	 axQVKXcnukeTlSUxrHw3RCbdCa9fUFvJDgTlwybcTSf2MCFXs=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Shuai Liu <847807867@qq.com>
To: linux-kernel@vger.kernel.org
Cc: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Tejun Heo <tj@kernel.org>,
	llvm@lists.linux.dev,
	syzbot+a00750b3a4f09c3b8092@syzkaller.appspotmail.com
Subject: Re: [syzbot] [fs?] KMSAN: kernel-infoleak in read_kcore_iter
Date: Thu, 31 Dec 2026 17:29:45 +0800
X-OQ-MSGID: <20261231092945.1774198-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b35f6c7.2bb10d91.2b21c9.0288.GAE@google.com>
References: <6b35f6c7.2bb10d91.2b21c9.0288.GAE@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

Apologies for the noise: my two previous posts in this thread went out
without the maintainers actually Cc'd (a git send-email --suppress-cc
mistake on my side, both posts only reached LKML and syzbot). This
resend includes the identical patch with the maintainers properly
added as recipients.

Root cause: commit d32960528702 ("sched/fair: set_load_weight() must
also call reweight_task() for SCHED_IDLE tasks") introduced a
stack-allocated struct load_weight lw in set_load_weight() and assigns
it to p->se.load as a whole. On 64-bit the struct has 4 bytes of
trailing padding after inv_weight which lw never initializes. When the
else branch runs (RT tasks updating priority via
__sched_setscheduler(), or sched_fork()), those uninitialized bytes
get stored into task_struct. /proc/kcore's read_kcore_iter() then
memcpy()s the whole of current into the NT_TASKSTRUCT ELF note
(append_kcore_note()) and copies it to userspace, leaking the bytes.

Fix is a one-liner: zero-initialize lw.

Verified with the syzbot C reproducer on a KMSAN kernel (QEMU,
clang 18.1.3): unpatched triggers the infoleak 2/2 runs with the exact
same signature as the syzbot report; patched completes cleanly with 0
KMSAN reports.

Best regards,
Shuai Liu

From bcff4fa8a5a592fa3516293b65de438efc44e02d Mon Sep 17 00:00:00 2001
From: Shuai Liu <847807867@qq.com>
Date: Thu, 31 Dec 2026 17:23:00 +0800
Subject: [PATCH] sched/core: Fix KMSAN infoleak in set_load_weight()

Commit d32960528702 ("sched/fair: set_load_weight() must also call
reweight_task() for SCHED_IDLE tasks") rewrote set_load_weight() to
build the weight in a stack-allocated struct load_weight lw and then
assign it to p->se.load as a whole. On 64-bit, struct load_weight has
4 bytes of trailing padding after inv_weight, and lw leaves those
padding bytes uninitialized.

When the else branch runs (update_load is false, e.g. from
sched_fork(), or p->sched_class->reweight_task is NULL, e.g. an RT
task updating its priority via __sched_setscheduler()), the
whole-struct assignment stores the uninitialized padding bytes into
task_struct.

/proc/kcore exposes the raw bytes of current via the NT_TASKSTRUCT
ELF note: read_kcore_iter() memcpy()s the whole task_struct with
append_kcore_note() and copies it to userspace, so reading /proc/kcore
leaks the uninitialized bytes. KMSAN reports:

BUG: KMSAN: kernel-infoleak in _copy_to_iter+0x377/0x3550
 _copy_to_iter+0x377/0x3550
 read_kcore_iter+0x1711/0x3510
 vfs_read+0x903/0xf70
 ksys_read+0x23c/0x490
Uninit was stored to memory at:
 append_kcore_note+0x1de/0x340
 read_kcore_iter+0x1508/0x3510
Uninit was stored to memory at:
 set_load_weight+0x237/0x2b0
 __sched_setscheduler+0x211e/0x2d30
Local variable lw created at:
 set_load_weight+0x48/0x2b0
 __sched_setscheduler+0x211e/0x2d30
Bytes 672-675 of 11988 are uninitialized

Zero-initialize lw so that both the whole-struct assignment and the
reweight_task() call never carry uninitialized padding bytes.

Verified with the syzbot C reproducer on a KMSAN kernel (QEMU,
clang 18.1.3, base f69035c81d74): the reproducer triggers the infoleak
on the unpatched kernel (2/2 runs, identical signature) and completes
cleanly with the fix (0 KMSAN reports, no other BUG/WARNING).

Reported-by: syzbot+a00750b3a4f09c3b8092@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a00750b3a4f09c3b8092
Fixes: d32960528702 ("sched/fair: set_load_weight() must also call reweight_task() for SCHED_IDLE tasks")
Cc: stable@vger.kernel.org
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 kernel/sched/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 0547007085be..d190350b2029 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1565,7 +1565,7 @@ int tg_nop(struct task_group *tg, void *data)
 void set_load_weight(struct task_struct *p, bool update_load)
 {
 	int prio = p->static_prio - MAX_RT_PRIO;
-	struct load_weight lw;
+	struct load_weight lw = {};
 
 	if (task_has_idle_policy(p)) {
 		lw.weight = scale_load(WEIGHT_IDLEPRIO);
-- 
2.43.0

