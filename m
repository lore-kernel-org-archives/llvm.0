Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803129;
	b=DSAWq9Vhu6W/ZNJTWYRpEETbaTXiF/ZfR9gTEBvVPKnA2K6NLthKVU/w/P2OtGX8TTqn
	 4ACTanNvvAbBA6Crbeal309iGNcxQVC4e/HtWDswmLXmf4yRqCaHy/CbCAfoK54um2Kni
	 fT6vTG71gk+h0pLCJAcxthuXLfADlQDbJY7YW0W5SXbpkulcL8PxiTpeI12vl5dSl8IDj
	 pDoqxvRw4tfwYNnEBTA6vLnbLIBHl+HOTJIKohRn0LSsbqy1uKFy2rLp4AVN7dQ5HRy6B
	 FidBOSsdheewu5ohyNhY+FPYdYoHIZzYjInUfVqfz0i4NxyQXw8Zxxpm/yQKJbLj44g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=Y7d8UWsLGAqXGOZU/Wy+hN7KhtMIPKeVSNSevZ4j06s=;
	b=g/e7nOlWYvKolGkt36//p05gy1vkkPXgC7ysRTkKOr4aIZ/Yr0MBxP47SPSS5YMQcCLB
	 8AWukr3U0N/+PQo+A5ehbzp0VvbVb9YIxKXGSG32AcvhP7+iA4wOl5pkrpSRho7Zzsakv
	 BJkk5Mtw0uB/5jGCA07Fa6UwtEprL9xeoEVT5jEKLIVy17QSRB9LlpYP4kQ1EVrQxKL5K
	 k4O+f3hgDwsTPnQVV9PjLNl6pEfD6b2DncoTMTGoGBPMqtiCEQHLFQfnG6KbOKu8AZQ/6
	 XsWN0RldoHg3+dMqzyxSnT8nqAYnHyU/hlJBlBXMzQmMzYQB6u0MHlWOolt9qWWdjKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XXSvhDLg;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39B4606A32F
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 07:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XXSvhDLg
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0464dd6b6so4252475ad.1
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 23:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803128; x=1797407928; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y7d8UWsLGAqXGOZU/Wy+hN7KhtMIPKeVSNSevZ4j06s=;
        b=XXSvhDLghMN8tLUgdPmUG5rA+KhQDyET+VPk6Zs3HRqKC5deOWzMMw6snpLIVamNAc
         ApiIPZpba0sR4LwSvtcqud7Mfedbfpr14eSRVVPyY0YwRCe6pN4w6nnJ5iv5vyAxk4jp
         /J5PZiPlo3DNdyE59/RIQ9jHLFLUAW83QlwFYgl9YWwS1B7ZwnptWcnLme0+YyucvGCn
         2r7KMLl7ELVVqBavxLhNUlqWq9NQyvGkchprhu2kXauf5OV3dfTzzoRqKr+fHLRYOBUe
         IgM7ORySxeXe8fo6cCypvDm3oj9YjDxgsfrRDMVIrS3seaiaRtbEOJq6PChxLEubjQIl
         ypig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803128; x=1797407928;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y7d8UWsLGAqXGOZU/Wy+hN7KhtMIPKeVSNSevZ4j06s=;
        b=f/7OV1nmJb9k0n98+wQwuiU34RCyqzGluFC2lTAKbDwLDRJPsEI7A2c6vNXgRejYCa
         scDX+YFb2AjQh3LLa4lhCNgLmZhxhNBbmeWlNP+wVp1/x0LXw0jlq45XRXuj2j6cT+Hu
         x6NjFGeRuD2mCAr41tnRxgmkSYkXEdQQ6vjfLKd5uTUZX0Jwb3mkjXc8c+JxVZiLKYJD
         l/5Pb+TwiToJ3d4fBR6Jk+6JuBRsYt+CojIkcBmzpxqHZxrVsVZ8KtacoM0c1cHbubz2
         JZXTmwBtb2q+c9VNzRyhsCva+smbDjHb7JbpAG96lpAF/UJhRg4XAMetYZvhAUC+wNH1
         ym5w==
X-Forwarded-Encrypted: i=1; AL+hErF/od2zwiDZLUVyZb10m5dahwfv9ma7nW9Bl5Ji8JOgz3TlhOGQXhAQ5mz1+JZEU/XvBrZK@lists.linux.dev
X-Gm-Message-State: AB4q+uHyVTF9/5NGz1Rv+LD5XJbR0NRnkDCIlHXeeawrPLBn1At4/h6D
	oi380X4/Kg+yUoUW3tbb1KOALR/FTicAonz57DDW7PpFXoP3wksgp2ul
X-Gm-Gg: AZFdTZfCyfKea2iZ9o089jywZhvEqD2hoIpa2vwdIof81QUGlSj8FClDmJnsfQa07NQ
	xr443TwCCoOEOlM1O1kKSqAXlPTH3+kSexvDJUsWSx8JbB3d+UXNnig8FPZdqJ7R8Yix9zZcXqX
	E1blAxMrU9+u0nLQ2qpyi/rWVb+GdsZnThxCAY5QJezA/zT5wspc1M3VKQQLypNbDe+pMmVdFtm
	wvUWOWFIK1GRju7h/K0sS7lbm4ftei9P0MyoAaMh6s0pb0d7UbrN5F/55nkUop24c36ejOwShAH
	moJ6zTT6C9e9sPfUTD7AP52lpbixX0k455RznQ17OURgyxwfMUjF4cEA2H2VqKoPqf3GRLj7Djw
	HwOmljFYQUiRW67jdgMzaljwXWnIKaCq9f9CgDYP4b5l+RUwZ6/RU5wRXLIzTKWGvtaC74B25Bk
	a9Ssdj9b2k2N5ec77WpTr4OpIZR9coagLChYYcyXKYiVqnjCT+Lf4zXFxBGLQSHZnpt5UHav7A2
	nybyjtCx7ezumrxnIs5ndHlPxHI7nDFwa/r4IZsj4tmV243UR+MFifZoA919zzdLwFvL21I58Lc
	1KJ5VxEhzq/7BDxvKCPWc9tXyXW+GFxf5iKy4Ew3S2h9rAF1nHQLmLFE84bqpnZOa4w7SRso32d
	eF2E/dm95Z3SSWDvsNL4Eezbb
X-Received: by 2002:a17:903:246:b0:2f1:9012:79fb with SMTP id d9443c01a7336-2f42c341083mr21748655ad.7.1796803128153;
        Tue, 08 Dec 2026 23:58:48 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5867sm10700055ad.18.2026.12.08.23.58.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:58:47 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] rust: configfs: set the module owner of attributes
Date: Wed,  9 Dec 2026 15:58:33 +0800
Message-ID: <20261208-emailbox-review-0007-v2-1-8ac544606229@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0007-c2a7695799d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Attribute::new() initializes ca_owner to NULL. configfs uses this
field to pin the module when an attribute file is opened and releases
the reference when the file is closed. Leaving the owner unset lets
the module unload while one of its attribute files is still open.

This also affects attributes on a subsystem's root group, where no
user-created child group holds a separate module reference. With the
Rust configfs sample on x86_64 QEMU, opening the root message attribute
leaves the module reference count at zero, and rmmod succeeds with the
file descriptor open. After this change the count rises to one,
rmmod fails while the file is open, and unloading succeeds after close.

Pass the module owner from configfs_attrs! to Attribute::new(), matching
CONFIGFS_ATTR(). Update the expanded macro example for the new argument.

Fixes: 446cafc295bf ("rust: configfs: introduce rust support for configfs")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0007

Changes in v2:
- Add before/after QEMU results for an open root attribute and module unload.
- Request stable backporting and describe the owner API adaptation for older trees.

v1: https://lore.kernel.org/all/20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com/

Tested the existing rust_configfs sample as a module in an x86_64 QEMU
VM on Linux v7.4-rc5 (fe6ff8d5d675), before and after the patch:
  before: open refcount 0; unload with the descriptor open succeeds.
  after:  open refcount 1; unload fails while open; after close the
          refcount returns to 0 and unloading succeeds.
Both cases read the root message attribute successfully before unload.

The fix does not depend on the other patches in this batch. Older trees
using THIS_MODULE require adapting the owner argument to their existing
macro API. Importing the LocalModule conversion is not required for the
owner-reference fix.
---
 rust/kernel/configfs.rs | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/configfs.rs b/rust/kernel/configfs.rs
index dbed72844b31..0c9d61c7a159 100644
--- a/rust/kernel/configfs.rs
+++ b/rust/kernel/configfs.rs
@@ -643,11 +643,13 @@ impl<const ID: u64, O, Data> Attribute<ID, O, Data>
     /// Create a new attribute.
     ///
     /// The attribute will appear as a file with name given by `name`.
-    pub const fn new(name: &'static CStr) -> Self {
+    /// `owner` identifies the module implementing the attribute operations.
+    /// Opening the attribute takes a reference to this module.
+    pub const fn new(name: &'static CStr, owner: &'static ThisModule) -> Self {
         Self {
             attribute: Opaque::new(bindings::configfs_attribute {
                 ca_name: crate::str::as_char_ptr_in_const_context(name),
-                ca_owner: core::ptr::null_mut(),
+                ca_owner: owner.as_ptr(),
                 ca_mode: 0o660,
                 show: Some(Self::show),
                 store: if O::HAS_STORE {
@@ -872,7 +874,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     static CONFIGURATION_BAR_ATTR: kernel::configfs::Attribute<
@@ -893,7 +895,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     const N: usize = (1usize + (1usize + 0usize)) + 1usize;
@@ -1044,6 +1046,7 @@ macro_rules! configfs_attrs {
                             unsafe {
                                 $crate::configfs::Attribute::new(
                                     $crate::c_str!(::core::stringify!($name)),
+                                    $crate::module::this_module::<crate::LocalModule>(),
                                 )
                             };
                 )*

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0007-c2a7695799d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

