Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651258;
	b=2EmQLNnfMo3hdgQtJQShWTO8j4vUZtiUlokZzZ6cTIHY5kIFC4XswmTsLwK/Pv8Wagq4
	 unncEQ9zCOqng+mwhTvz7ZnViLyXI7TM9iXj9W+BTUeH6oXU7pHNfiRY2J36LqWf7ZbGq
	 UGuLL4QbRL9dsMYPR+uGDG1Qr8NcKnmiWlmOWaa40sA1jljjey+IUfhBr6lHZIFUR4gWG
	 JrKz3USMV07duZJ0B7Gm6kcEFi9kGZtCka+h7mfno6/OMu5Mgx054PhbqwvTRmpNy3AxO
	 DyEkb5OSJps9Tm3UoUG5nSLJh50WUG/SWM6TpypU/tmRgA+kokUTaioXICY3VKSPcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
	b=KU7gsxqgDDo+XNgKHwjy4qsI0t9z1IkNJkTpZHJP3PgRpK3FNNg9XqtHzzuMODfmEgVD
	 df3y1L1yF5YmXqnIq8upjZQIG5ik3feFmfV2wmfX3l9plRnriBSDQB8lFST8rtnNsassA
	 HNp6ZLG3SAXIXNIEl27H7vyduwRDEUz9mhbDo0U5sVBMD7tyyWRwCySAS3sPdTfrqybSz
	 Un0H19gEpJ3AdPqF0n9LNNjDRUytYoK353r0yZdcgDHehrdGiXCL0clcRLrFUXhAcrCa5
	 PoNGPqgwjTZuNN3O5Uq8H3iV6Y4UbQyhKNkxhdQTxxrtkzArxqVlDCz93n1rH6IZbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1ZgXEmn;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABC3606A31F
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 13:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V1ZgXEmn
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05b465cd1so22840035ad.3
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 05:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651257; x=1797256057; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
        b=V1ZgXEmnYrP8ZlLz1J6oln8NeAxBNR2NDeZbb9WQU2g2YDMyBQJbAWqC+yLZ78BzvX
         /hqBmJ03cK9Cy2bdQ3scMOCRkGVr2V5IMw3gbyDM8cvZsobgL8SLea/0GSPZG1nFyR2a
         oi/5hTj+WfxJbCDeqCS2rs/9rQ1F4TeJ8qmIDDRfgia/QkIAzX9fCU6e3+0P7ouROOXH
         f+GotL1o+le8h0hF2DYuvNNNrWqU40P7tySgbY1ExvlErSWRjDaUSidywiEoCX5n4K9b
         34yuWIA2Hzedi/FIR7xyL4rvgx5jXXkbeKC5cnnFK8beUolO57d0bnswfxjaWh4X3jMG
         zWYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651257; x=1797256057;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0BbeMhKWeJYt/XP0TZrKx1oQQwTW3wptVUUxdmuWVyw=;
        b=f06KQTj9au7LR75d7Gmq0+4H2RijKDsZRpCHwRcPW+79Tl49Tol7kmhFzY8+K6IlEZ
         /lVBxFfcGLc+Ge+1ujBjd8b2kayszgiknx9TObRP0c1D3QlaqXanFnSgokjSxwAZB2z7
         kB53+6PUXF9WEkMBZ1H5/OkmbHX7fFSs7VolIu0FdEp6JndvQavv08GCjlla7bgkyQKY
         EE2Dl5J/sJGbtwjIz17y5Uwl6G3A8AVxILmPQTU3/iBpl3e2AXNgqLhgr19pb0hcbSh9
         rTpldbDUQdcawWavLeBWH6018a3IzJMFUlw+Dxq3AoZGbMAGj5gxUyhf8syP8kSLS00r
         k5qw==
X-Forwarded-Encrypted: i=1; AL+hErG7/HQVK7kks6Nwii8dZrWexvGvT/P5sQdipv8pZDeNZUfVLcXvJyM5PwLFXx+igDoOlGse@lists.linux.dev
X-Gm-Message-State: AB4q+uEUhaLG2/LH8d3e8saG2BSo3Ki3OgUlz9Bk+Cv63WrarKzsxqVN
	xIYMm4q3fBPtuuRDpuplNuRTIfbz7Gdn/McdP8cHMYJIDUOm2mfhXlT+
X-Gm-Gg: AZFdTZePOOspcwYniOKr1zfSpGd6FgQfyYdODyJVv9lwU4eXG1uiAjCDSoftIk0F5nd
	FOuDlHHiBgdG6G+dyRWhYQoSxqyZH0B5L6bcmD/URhn+Yko385DEhlIhmp4TlbKQxccR/Yu05Uq
	SnyO1KhGz1glgeLhIBZyvGdNcD3uIWDjpndZLHgTaun55qoE9szgKQQzgBfo5CX5TkIpB7c/ve/
	JCL8i2S3DxM+5FT/p+zyaWy1qY9e+Ul/YrloisZ9MzpjYhCTq4ebMr7tUn1cBFxE4/7OQDvJBRZ
	a4kbAn3GMBL47qxRJcapeCubvcPBC4vBs+uUXT8mxdc+yRPzAigu/Vb9CCH567LgMgT03Ik8s39
	s2n1Dblog3WxX06KShYvnbOS9nYc+RjOssx5D0FfnCPNuKw3Pd4See2G63q0R/YfdsGMibAFWuP
	vZc39kMzN8848CvvBmGumpOv0xUFrOu4DV0Gni6XT2ndAA4V/hAzjeuH181Ap4wIlI4jkeEpKbR
	JMGzg+PQJE1liNfp77HJDKE76dXxgJu1NqxPy9Cxq3sDyk48jcEECWprZPYUIbS8ducKEEH72fD
	yXfUbigXdndPwRcPDhmULI4Ixn4V3NrIYslP7UGGHLK44ZS4z8hBAUPnoXgRpoiGHSdvvWvb3Y6
	klbC5VH6QAJU3sPDqmwiGeoVu
X-Received: by 2002:a17:903:350c:b0:2ea:fb8b:258d with SMTP id d9443c01a7336-2f1ba00a22fmr99953795ad.6.1796651257472;
        Mon, 07 Dec 2026 05:47:37 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e04esm50626375ad.9.2026.12.07.05.47.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:37 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Lyude Paul <lyude@redhat.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust: drm: gem: validate the object type when looking up a handle
Date: Mon,  7 Dec 2026 21:47:14 +0800
Message-ID: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261207-emailbox-review-0006-54c92db617bb
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The GEM handle table belongs to a drm_file and can contain objects
allocated by the C helpers as well as Rust objects. The shmem allocation
operations expose drm_gem_shmem_dumb_create() and
drm_gem_shmem_prime_import_sg_table(), which can create plain C shmem
objects. Looking up such a handle and converting it to the driver's Rust
object type interprets memory beyond the C allocation as Rust fields.

Check the free callback before converting a lookup result to Self, and
release the lookup reference if the object belongs to another
implementation. Require both sealed IntoGEMObject implementations to
provide this check and document the pointer validity requirement.

The existing driver type constraints identify the Rust object type once
the C helper objects have been excluded. Tyr currently has no caller of
lookup_handle(), so this addresses soundness of the abstraction.

Fixes: c284d3e42338 ("rust: drm: gem: Add GEM object abstraction")
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0006

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

Tyr currently has no lookup_handle() caller. Please consider the
backport scope together with users of the DRM Rust abstractions.
---
 rust/kernel/drm/gem/mod.rs   | 44 +++++++++++++++++++++++++++++++++++++++++---
 rust/kernel/drm/gem/shmem.rs | 14 ++++++++++++++
 2 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 85657a39e146..1749d080fef9 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -122,6 +122,19 @@ pub trait IntoGEMObject: Sized + super::private::Sealed {
     /// - The caller promises that holding the immutable reference returned by this function does
     ///   not violate rust's data aliasing rules and remains valid throughout the lifetime of `'a`.
     unsafe fn from_raw<'a>(self_ptr: *mut bindings::drm_gem_object) -> &'a Self;
+
+    /// Returns whether `obj` was allocated by this implementation.
+    ///
+    /// Generic GEM helpers may put objects of another implementation into the
+    /// same `drm_file` handle namespace (for example, the C shmem helpers used
+    /// by `drm_gem_shmem_dumb_create()`). A handle therefore does not, on its
+    /// own, prove that the object is an instance of `Self`.
+    ///
+    /// # Safety
+    ///
+    /// `obj` must point to a valid, reference-counted GEM object whose function
+    /// table remains valid and unchanged for the duration of the call.
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool;
 }
 
 extern "C" fn open_callback<T: DriverObject>(
@@ -168,6 +181,20 @@ unsafe fn from_raw<'a>(self_ptr: *mut bindings::drm_gem_object) -> &'a Self {
         // function
         unsafe { &*crate::container_of!(Opaque::cast_from(self_ptr), Object<T, Ctx>, obj) }
     }
+
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool {
+        // SAFETY: The caller guarantees that the object and its function table are valid.
+        let funcs = unsafe { (*obj).funcs.as_ref() };
+
+        funcs.is_some_and(|funcs| {
+            funcs.free.is_some_and(|free| {
+                core::ptr::fn_addr_eq(
+                    free,
+                    Self::free_callback as unsafe extern "C" fn(*mut bindings::drm_gem_object),
+                )
+            })
+        })
+    }
 }
 
 /// Base operations shared by all GEM object classes
@@ -195,6 +222,9 @@ fn create_handle<D, F>(&self, file: &drm::File<F>) -> Result<u32>
     }
 
     /// Looks up an object by its handle for a given `File`.
+    ///
+    /// Returns [`ENOENT`] if the handle does not exist, or [`EINVAL`] if the
+    /// object was allocated by a different GEM implementation.
     fn lookup_handle<D, F>(file: &drm::File<F>, handle: u32) -> Result<ARef<Self>>
     where
         Self: AllocImpl<Driver = D> + AlwaysRefCounted,
@@ -207,12 +237,20 @@ fn lookup_handle<D, F>(file: &drm::File<F>, handle: u32) -> Result<ARef<Self>>
             return Err(ENOENT);
         }
 
+        // SAFETY: The lookup reference keeps the object and its immutable function table alive.
+        if !unsafe { Self::is_valid_object(ptr) } {
+            // SAFETY: `drm_gem_object_lookup()` returned an owned reference.
+            unsafe { bindings::drm_gem_object_put(ptr) };
+            return Err(EINVAL);
+        }
+
         // SAFETY:
         // - A `drm::Driver` can only have a single `File` implementation.
         // - `file` uses the same `drm::Driver` as `Self`.
-        // - Therefore, we're guaranteed that `ptr` must be a gem object embedded within `Self`.
-        // - And we check if the pointer is null befoe calling from_raw(), ensuring that `ptr` is a
-        //   valid pointer to an initialized `Self`.
+        // - `is_valid_object()` checked that the object uses this implementation's free callback,
+        //   excluding objects allocated by the C helpers. Together with the driver type above,
+        //   this ensures that `ptr` is embedded in an initialized `Self`.
+        // - The lookup reference keeps the object alive until ownership is passed to the `ARef`.
         let obj = unsafe { Self::from_raw(ptr) };
 
         // SAFETY:
diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 24cb5343e0db..e6d85874550f 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -380,6 +380,20 @@ unsafe fn from_raw<'a>(obj: *mut bindings::drm_gem_object) -> &'a Self {
             &*container_of!(obj, Self, obj)
         }
     }
+
+    unsafe fn is_valid_object(obj: *mut bindings::drm_gem_object) -> bool {
+        // SAFETY: The caller guarantees that the object and its function table are valid.
+        let funcs = unsafe { (*obj).funcs.as_ref() };
+
+        funcs.is_some_and(|funcs| {
+            funcs.free.is_some_and(|free| {
+                core::ptr::fn_addr_eq(
+                    free,
+                    Self::free_callback as unsafe extern "C" fn(*mut bindings::drm_gem_object),
+                )
+            })
+        })
+    }
 }
 
 impl<T: DriverObject> driver::AllocImpl for Object<T> {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0006-54c92db617bb

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

