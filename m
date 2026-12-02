Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186363;
	b=aPKEOXCBYapBP8m4iJZzm10D0/aOMF6utXaaJVs5+FlsasRYLCYbC/X49Ur/DF1BN5oU
	 BOgXGckX6sktc8flz5BL/SkJeVS5bBFKHgovTuqOe6xSh36B+ZNrJdceiRyZbSqdvzJQm
	 xwmSVNMggkhcO/vFHsN42Y6lSlufa9ngt1TEXGKCbTUk4WmL0gVQ7S5Dw/feHRSDGT01B
	 aKb3MaMT3fszHEehJkoCMY+5DrmQ8DNRn0FxKDA1mudfhsPk92j5Nid+VSOMzMfNbJwHc
	 wxBQhHoPnJpBaLx0aARC6fuwbzdIlMNBwnF/6oPavE46cRCVKQAabNAe4O2QZLpxvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hKdTwLX+z/XCuiyq8+z2O5H4wxcwOmx5rROUzzLaZAg=;
	b=OzDz1yOntAE9lnEfeuqxMjUOzcPMhbEfI0fCqiDY8fI38bjdeFP7/g/Fl+WbDWhyFubr
	 BYTOYDB/5pW0l/tw1MMHbZnCwHN+5cV/oxDhrkzTUKzNdphRIyYgt27JKXXgPoUNkFwfq
	 4hV5qWgarptVm5VuapG2+9BvOjgpGvXt4pMT16XGpTWPNUjOyyj2HRciAwuX5QeVMQSDj
	 XTiMAo/gF1biqRSvxSxHyJaXYO/96h35KsxhZkMb8Na2S34M3Liktb/PyJVJNztVgDqTK
	 RhngmldZMECfFTsDhpH/XBRt69uzML4c04a48Nmva6352j996lm4BM7XxeNL1378OGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ak+zantA;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F206606A322
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 04:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F206606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ak+zantA
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cc89e86e9eso15418476b6e.3
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 20:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796186361; x=1796791161; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKdTwLX+z/XCuiyq8+z2O5H4wxcwOmx5rROUzzLaZAg=;
        b=ak+zantAlnpY7TU+LaMDvnVFfDT4N4lchpXHyVvWELX7RIAhDJaFUtCnlC9OW0Kbux
         RFeFmm1LLSdL86VLQzLF8zIxl+dS/66HaXtNnJvnEQFjde5/lBSeROkaZZP7voQRjmOT
         9LT1+nw8nb0ZavmTE0lwG0uuO8FsXbICX4zYAhxYc2iSli2IOVsrYPT3kABJcuADzPpW
         eOuw/kB1A2EJbsyAMc3yLHqHubcq7bALiF5JRpWjhCSrHDNrMHsjX6u01Z5zv7Y75DcA
         zsm8mNJwgR+ZKdfvJDLf9okh7WT0qvNzXWuIC2EvLk0rrmePZFZolOMtVzkEFe7Pvv4e
         HizA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186361; x=1796791161;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKdTwLX+z/XCuiyq8+z2O5H4wxcwOmx5rROUzzLaZAg=;
        b=f4AffW2D618QXjtQbpp/NuL9vTqTqWuTioKJ/KixgmIE5hcBr8nTjxuJt3rRcKrlwS
         CG/YqpgZr0brqg1ynb67ICXrpMyRqTPA2yFsBNeD8dvwI5HOz+unoHmbKnQtopR0g47a
         OsjE3ovmr3vPSzhDCSoLzxK96gejzcgRHexYmJasd6kPYj9lXu70qPd+otcVp+IWBHBa
         iR0sXnW0dbkJzolnBYtbDwsGDrQpRWNjp2kkMcgvuTses0lICr2D6ocPPkuPD4R6H99M
         3/++Is+dU0ZhDTqnIE93LDbi+ffBHq38vTml2clsyL4ORW4GJL+eTrUsR0fnRl7rb1Mx
         ya2g==
X-Forwarded-Encrypted: i=1; AL+hErGcZMAyQYd5UvzRDuEtHwdL7TSiYgDUick/L5Pj1kp55fQQhvh9xOelyQKcT+gNOKoUwCvd@lists.linux.dev
X-Gm-Message-State: APuU4Z+xJ7eJgn3GCEMCXoYRuX0z0Ws5wTB8uNJVbskm0J5hBlg8hfo+
	gkYs9bVUrpHRR9vwmSQlNq7CK63NQx3YHwg1c5LaA5CaVawfpiBhXKbQABvNOm0ky0UbMvegJjw
	XqMr0GvIds+DC5Q0iz4WOkg==
X-Received: from iobn6-n2.prod.google.com ([2002:a05:6602:c6c6:20b0:9e8:de6c:a5a3])
 (user=jenhaochen job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10d2:b0:4e5:c2b4:33a3 with SMTP id 5614622812f47-57a0be9d008mr45408679b6e.45.1796186361347;
 Tue, 01 Dec 2026 20:39:21 -0800 (PST)
Date: Wed,  2 Dec 2026 04:39:11 +0000
In-Reply-To: <20261202043911.2556266-1-jenhaochen@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261202043911.2556266-1-jenhaochen@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202043911.2556266-3-jenhaochen@google.com>
Subject: [PATCH v2 2/2] mm/zsmalloc: pass payload location to obj_write()
From: Jenhao Chen <jenhaochen@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Brian Geffon <bgeffon@google.com>, minchan@google.com, 
	liumartin@google.com, benwei@google.com
Content-Type: text/plain; charset="UTF-8"

obj_malloc() already walks to m_zpdesc, computes m_offset, and checks
ZsHugePage(zspage) before encoding (m_zpdesc, obj_idx, zspage->class)
into obj; it also re-derives size_class from pool->size_class[] even
though every caller already has it.  obj_write() then immediately decodes
obj via obj_to_location(), recomputes class->size * obj_idx, and re-checks
ZsHugePage(zspage).  Both helpers are also left out of line by Clang 22
and GCC 15 (obj_write.isra.0), adding two calls per store (one inside
class->lock).

Pass size_class and an optional struct obj_loc *loc (zpdesc and payload
offset past ZS_HANDLE_SIZE for non-huge zspages) to obj_malloc(), pass
(loc.zpdesc, loc.off) directly to obj_write(), and mark both helpers
__always_inline.  Add VM_WARN_ON_ONCE(class->index != zspage->class) to
guard the caller-supplied class.

The location handoff and __always_inline are paired because passing &loc
out of line spills loc to the stack (+1.7 insns/pair on Clang -O2), while
forcing __always_inline without struct obj_loc fails to CSE across the
lock calls on GCC 15 (+3.7% cycles, +139..243 B extra .text).  With
__always_inline, @loc is a compile-time constant at every call site
(scalarized in zs_store()/zs_store_slow() and folded away when NULL in
migrate_zspage()).

Locking is unchanged: obj_write() already decoded the local obj returned
by obj_malloc().  On the fast path the location stays stable under
class->lock until zspage_read_lock() takes over; on the slow path the
zspage is unpublished until insert_zspage() and SetZsPageMovable() run
after obj_write().  In migrate_zspage(), src_zspage and dst_zspage come
from the same class in __zs_compact().

mm/zsmalloc.o sizes (delta vs patch 1; trades modest net .text growth for
a faster zs_store()):

  Build                   zs_store()          net .text   bloat-o-meter
  arm64  Clang 22 -O2       940 -> 1,360 B    +712 B      +1.96%
  arm64  Clang 22 AFDO      940 -> 1,360 B    +728 B      +2.03%
  x86_64 Clang 22 -O2       622 ->   993 B    +396 B      +2.66%
  x86_64 Clang 22 AFDO      850 -> 1,200 B    +268 B      +1.83%
  x86_64 GCC 15   -O2       540 ->   885 B    +281 B      +2.10%

Steady-state zs_store() + zs_free() benchmark (delta vs patch 1; same
setup, 4K pages, chain size 8, CONFIG_DEBUG_VM=n; arm64 insns via QEMU,
x86_64 native on AMD EPYC 7B13, n=15 interleaved runs without retpoline
thunks):

  Build                   insns/pair  pair cyc   zs_store cyc   pool grow
  arm64  Clang 22 -O2     -5.4%       -          -              -
  arm64  Clang 22 AFDO    -5.4%       -          -              -
  x86_64 Clang 22 -O2     -5.8%       -5.1%      -6.4%          -3.7%
  x86_64 Clang 22 AFDO    -6.0%       -4.0%      -5.4%          -5.4%
  x86_64 GCC 15   -O2     -3.3%       neutral    neutral        -2.4%

Signed-off-by: Jenhao Chen <jenhaochen@google.com>
---
 mm/zsmalloc.c | 66 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 39 insertions(+), 27 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 5f4e589..3e660a0 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -261,6 +261,17 @@ struct link_free {
 	};
 };
 
+/*
+ * Payload location handed from obj_malloc() to obj_write().  @off is past
+ * the inline handle for !ZsHugePage() zspages and may equal PAGE_SIZE, in
+ * which case the payload starts at offset 0 of get_next_zpdesc(@zpdesc).
+ * Valid only while the zspage is pinned or unpublished.
+ */
+struct obj_loc {
+	struct zpdesc *zpdesc;
+	unsigned long off;
+};
+
 static struct kmem_cache *zspage_cachep;
 
 struct zs_pool {
@@ -1190,19 +1201,10 @@ void zs_obj_read_sg_end(struct zs_pool *pool, const struct zs_handle *handle)
 }
 EXPORT_SYMBOL_GPL(zs_obj_read_sg_end);
 
-static void obj_write(struct size_class *class, struct zspage *zspage,
-		      unsigned long obj, const void *src, size_t size)
+/* Always inlined so (zpdesc, off) stay in registers across zs_store(). */
+static __always_inline void obj_write(struct zpdesc *zpdesc, unsigned long off,
+				      const void *src, size_t size)
 {
-	struct zpdesc *zpdesc;
-	unsigned long off;
-	unsigned int obj_idx;
-
-	obj_to_location(obj, &zpdesc, &obj_idx);
-	off = offset_in_page(class->size * obj_idx);
-
-	if (!ZsHugePage(zspage))
-		off += ZS_HANDLE_SIZE;
-
 	if (off + size <= PAGE_SIZE) {
 		/* this object is contained entirely within a page */
 		void *dst = kmap_local_zpdesc(zpdesc);
@@ -1241,19 +1243,20 @@ size_t zs_huge_class_size(struct zs_pool *pool)
 }
 EXPORT_SYMBOL_GPL(zs_huge_class_size);
 
-static unsigned long obj_malloc(struct zs_pool *pool,
-				struct zspage *zspage, struct zs_handle *handle)
+/* Always inlined so @loc folds at compile time (NULL in migrate_zspage()). */
+static __always_inline unsigned long obj_malloc(struct size_class *class,
+						struct zspage *zspage,
+						struct zs_handle *handle,
+						struct obj_loc *loc)
 {
 	int i, nr_zpdesc, offset;
 	unsigned long obj;
 	struct link_free *link;
-	struct size_class *class;
-
 	struct zpdesc *m_zpdesc;
-	unsigned long m_offset;
+	unsigned long m_offset, payload_off;
 	void *vaddr;
 
-	class = pool->size_class[zspage->class];
+	VM_WARN_ON_ONCE(class->index != zspage->class);
 	obj = get_freeobj(zspage);
 
 	offset = obj * class->size;
@@ -1267,12 +1270,15 @@ static unsigned long obj_malloc(struct zs_pool *pool,
 	vaddr = kmap_local_zpdesc(m_zpdesc);
 	link = (struct link_free *)vaddr + m_offset / sizeof(*link);
 	set_freeobj(zspage, link->next >> OBJ_TAG_BITS);
-	if (likely(!ZsHugePage(zspage)))
+	if (likely(!ZsHugePage(zspage))) {
 		/* record handle in the header of allocated chunk */
 		link->handle = (unsigned long)handle | OBJ_ALLOCATED_TAG;
-	else
+		payload_off = m_offset + ZS_HANDLE_SIZE;
+	} else {
 		zspage->first_zpdesc->handle =
 			(unsigned long)handle | OBJ_ALLOCATED_TAG;
+		payload_off = m_offset;
+	}
 
 	kunmap_local(vaddr);
 	mod_zspage_inuse(zspage, 1);
@@ -1280,6 +1286,11 @@ static unsigned long obj_malloc(struct zs_pool *pool,
 	obj = location_to_obj(m_zpdesc, obj, zspage->class);
 	record_obj(handle, obj);
 
+	if (loc) {
+		loc->zpdesc = m_zpdesc;
+		loc->off = payload_off;
+	}
+
 	return obj;
 }
 
@@ -1295,7 +1306,7 @@ static noinline int zs_store_slow(struct zs_pool *pool,
 {
 	struct size_class *class = lookup_size_class(pool, size);
 	struct zspage *zspage;
-	unsigned long obj;
+	struct obj_loc loc;
 	int newfg;
 
 	zspage = alloc_zspage(pool, class, gfp, nid);
@@ -1307,8 +1318,8 @@ static noinline int zs_store_slow(struct zs_pool *pool,
 	 * can allocate the object and copy data before taking class->lock
 	 * and without zspage_read_lock().
 	 */
-	obj = obj_malloc(pool, zspage, handle);
-	obj_write(class, zspage, obj, src, size);
+	obj_malloc(class, zspage, handle, &loc);
+	obj_write(loc.zpdesc, loc.off, src, size);
 
 	spin_lock(&class->lock);
 	newfg = get_fullness_group(class, zspage);
@@ -1345,7 +1356,6 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 	     size_t size, gfp_t gfp, const int nid)
 {
 	struct size_class *class;
-	unsigned long obj;
 	struct zspage *zspage;
 
 	if (WARN_ON_ONCE(!valid_unallocated_handle(handle)))
@@ -1363,14 +1373,16 @@ int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 	spin_lock(&class->lock);
 	zspage = find_get_zspage(class);
 	if (likely(zspage)) {
-		obj = obj_malloc(pool, zspage, handle);
+		struct obj_loc loc;
+
+		obj_malloc(class, zspage, handle, &loc);
 		/* Now move the zspage to another fullness group, if required */
 		fix_fullness_group(class, zspage);
 		class_stat_add(class, ZS_OBJS_INUSE, 1);
 		zspage_read_lock(zspage);
 		spin_unlock(&class->lock);
 
-		obj_write(class, zspage, obj, src, size);
+		obj_write(loc.zpdesc, loc.off, src, size);
 		zspage_read_unlock(zspage);
 		return 0;
 	}
@@ -1676,7 +1688,7 @@ static void migrate_zspage(struct zs_pool *pool, struct zspage *src_zspage,
 		}
 
 		used_obj = handle_to_obj(handle);
-		free_obj = obj_malloc(pool, dst_zspage, handle);
+		free_obj = obj_malloc(class, dst_zspage, handle, NULL);
 		zs_object_copy(class, free_obj, used_obj);
 		obj_idx++;
 		obj_free(class->size, used_obj);
-- 
2.56.1.911.g883d8bcb20-goog

