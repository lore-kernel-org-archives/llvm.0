Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997384;
	b=4TtbtYeLqrM+YnhFyUcyOkaPSCCyGvdCCA9BqTjVvMSXUSVwoqWs1/k3zQ7v5sysZnnV
	 m1YdyLUknPjQ0aMQa7ABWjdtNyw9E7QNv5oCszsejYPO3F3e9/45cbYIHvElkW94MQLZS
	 wM1xhWzOSA0zJKyOh08MHo6hc3d13U76v3Ng6/4Hyuw9Kvbw0ZSbnGtz6aWfdx+0gDCuk
	 vtB1Di0vmYFAxyfNr99sQKhSYx0P9dLv3VI+5tFostEjYacrjbWbCFgaCtrH+qmyf4h8G
	 AWa8KdJzYEf3Qw4fozXoJGK1tyL0f9fQ/583i8nAvAARvLD4QjCqqkUI/kwPglMXvoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
	b=lC+t5NVRyCtfShnUfloT687IGGPtJkwk+T/dnRFt6ThZfihelZCVtY9s8cDNW1hU201l
	 W0cVj3j+R5buv+hFlC27SN0wi21h35jRU+6+6b0gQ1IR41c3mbZKszuePdM0mP9aUGzG9
	 Wq05JOIvhceGL4/oTjdaF6CO/ND0XrEY3FsjI5UBPvKGYTlnC3vJAvSJwx4hEvnBF2lr4
	 TujOX4GboiryL814hUzbAFb9sCbOYOT+M4JiiKNFu3hLxsEuoTfScUETxVsvV7SKC1cJ/
	 m/NkYrTh5qgalwD7W7D5zsYPgtTNkQkyNfud3ohPcIV5xoVizDpXCJ+H9DzKrAAMu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SfCuFFGS;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71A6606A325
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E71A6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SfCuFFGS
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so206480a91.1
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997383; x=1797602183; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
        b=SfCuFFGS9A0dIEIdKtOhVXq6zpZjUdC4obc3EPl+dC5uquElJ545JnBUDioQbk+BqF
         Rd9DEHaSENIKVPmHqKacNQtTegUoPauIYSu2CXrQaCd0BoYIPqYzOJDdHCMAtDoPCq9U
         aUH4UG7gKSu8u5aRVyxioujycomqLE+WPlh80HomOu9jo7JUA2xoUidNH0el2HSsUG2d
         IIVmHXLpaB8l4q9vgYArm27BDbv7PRFqWhG5Mj4CjGyC6uzFYUXqdsq/PeLuaqOGF/Pk
         g+kYwv1myks0yabOwkCBa8p8eby3iozQkcExCjfCe8jNZkzVxc/t3GinF1l/QM7pAVpb
         AA5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997383; x=1797602183;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kzSyh5U73d+flDTGwd7lqphr/pqW+z06y2Zsy9XpYB4=;
        b=y9jsKIrQasIYokzISTdeX1yhj661fmKZjZMxju6pqQf+/cxDjgIzjkN3MS+d/3PTc6
         vDUnNhiGj15ldtXwQhzdPqhGO02E3HrH8O40cdmiCB4lOpMUFEvDBA0kULnz+DzT8DSG
         I4ZZmCSshRpvU1vdM/hja6PkYSeFd5fbwOXhq7pg8a4QGFdVIxLTu0/eHNcDDgX3iZ5z
         8+lQr9QyvhEA+yRtV0E+o+sL2rtKmB+tMfolxKnUgq4LJGEgO4vkuIi99Mo63CvgpdB1
         Mc9wUclvQz3vzUvScQby8W34UsCIwl8U9QGar2oJTULuQ09ggV7M9qpMCJLCpSqOrQA9
         18zw==
X-Forwarded-Encrypted: i=1; AL+hErFjtPiUlMR9CREXQdJZMgFBsR3U4opVSy5ClV2mMDgSo/DzNESoE2pDzI58XuzUP4DDdZW9@lists.linux.dev
X-Gm-Message-State: AB4q+uFiCJW8gA5c66/J13w/d2grvxgrFrzrO9iOg9/dFtfWPZ4xw2iw
	SEkpbauzU0dskoVayoZZZ9yNWUfC0WFMrtei2jG/pNm/lxXsiPIDxzTU
X-Gm-Gg: AZFdTZcNsYOy2k9B0x4sYrKBLJjLwSVbxP4R5POA/E2z601KN20uFXlSjvZE9fCBKK2
	t5f2PlM+rcVQ1HVW69Hw7u//XTzbvJueIIzvliMxdxOS9QsJHyL1OuaTH2/bS9qu9sy3dnsl6ln
	JV9AKQoCQ4DtkOdzhBeIcZRKInh5Sh5TrB91PXfzdR8ng17IzdcUySTu+HdxWyL8kEeud4du7r4
	h+OBsqu6+uPHGZACNpzJ39deAmA2pIKv2Ht+/xfLktJll1GF67/JRisVhszXq7d41J7KBT7LKCe
	R6QB2MXoYioCntyTo3gH1UGZfqXOIx8ME+llIwaTguPVHaVGZDUaRwKcYClCo3BzwlQfZb9hDJm
	9afcEkiTqUgnd2CeEPGdmMMrEgt0qNy8HnAb4SaEO7ccNRtHdpGYEzWWtSEG0lFWBqcynvc7HPG
	wKYQN5mV+JC+0/YDAYhhrL+fl+KhXtNbGbIgPPgkHAksCXKG1f54o7UtbqB0AoQXkhH61ltDJwH
	QJJS0O7NqAlKETLlE+/TCC5Zs9/S40KOuFvIm09ezMMQFKcQgWuzuDSwZG6vwSRfBWfltsp1G9T
	g1bEEPLA41FiGbLj/Df0a0hoVXa0nsbOU8CIRMO+Br4PR1eK/CsmHWn3z8t5VKPZ+iMPYgx1lky
	K2Q3osZget6CkadxcWXtQX4SK3k9RPilHWDiTDAXXv+C8EhURww85Oz162fWRJg==
X-Received: by 2002:a17:90b:35c7:b0:3b0:b35e:b373 with SMTP id 98e67ed59e1d1-3b8ba1c56bcmr2258673a91.4.1796997382962;
        Fri, 11 Dec 2026 05:56:22 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm3929780a91.5.2026.12.11.05.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:22 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 12 Dec 2026 00:49:44 +1100
Subject: [PATCH v2] mm: multi-gen LRU: migrate every mm owner on memcg
 attach
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-mglru-memcg-attach-fix-20261112-v2-1-7e96cdd85f8a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NwQrCMBBEf6Xs2YUmFFv9FfGw2axNxERJ0iKU/
 ruJgsc3M7zZIEvykuHcbZBk9dk/YwV96IAdxVnQ28qge31USmkM8yMtGCTwjFQKscObf+O/Hy0
 PJzsNYz8xVMsrSe2/D5frj/Ni7sKladvCUBY0iSK7FgXKRRLs+wdn6QArnAAAAA==
X-Change-ID: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
 Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brian Geffon <bgeffon@google.com>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, cgroups@vger.kernel.org, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Xueyuan Chen <xueyuan.chen21@gmail.com>, 
 Ridong Chen <ridong.chen@linux.dev>, Tejun Heo <tj@kernel.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 llvm@lists.linux.dev, Ridong Chen <chenridong@xiaomi.com>, david@kernel.org, 
 rppt@kernel.org, vbabka@kernel.org
X-Mailer: b4 0.16.0

When a task moves to another memcg, MGLRU should move the mm it owns to
the new memcg's mm list.  mem_cgroup_lru_gen_attach() only checks the
first thread-group leader in the taskset, though.  A taskset can have
several processes, e.g., when +memory is enabled on a parent, or no
leader at all if the leader has exited.  An mm missed this way stays on
the old list, so the new memcg's aging doesn't walk it, and it keeps the
old memcg alive after its memory controller is disabled.

Walk the whole taskset and migrate each mm on finding its owner.  As
Xueyuan suggested, cache the thread group of the last owner found so
that later tasks in that group can skip task_lock().  Compile the walk
only when MGLRU supports page table walks, since lru_gen_migrate_mm()
is empty otherwise.

Remove cgroup_taskset_for_each_leader(), which now has no callers.

In an x86_64 QEMU/KVM microbenchmark, moving a 256-thread process via
cgroup.procs took 27.36 us, up from 25.41 us on the unpatched kernel
(7.7%).  For a single thread the increase was about 52 ns (2.8%).

Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Suggested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
Tests passed on x86_64 QEMU/KVM.

Changes in v2:
- Cache the thread group after finding the mm owner, as suggested by
  Xueyuan Chen. This reduced the 256-thread cgroup.procs write latency
  from 32.44 us in v1 to 27.36 us in the same run (15.7%).
- Drop the unused cgroup_taskset_for_each_leader() macro and its
  .clang-format entry, as suggested by Ridong Chen.

v1:
https://lore.kernel.org/linux-mm/20261112-mglru-memcg-attach-fix-20261112-v1-1-4c3c707ba922@gmail.com/
---
 .clang-format          |  1 -
 include/linux/cgroup.h | 17 -----------------
 mm/memcontrol.c        | 25 +++++++++++++------------
 3 files changed, 13 insertions(+), 30 deletions(-)

diff --git a/.clang-format b/.clang-format
index 395292ab2ac6..f468d47affe5 100644
--- a/.clang-format
+++ b/.clang-format
@@ -123,7 +123,6 @@ ForEachMacros:
   - 'btree_for_each_safel'
   - 'card_for_each_dev'
   - 'cgroup_taskset_for_each'
-  - 'cgroup_taskset_for_each_leader'
   - 'cpu_aggr_map__for_each_idx'
   - 'cpufreq_for_each_efficient_entry_idx'
   - 'cpufreq_for_each_entry'
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 2afb4cb2bb4f..a847ccf49422 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -364,23 +364,6 @@ void css_task_iter_end(struct css_task_iter *it);
 	     (task);							\
 	     (task) = cgroup_taskset_next((tset), &(dst_css)))
 
-/**
- * cgroup_taskset_for_each_leader - iterate group leaders in a cgroup_taskset
- * @leader: the loop cursor
- * @dst_css: the destination css
- * @tset: taskset to iterate
- *
- * Iterate threadgroup leaders of @tset.  For single-task migrations, @tset
- * may not contain any.
- */
-#define cgroup_taskset_for_each_leader(leader, dst_css, tset)		\
-	for ((leader) = cgroup_taskset_first((tset), &(dst_css));	\
-	     (leader);							\
-	     (leader) = cgroup_taskset_next((tset), &(dst_css)))	\
-		if ((leader) != (leader)->group_leader)			\
-			;						\
-		else
-
 /*
  * Inline functions.
  */
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 84f4a8fd4d16..6879dffa783a 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4762,27 +4762,28 @@ static void mem_cgroup_exit(struct task_struct *task)
 	task->objcg = NULL;
 }
 
-#ifdef CONFIG_LRU_GEN
+#ifdef CONFIG_LRU_GEN_WALKS_MMU
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
 {
 	struct task_struct *task;
 	struct cgroup_subsys_state *css;
+	struct signal_struct *last_signal = NULL;
 
-	/* find the first leader if there is any */
-	cgroup_taskset_for_each_leader(task, css, tset)
-		break;
-
-	if (!task)
-		return;
+	cgroup_taskset_for_each(task, css, tset) {
+		if (task->signal == last_signal)
+			continue;
 
-	task_lock(task);
-	if (task->mm && READ_ONCE(task->mm->owner) == task)
-		lru_gen_migrate_mm(task->mm);
-	task_unlock(task);
+		task_lock(task);
+		if (task->mm && READ_ONCE(task->mm->owner) == task) {
+			lru_gen_migrate_mm(task->mm);
+			last_signal = task->signal;
+		}
+		task_unlock(task);
+	}
 }
 #else
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
-#endif /* CONFIG_LRU_GEN */
+#endif /* CONFIG_LRU_GEN_WALKS_MMU */
 
 static void mem_cgroup_kmem_attach(struct cgroup_taskset *tset)
 {

---
base-commit: 067c5c24cef23d913b67eaaf71ae67e7169a6620
change-id: 20261112-mglru-memcg-attach-fix-20261112-7dc49d84708c

Best regards,
--  
Aveline Noir <jm5905938@gmail.com>

