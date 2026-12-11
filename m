Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973259;
	b=cWesvpA/gqaLyZtSHA81NlLXFo9S97TOcYvsxXLPAgBbqqNvy1xZgDoVwhlyn0gVzzy/
	 YoUhTcam7DswLyq+FJHEGQwIDmnhkfhexWHFThGAB1WaRDjPmKaQCcJQWX1Ikc2oM19PN
	 +XDr8sAw2Ya2y5WFUmj+v10xuT3N02tnsLWcjfkNE7ZW0wM/MhzrGRk7ZFHEHLa/1/aax
	 NjbejnV6S7aC3gDkiGK8XpqJEqowpEzADPtkvS+PfMsslMrZIV0bB0XXRfZZDJK9baQMG
	 oUVRTMW71v08M8taG09JEPL5T3kXEip8mmHUuKdWFT4oGZ01pwAyijMHe0dehc2PMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973259;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B8KL6QqQVsOCEM083LkOj2+0zftFrkk+w9TFivV6AAc=;
	b=z7QmmEUTsLod1P10yu2SZRcSP1/K8weoP/qGjMu8afJKRnm4U/fpXebVmFcI8jiJsCtx
	 awWp08qfjB3+5UkkpA9i1xlE4Lb6ekviGkzKZ0ptqD6iYMyhBM1LAi54rRaTVZB7Qckn6
	 z98wzDYnq5xqhVBtwT288+KqLxou4rxMazu7Ez07rPrHt1N/TSQOJhNdurlqDShQ6rCnF
	 Nbk5YcjkhD9uM1/GK11VimHKH99SOVt9M/VZ0hKzpkQ5+AJt6GsCeTRxpz2aOo3iUUZ8f
	 cFMnzbN+yOQVu/zUgeIuGx7gyOvqgCildy8HPViwk4iNo5W0w5KYmOh37mjwb1IlLJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UgUXt8yI;
	arc=none smtp.remote-ip=91.218.175.19
Received: from mta0.migadu.com (out-19.mta0.migadu.com [91.218.175.19])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E19606A325
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 07:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E19606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UgUXt8yI
X-Envelope-To: llvm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9e1nE8O5cReqjHC/E4OHEHRBI/vlpJaP/E1jot/ydHo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796973255; v=1; x=1797578055;
 b=UgUXt8yIyTkHAcHXTPQPQHZHZX5bI06O7yznuQmQRq2TEc4kzwj2GTc4owKf+/jfgENycgh6
 06a2r489Ok2Zs9lY/zxnf7H9OOYtrxqfh2v4G8s/9YMn3wrp4w2RvbpTjdH5y2ztoz8iXtp3dLu
 br+0INy3PNr3QG8FzFdaNuOI=
X-Envelope-To: llvm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 86e8e30ebdfc9a1e;
	Fri, 11 Dec 2026 07:14:15 +0000
X-Mizu-Trace-ID: 86e8e30ebdfc9a1e
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Muchun Song <muchun.song@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Brian Geffon <bgeffon@google.com>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH] mm/memcontrol: migrate lru_gen mm for every task in the taskset
Date: Fri, 11 Dec 2026 15:13:57 +0800
Message-Id: <20261211071357.3145640-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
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

From: Ridong Chen <chenridong@xiaomi.com>

mem_cgroup_lru_gen_attach() only looks at the first thread group leader
in the taskset and moves its mm to the destination memcg's lru_gen
mm_list.  This assumes a taskset contains a single process, which holds
for writes to cgroup.procs but not for writes to cgroup.subtree_control
on cgroup v2: cgroup_update_dfl_csses() migrates every process in the
subtree with a single taskset.

The other mms stay on the old memcg's mm_list, and mm->lru_gen.memcg
keeps holding a css reference to it:

 - "echo -memory > cgroup.subtree_control" offlines the child memcgs,
   but all of them except the one of the first leader remain dying
   until their processes exit.

 - "echo +memory > cgroup.subtree_control" leaves the new child memcgs
   with empty mm_lists, so their aging never walks the page tables of
   the processes they own.

Reproduce with 8 children of a cgroup, each running one sleeping
process:

  # echo -memory > p/cgroup.subtree_control
  # grep dying_subsys_memory p/cgroup.stat
  nr_dying_subsys_memory 7

and after "echo +memory", aging through debugfs lru_gen walks page
tables for only one of the 8 new children.

The mm owner is not necessarily the thread group leader either, e.g.
after the leader exits mm_update_next_owner() hands the mm to another
thread.  Visit all tasks in the taskset and let the mm owner migrate the
mm, so the check against mm->owner keeps each mm migrated once.

This was the only user of cgroup_taskset_for_each_leader(), remove it.

Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
 .clang-format          |  1 -
 include/linux/cgroup.h | 17 -----------------
 mm/memcontrol.c        | 23 ++++++++++++-----------
 3 files changed, 12 insertions(+), 29 deletions(-)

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
index f3c65991acac..aa64f3af499a 100644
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
index a05d9a8baa1b..4269908be6a3 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4763,17 +4763,18 @@ static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset)
 	struct task_struct *task;
 	struct cgroup_subsys_state *css;
 
-	/* find the first leader if there is any */
-	cgroup_taskset_for_each_leader(task, css, tset)
-		break;
-
-	if (!task)
-		return;
-
-	task_lock(task);
-	if (task->mm && READ_ONCE(task->mm->owner) == task)
-		lru_gen_migrate_mm(task->mm);
-	task_unlock(task);
+	/*
+	 * The taskset can contain many processes, e.g. when the controller
+	 * is enabled or disabled in cgroup.subtree_control. Migrate the mm
+	 * of each of them. Check all tasks rather than only the leaders,
+	 * as the mm owner can be another thread after the leader exits.
+	 */
+	cgroup_taskset_for_each(task, css, tset) {
+		task_lock(task);
+		if (task->mm && READ_ONCE(task->mm->owner) == task)
+			lru_gen_migrate_mm(task->mm);
+		task_unlock(task);
+	}
 }
 #else
 static void mem_cgroup_lru_gen_attach(struct cgroup_taskset *tset) {}
-- 
2.34.1

