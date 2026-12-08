Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773654;
	b=Wymj2eeIttdx/JEWUSmMoYzQzxy2pWMZk1jSprcU9/J1+ISO1q0+jOKkTqw5odI+wsO0
	 MN2vgCIOJuBz3uaTTZY5Aiz843Iqmr5qVg7T5bc+1DmyfXRsSUXfzmySrSit6zSxJTI9J
	 ewhoVHz0uQ3YLR2+lMA2VAzYqLR3kvky1cZ5SfCg1HnnpDnN3VtCMxE7h1hjB31cvGK0D
	 YVyGfsLuBdsQcTRVKjf4m7w17G2zJT47KFwDEIKy5gzwO7u58JrnnJ6MvsECm1/HSj+aK
	 9qpvWW5MHkQ8/2OCAs689RjC2QHpy/mP8gye2BtkA3g61bzDzXnUeO625vJY1Wrsbgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
	b=MY14LzV6X3df+st2PF0n4B/ltaA3nkEqMPUirflEOHjUtcwaaCtZt7+TwYlVdOnbBZWA
	 rd8tTtjo3ZiO0+nH92iPIugN3/CkTdQN4i0rNDhYDEFO3D1CSQr6i0XMJ3vaEobvt8Gpf
	 ZO5oiJnYTyqxoTAGsTNpRm7cfKsO3pq9NcpV6sdhbdsOjaGlxbm3nZhmoKcVXfyYhCmYP
	 lJWcJyaOLQFXiDmUGeFtWURRwVelGwp8BCHX9uzIZ0VE29E59FtRb2uBkiDz00BvnFiRd
	 uDPwXjinXpswjixJHGd1VDFxPWuYNh867p2nu4oTLe04ja1uA7LjaASihVevSsdr6JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdramt38;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC81C606A330
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC81C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdramt38
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so784796c88.0
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773653; x=1797378453; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
        b=bdramt38C5xxM2H+9GT9TZbnTVVbd2NQcuH8l4Q4fgQJ7Wnwq+BiAXJ+cRHCQQKAKR
         bZZS3t3WicB5Dmk8ywQG9i5e2zFjhXCVcU4NTO331LfM5gSKh6zIHylSx11WJd0npt+b
         bm9UzXatEbdxH78oyBTH9GdTHCcb3JC0KBlgmaz2ZO0kZ8zFNf5MJatrfLR5hecrdDpe
         yAkTAPUil/i+H9dG+R0gg2mq/pEr2sRsRvtz6jCba5nXJJfGHGU8vXyITBWM3qWKD9Xc
         kdhAi87SYn5ZDkk4HvId/et4vDaKPgJdovUNgt0mV0Gw0zaMPodP0N5bbou83tPQ1Ho/
         l0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773653; x=1797378453;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hepfasIIjIXAo+69FowwIOgO4l3KX5V9wHqR3BdCZj4=;
        b=NA33aRzsDtl3tuqAiWxH/h+TsPQV/syqZrML8bOJrZJUVOAhT77Atl+gitl5ZOFqHf
         vSEPmiF6lDTLuH0//gAFEd2Otrjn5JyZO5HCEBKH43FsD4bGEtfd+xVjA/RlNeAL4Jz/
         Mm+Hog8tiA95BrOtIXY8k+fDM/FwpjN6F51kFQtczYP+EnDe0RVrqI4E3/0HkzgpdGfQ
         F1pAzYwgpzayerPM+XEjs5cNodJ4Swnkfcv3MGmPlkbzaCBDkhBuakjj0nUdE1UnmZck
         slXcOu865w7UEINozwxdKfBx7kPT87HaDQjl3Y/x1Pw/QtPa4xt73zDL1YNvX9huSzqj
         a/wQ==
X-Forwarded-Encrypted: i=1; AL+hErEI0QVYgliZHcRsTGr4/6+jkwTWXAAts+iG0KDWFHIBIx3UYHkBScbKW8B+qvNBf8kG6z/6@lists.linux.dev
X-Gm-Message-State: APuU4Z+jU41bzwcbJNanxxuEtUiBf8/pDKqXviJmrIpKDKwlxv5Dh43d
	xPQOhB4z2UOcRabskQ9XfGCeWG3RVuh7SAoUWUYQIgVptBCLW/zYOb5d+m4ku1UNlaGpJckryi8
	2JA==
X-Received: from dleb3-n2.prod.google.com ([2002:a05:701b:4243:20b0:1b2:3edb:a716])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:c9dd:10b0:1b5:ed25:1252
 with SMTP id a92af1059eb24-1b5fe8139admr588645c88.8.1796773652511; Tue, 08
 Dec 2026 15:47:32 -0800 (PST)
Date: Tue,  8 Dec 2026 23:47:31 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234731.1916602-1-elkin@google.com>
Subject: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL hvc_task
From: Elkin Cruz <elkin@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hvc_alloc() uses atomic_inc_not_zero(&hvc_needs_init) so only the first
caller invokes hvc_init(), without serializing concurrent or subsequent
callers. This exposes two crashes in hvc_kick():

1. hvc_init() assigns the return value of kthread_run() directly to the
   global hvc_task before checking IS_ERR(), leaving an ERR_PTR() in
   hvc_task on failure (or briefly publishing a task that is then
   stopped if tty_register_driver() fails). A concurrent hvc_alloc()
   (or a later caller after hvc_init() fails, or an interrupt calling
   hvc_kick() from virtio_console) then passes an ERR_PTR() or NULL
   hvc_task to wake_up_process().
2. While the first hvc_alloc() is still inside hvc_init(), a concurrent
   hvc_alloc() skips hvc_init(), registers its console, and can reach
   hvc_kick() while hvc_task is still NULL.

Create the kthread unstarted via kthread_create() into a local variable
in hvc_init(), publish it with smp_store_release(&hvc_task, task) only
after tty_register_driver() succeeds, and then wake it with
wake_up_process(task) so khvcd cannot miss a concurrent hvc_kick()
wakeup while hvc_task is still NULL (if tty_register_driver() fails,
kthread_stop() cleanly terminates the unstarted kthread). In hvc_kick(),
order WRITE_ONCE(hvc_kicked, 1) with smp_mb() before loading hvc_task
via smp_load_acquire() and checking for NULL so Store-Load reordering
cannot stall a wakeup.

Fixes: 3e6c6f630a52 ("Delay creation of khcvd thread")
Fixes: f76a1cbed18c ("hvc: ensure hvc_init is only ever called once in hvc_console.c")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/tty/hvc/hvc_console.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/tty/hvc/hvc_console.c b/drivers/tty/hvc/hvc_console.c
index 45d090bf090e..cdacfc29b5d8 100644
--- a/drivers/tty/hvc/hvc_console.c
+++ b/drivers/tty/hvc/hvc_console.c
@@ -312,8 +312,19 @@ EXPORT_SYMBOL_GPL(hvc_instantiate);
 /* Wake the sleeping khvcd */
 void hvc_kick(void)
 {
-	hvc_kicked = 1;
-	wake_up_process(hvc_task);
+	struct task_struct *task;
+
+	WRITE_ONCE(hvc_kicked, 1);
+	/*
+	 * Order hvc_kicked = 1 before reading hvc_task so a concurrent
+	 * hvc_init() startup cannot miss the kick; pairs with
+	 * smp_store_release() / wake_up_process() in hvc_init().
+	 */
+	smp_mb();
+	/* Pairs with smp_store_release() in hvc_init(). */
+	task = smp_load_acquire(&hvc_task);
+	if (task)
+		wake_up_process(task);
 }
 EXPORT_SYMBOL_GPL(hvc_kick);
 
@@ -1014,6 +1025,7 @@ EXPORT_SYMBOL_GPL(hvc_remove);
 /* Driver initialization: called as soon as someone uses hvc_alloc(). */
 static int hvc_init(void)
 {
+	struct task_struct *task;
 	struct tty_driver *drv;
 	int err;
 
@@ -1035,10 +1047,10 @@ static int hvc_init(void)
 
 	/* Always start the kthread because there can be hotplug vty adapters
 	 * added later. */
-	hvc_task = kthread_run(khvcd, NULL, "khvcd");
-	if (IS_ERR(hvc_task)) {
+	task = kthread_create(khvcd, NULL, "khvcd");
+	if (IS_ERR(task)) {
 		printk(KERN_ERR "Couldn't create kthread for console.\n");
-		err = PTR_ERR(hvc_task);
+		err = PTR_ERR(task);
 		goto put_tty;
 	}
 
@@ -1048,6 +1060,10 @@ static int hvc_init(void)
 		goto stop_thread;
 	}
 
+	/* Pairs with smp_load_acquire() in hvc_kick(). */
+	smp_store_release(&hvc_task, task);
+	wake_up_process(task);
+
 	/*
 	 * Make sure tty is fully registered before allowing it to be
 	 * found by hvc_console_device.
@@ -1057,8 +1073,7 @@ static int hvc_init(void)
 	return 0;
 
 stop_thread:
-	kthread_stop(hvc_task);
-	hvc_task = NULL;
+	kthread_stop(task);
 put_tty:
 	tty_driver_kref_put(drv);
 out:
-- 
2.56.1.987.g2ec0ab4260-goog

