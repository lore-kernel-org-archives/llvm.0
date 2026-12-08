Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773187;
	b=TDBmUeWPfnBJmLAsljklDqxaWVp8/HJd8+NU1SrtAaeJbldfotPST1WG6wTnFZXAHFlz
	 QYDWCakiyn2v2tOwewVtZZa7T+iyHw/TfqU5gUx0FQeNbrUDQcIAvMMJerP+UyuQCGhj2
	 qI1kjlDS7F+exQwHJXe2OYdZxoHNb2gSuixXzF9kuBhDY/C0lg/xH/HejH2b0k7G8+f/+
	 J4LeosD++/TEBF9UMuKJ2YdPq4Sr/8XFuxeglwo7iYQjRF3Ibw5KR/5iv34JEFCZZvzPC
	 Ar6GX+r+0qd0A0326D8plecXbqiPuxgX0sBUF6/aV34YXtMnifcZjy3QU8F2puM3pEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4s1T3LJI60RIH92KKYo6I8Q13GA9LXW0Mrx0uQgkKGg=;
	b=3nER96mAXBjyCdOd3ZdYB2Twf51T2Q9IIcLvURoIe4AHVBFYfvM0v6zqXcw/cNYDRAqe
	 RyASyRrHUunept/N9B0DAoAqtwk16KOWmXA7FuVy0oUl7lXm2eIRHwFEeiD7n84Wmbdpo
	 n8LEOgxYQpm2urHUQt5RrBkeYRw1Pv+h6n6e7IhtX+m5TLiLjhkLEiYgWeoL9txToYyIj
	 029M0HJdGhAEOFmj3TwcdNrcUKZcJCnXab26Xhc6LiCeuTo+OEhYM2s4e6xgPIC1EnhWp
	 uOAP84XxvcUO0ixtDuLt6R/G4Wc522HvZTfeqkPURxnrIW8nF0m2M5H5Px5jQMeiLNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RArlTsSW;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA01E606A31D
	for <llvm@lists.linux.dev>; Tue,  8 Dec 2026 23:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA01E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RArlTsSW
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20dc236b7so3425455ad.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 15:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773186; x=1797377986; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4s1T3LJI60RIH92KKYo6I8Q13GA9LXW0Mrx0uQgkKGg=;
        b=RArlTsSWEGZYMZKjO2PQb5cOfhZopszC71McFx4fKooqJsW3KLn45rY58scPtuGMC2
         1wB2924tz3P6UV/026pfLZnWEpqHj3J4iWFT7eVQ154ToVmvk4J6T/SL14D/WKa1kSlC
         TvY4a4qG4qyZ8himLKt6816SVGzKPTiXNAoWNmBdmTNZ9KOjTTLmw/hDSPufoOotsyQh
         SHn3ZPb4qDVeoPJ7ku+qwkyNVqIY7tPTxy0xbdXIBqg3gZNZT/O3VkicMRfNgdgAXvQH
         J6ZW5gaVY7lMqGJkaV6qbime0eK+fktbn1qKUc2w6u5dWL8mIqcxflWAAzwHI9F672dg
         q5KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773186; x=1797377986;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4s1T3LJI60RIH92KKYo6I8Q13GA9LXW0Mrx0uQgkKGg=;
        b=1LfHUZ7tbACMYwV/Xhk9KMhmUS4CM8Zd5Tw7Q+Gsx20vhKV+8w9gPslugLDg9WaX+Q
         uH9PEOvw3RpvG88TFOvQuooo0b2LLiMyNMEo+ubjXjV9EgP1L7xzFHruv8Of5zPONlIB
         4qxJwdoSDjarjPnl18rS5/GjJfxYvTrPDdwcsEjY0Te5I9fVneLy87Z29beB7G27OH8t
         d01xiBSfpTzLz8+vqsIdN90COpFoWkzch9BDY4yuHZFQ93bbWZeUTnuzGaLOdbmuQMd6
         ary3JaYC2+ssibZqsTJe9B6PHhvoh2xFpQ4XDs7YhMdrbGXx/z6k/S5OwRWhq11eG3DC
         lE9Q==
X-Forwarded-Encrypted: i=1; AL+hErGgiYECiPYcC5Pr7v5LNGQGPF623EpnHjmgDDD6W/4XLgRI0WKc/Z4fTvVED9XxoO+yVoQJ@lists.linux.dev
X-Gm-Message-State: AB4q+uEPy6fWCimf5iYANZfd9YK4QkEwLetdO5jXcplMUUaG94ssuYwW
	r4JnZmhK5dYVNDoh4vb8bvPa61R4A0FLO1/qE/YqCtad6uU/0FmDw7vK8MMRDzzXPaBX8BExvjZ
	Bbg==
X-Received: from pjbmu1.prod.google.com ([2002:a17:90b:3881:b0:3b3:a2d4:ce8])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4e86:b0:3a8:7096:9b48
 with SMTP id 98e67ed59e1d1-3b86f0ef687mr1336251a91.1.1796773185993; Tue, 08
 Dec 2026 15:39:45 -0800 (PST)
Date: Tue,  8 Dec 2026 23:39:35 +0000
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
Message-ID: <20261208233935.1901668-1-elkin@google.com>
Subject: [PATCH] PM: hibernate: invalidate handle->buffer on snapshot write error
From: Elkin Cruz <elkin@google.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, linux-pm@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

snapshot_write_next() and snapshot_write_finalize() have handle state
hazards because /dev/snapshot (kernel/power/user.c) persists
snapshot_data.handle across write() and ioctl() calls:

1. Both get_buffer() call sites store its return value directly into
   handle->buffer before checking IS_ERR(), leaving an ERR_PTR() value
   in handle->buffer if get_buffer() fails. A subsequent unaligned
   write() or SNAPSHOT_ATOMIC_RESTORE then bypasses the NULL check in
   snapshot_write() or passes the ERR_PTR() to
   hibernate_restore_protect_page().
2. Error returns once handle->cur >= 1 (during header loading, bitmap
   creation, metadata PFN unpacking, prepare_image(), page protection,
   or get_buffer()) leave handle->buffer pointing at the previous
   metadata or read-only protected page, allowing subsequent write() or
   SNAPSHOT_ATOMIC_RESTORE calls to re-enter on partial state or fault
   writing to a protected page.
3. snapshot_write_finalize() neither rejects handles that have not
   entered the data-page phase (handle->cur <= nr_meta_pages + 1) or
   have a NULL handle->buffer, nor invalidates handle->buffer when
   invoked prematurely while copy pages remain or after protecting the
   final page.

Route all handle->cur >= 1 error paths in snapshot_write_next() through
an out_err label that clears handle->buffer, reject subsequent
snapshot_write_next() calls on an invalidated handle
(handle->cur && !handle->buffer) with -EINVAL, require a live data-phase
handle in snapshot_write_finalize(), and clear handle->buffer on
premature finalization or completion. Image page reclamation remains
the callers' responsibility (load_image_and_restore(), hibernate(),
SNAPSHOT_FREE, and snapshot_release()) so in-flight restore I/O bios
are drained before swsusp_free() runs, consistent with
commit cd9d27923e16 ("PM: hibernate: do not free the image in place
while restore I/O is in flight").

Also move the O_WRONLY and frozen permission check in
SNAPSHOT_ATOMIC_RESTORE ahead of snapshot_write_finalize() so calling
the ioctl on an O_RDONLY or unfrozen descriptor continues returning
-EPERM without attempting to finalize the handle.

Fixes: f577eb30afdc ("[PATCH] swsusp: low level interface")
Fixes: 69643279a88d ("Hibernate: Do not oops on resume if image data are incorrect")
Fixes: 734eba62cd32 ("PM: hibernate: Drain trailing zero pages on userspace restore")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 kernel/power/snapshot.c | 70 ++++++++++++++++++++++++++++-------------
 kernel/power/user.c     |  6 ++--
 2 files changed, 52 insertions(+), 24 deletions(-)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index fcacc0131599..a6b36377c7cd 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -2792,14 +2792,17 @@ static void *get_buffer(struct memory_bitmap *bm, struct chain_allocator *ca)
  * location computed by the data_of() macro.
  *
  * The function returns 0 to indicate the "end of file" condition.  Negative
- * numbers are returned on errors, in which cases the structure pointed to by
- * @handle is not updated and should not be used any more.
+ * numbers are returned on errors, after which the structure pointed to by
+ * @handle is invalidated and should not be used any more.
  */
 int snapshot_write_next(struct snapshot_handle *handle)
 {
 	static struct chain_allocator ca;
 	int error;
 
+	if (handle->cur && !handle->buffer)
+		return -EINVAL;
+
 next:
 	/* Check if we have already loaded the entire image */
 	if (handle->cur > 1 && handle->cur > nr_meta_pages + nr_copy_pages + nr_zero_pages)
@@ -2817,18 +2820,18 @@ int snapshot_write_next(struct snapshot_handle *handle)
 	} else if (handle->cur == 1) {
 		error = load_header(buffer);
 		if (error)
-			return error;
+			goto out_err;
 
 		safe_pages_list = NULL;
 
 		error = memory_bm_create(&copy_bm, GFP_ATOMIC, PG_ANY);
 		if (error)
-			return error;
+			goto out_err;
 
 		error = memory_bm_create(&zero_bm, GFP_ATOMIC, PG_ANY);
 		if (error) {
 			memory_bm_free(&copy_bm, PG_UNSAFE_CLEAR);
-			return error;
+			goto out_err;
 		}
 		nr_zero_pages = 0;
 
@@ -2836,29 +2839,40 @@ int snapshot_write_next(struct snapshot_handle *handle)
 	} else if (handle->cur <= nr_meta_pages + 1) {
 		error = unpack_orig_pfns(buffer, &copy_bm, &zero_bm);
 		if (error)
-			return error;
+			goto out_err;
 
 		if (handle->cur == nr_meta_pages + 1) {
+			void *buf;
+
 			error = prepare_image(&orig_bm, &copy_bm, &zero_bm);
 			if (error)
-				return error;
+				goto out_err;
 
 			chain_init(&ca, GFP_ATOMIC, PG_SAFE);
 			memory_bm_position_reset(&orig_bm);
 			memory_bm_position_reset(&zero_bm);
 			restore_pblist = NULL;
-			handle->buffer = get_buffer(&orig_bm, &ca);
-			if (IS_ERR(handle->buffer))
-				return PTR_ERR(handle->buffer);
+			buf = get_buffer(&orig_bm, &ca);
+			if (IS_ERR(buf)) {
+				error = PTR_ERR(buf);
+				goto out_err;
+			}
+			handle->buffer = buf;
 		}
 	} else {
+		void *buf;
+
 		copy_last_highmem_page();
 		error = hibernate_restore_protect_page(handle->buffer);
 		if (error)
-			return error;
-		handle->buffer = get_buffer(&orig_bm, &ca);
-		if (IS_ERR(handle->buffer))
-			return PTR_ERR(handle->buffer);
+			goto out_err;
+
+		buf = get_buffer(&orig_bm, &ca);
+		if (IS_ERR(buf)) {
+			error = PTR_ERR(buf);
+			goto out_err;
+		}
+		handle->buffer = buf;
 	}
 	handle->sync_read = (handle->buffer == buffer);
 	handle->cur++;
@@ -2871,6 +2885,10 @@ int snapshot_write_next(struct snapshot_handle *handle)
 	}
 
 	return PAGE_SIZE;
+
+out_err:
+	handle->buffer = NULL;
+	return error;
 }
 
 /*
@@ -2885,25 +2903,35 @@ int snapshot_write_finalize(struct snapshot_handle *handle)
 {
 	int error;
 
+	if (!handle->buffer || handle->cur <= nr_meta_pages + 1)
+		return -ENODATA;
+
 	/*
-	 * Call snapshot_write_next() to drain any trailing zero pages,
-	 * but make sure we're in the data page region first.
+	 * Call snapshot_write_next() to drain any trailing zero pages.
 	 * This function can return PAGE_SIZE if the kernel was expecting
 	 * another copy page. Return -ENODATA in that situation.
 	 */
-	if (handle->cur > nr_meta_pages + 1) {
-		error = snapshot_write_next(handle);
-		if (error)
-			return error > 0 ? -ENODATA : error;
+	error = snapshot_write_next(handle);
+	if (error) {
+		if (error > 0) {
+			handle->buffer = NULL;
+			return -ENODATA;
+		}
+		return error;
 	}
+
 	copy_last_highmem_page();
 	error = hibernate_restore_protect_page(handle->buffer);
+	handle->buffer = NULL;
+	if (error)
+		return error;
+
 	/* Do that only if we have loaded the image entirely */
 	if (handle->cur > 1 && handle->cur > nr_meta_pages + nr_copy_pages + nr_zero_pages) {
 		memory_bm_recycle(&orig_bm);
 		free_highmem_data();
 	}
-	return error;
+	return 0;
 }
 
 int snapshot_image_loaded(struct snapshot_handle *handle)
diff --git a/kernel/power/user.c b/kernel/power/user.c
index 264c04846374..43d30bab6c87 100644
--- a/kernel/power/user.c
+++ b/kernel/power/user.c
@@ -324,13 +324,13 @@ static long snapshot_ioctl(struct file *filp, unsigned int cmd,
 		break;
 
 	case SNAPSHOT_ATOMIC_RESTORE:
-		error = snapshot_write_finalize(&data->handle);
-		if (error)
-			break;
 		if (data->mode != O_WRONLY || !data->frozen) {
 			error = -EPERM;
 			break;
 		}
+		error = snapshot_write_finalize(&data->handle);
+		if (error)
+			break;
 		if (!snapshot_image_loaded(&data->handle)) {
 			error = -ENODATA;
 			break;
-- 
2.56.1.987.g2ec0ab4260-goog

