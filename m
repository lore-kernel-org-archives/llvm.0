Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493272;
	b=ittqdfLjeerMjt7/Dup4jKhb6OTfUyr9iRcujCL9bCCKqKmVCRFx6/o9+si8zohW5wLI
	 r4mZ5hxbXoUcqhxX4Sq20VNd4n4H+d6avbRF3xq/1h2cKOc25h/yfIMYti8D0WgnH6JrP
	 zqgptTVrhntRgRrCtpaNUF+TBbkQw69Oro+KA87B5jLsGoKANMf1nkU9aWuwBLALDNopM
	 Swi75tV++LrNBqoANP0KeN+F91KN0ExUWIiV/71sBOTDE1mWcbkflDk2VfsyW52ryprIo
	 1iVBlYfMZf2F3w0eQWi+I+iwb7rJe7Wz5EOLTnawCNLWgyRxRyQnOeVP6k132hGZs8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
	b=RJT+6KNiPH++gmkzjn60SHLtx8/DC11aWYruWHufYWhXnAU1RP3PPk+A19jyd38ZwOLJ
	 WKaw+9B/LY5QiimVH8Gb2WfvPLGu7ejkeACI1IFlhaRfLxPuK/+XaDiYxw+rSb9u0LXyW
	 Y5/rZ/8whbUeyh47SzidR8kNf41m+ui9X2G9bXHVwD1Zn2NAMSrL2iozzbRkuiIwvRPRS
	 4YTbPJKkr8DylH4y3KFDS0XFGQ48YQg/5ANm29R6lei++c/kBp5jpL/4iobNqHA5ZgJyA
	 FU4tnCNO0AVQCateW9rblQqjqqXXHrNrBr78f/bMc1Nj9rWWbaZpwHluUz9PDjMuvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oE+9N9lw;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B58606A329
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 07:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B58606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oE+9N9lw
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f47a86637fso2773185ad.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 23:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493271; x=1798098071; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
        b=oE+9N9lwHt4ncPqe2oKZAU5/OULEUXlyW81kQURx4NX+FADzjCvOgllLQMb0Hf1IY7
         3tvSRF2CKF0VKbeexIWAWM1c/4LBkn9hXfpoRFh5g4XGubzFXEvfUZfcMlWUNtExsjMQ
         RYGn4R/foSiXzCs4hrh4B7WSG9ywJJGvlSomwu0WvErKrJYFS8TttsJfJE6nwW23WI8k
         mSXoirw8e5GloTuMQhcpR4rfU4qZBtnP7/WjJ1OZxtguXxwmbLO7YjGfHFZ+jDZWRE6u
         dfnVt44rTNLKg/dA3QnkwHQf6g1JJP8e1vuD6LUCY/QOPRWG7GVhVrt0aKOdbngN4WKE
         aQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493271; x=1798098071;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
        b=i+5ee9A+hDUO2DHLwzsVo5Di+qM9rmNPHO6RcKCSHBqHc/xXj5tM6kqPhIhnB9/bwI
         pCo6mAj2SftgSnx1MJESx2jVvol4gHvjEozWaEDR9V3O61O1H7gkl0l+Q3WnXfc+xPRd
         hpCBROYZID0dAjaTzP/3+SQBAeNRs8deiEXLiG5viIXjcQ2KHPB991bwxcsdd6d5UnQA
         Erv+WSeaxEjSdF4gvIKIgdeI3/MX7p5fD6O4gGK7HeUh8dpzxKzfJvvzPlbEzh1Gx6J/
         aMeFHR3oOfDTBQ6Jvl+y/U8l5nWZKBgJcA1tFt946wNNxKjSYc0E4/pdBIyMydlIokML
         y0ow==
X-Forwarded-Encrypted: i=1; AL+hErEO30MC3WmDwsexUSNsUWJri/ayZx/CuvqiW2P96djfN0dje1dESQ7E6pZFKr/ovUhOKrAo@lists.linux.dev
X-Gm-Message-State: AB4q+uFhPccQwfFplILjxkO61ibLKEuZuSEYhWVhyOja+pI/73hx0kP2
	qKGe9HOSb29D8hqm1LrDbguBGKII+izaW2Qles6aWivGpLC+aXF7/wy+
X-Gm-Gg: AZFdTZcGPaqCNvMLqpfoptJfmacPmGFxwTR5WqOlKNKwUirC6tnOVHaKaCQ49FwwDYH
	XIkdy/O6eFCV193b+EeMyNI5pgIqME77TQNPmUat1vbUfOkOJwO0oU/gs25foNUGRw9+Utzoaqj
	zVAOs1+f0SjELR180oPgOEMIIa6TUEbiU08MgW9Ul/mh5IWrjXg17kb+XSHplKdjIy7YrFOoAug
	FLB9U0ly5d1UDmNqQbp0feromOfY7mdgY88D042q9VrZJkliMilH49UHqQPr4c9usluIYth4nqi
	xqG/XK7SwQgjVaiZpXDQuEzgkTkOexQ2orPLhYVJXSkhZQs/XaV5Gr0pwImQCHfwRqACD7rug0k
	MQ6sstHwM+4tSic3ReMnwdakTHrZh54hsGNPf7k46C4thqjnaXqs0ZYTObqEXaTIcOfm84W6tnF
	v9gRV7CPLctYUL2bpOUaYgLS2OQHjZjOUg71PHPOF4R5IaEZBqHON5n7tKp4qKZeBWgbE9ITZ2K
	kJ9urOEOFizx854IFhqjN7MgMxlk4EHBVyAlLGETaFNfb3+o9C5jet/64p0sKAkTRR5KHWFjyVJ
	M9z9Hv9SDwyQ2wfXInsGn5d/sHDDQUs79L4CUjwH40EW6aBmUzFyeq63xa13fOBOXpTAAdK3iMw
	bJNHkSo5ojZkcN+iTN5UjSjq+VwiroRsg9Wmv+q0P5uZVgnQ=
X-Received: by 2002:a17:902:f687:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f55920f7b2mr1222415ad.34.1797493271182;
        Wed, 16 Dec 2026 23:41:11 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm66905135ad.69.2026.12.16.23.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:41:10 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Miguel Ojeda <ojeda@kernel.org>,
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
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>
Cc: Vitaly Wool <vitaly.wool@konsulko.se>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust: block: allow configuring DMA alignment in GenDiskBuilder
Date: Thu, 17 Dec 2026 15:40:45 +0800
Message-ID: <20261217-batch4-work-v1-1-9a7bcd818619@gmail.com>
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
X-Change-ID: 20261217-batch4-work-c6c764f75819
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

GenDiskBuilder leaves dma_alignment at zero, which the block layer
replaces with SECTOR_SIZE - 1. Rust null block devices consequently impose
sector alignment on direct-I/O buffers even though they do not perform
DMA. The C null_blk driver uses a mask of one, permitting two-byte-aligned
buffers.

Add a DMA alignment mask setter and use the same value for rnull. Preserve
the existing default for other users. Validate that the mask describes a
power-of-two alignment smaller than or equal to PAGE_SIZE before passing
it to the block layer, avoiding invalid queue limits and the block-layer
warning for excessive alignment.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Build-tested on x86_64 with LLVM=1 and CLIPPY=1 for rust/kernel.o
and drivers/block/rnull/rnull.o. Source-derived host checks passed
valid and invalid alignment masks and verified the queue-limit wiring.
The exported patch email passes git am --whitespace=error on a clean
v7.4-rc5 base.
---
 drivers/block/rnull/rnull.rs     |  2 ++
 rust/kernel/block/mq/gen_disk.rs | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..fca642238468 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -68,6 +68,8 @@ fn new(
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
+            // Match the C null_blk driver's two-byte alignment requirement.
+            .dma_alignment(1)?
             .build(fmt!("{}", name.to_str()?), tagset, queue_data)
     }
 }
diff --git a/rust/kernel/block/mq/gen_disk.rs b/rust/kernel/block/mq/gen_disk.rs
index 0fe640f3aec6..dde9c5a5ccbb 100644
--- a/rust/kernel/block/mq/gen_disk.rs
+++ b/rust/kernel/block/mq/gen_disk.rs
@@ -37,6 +37,7 @@ pub struct GenDiskBuilder {
     logical_block_size: u32,
     physical_block_size: u32,
     capacity_sectors: u64,
+    dma_alignment: u32,
 }
 
 impl Default for GenDiskBuilder {
@@ -46,6 +47,7 @@ fn default() -> Self {
             logical_block_size: bindings::PAGE_SIZE as u32,
             physical_block_size: bindings::PAGE_SIZE as u32,
             capacity_sectors: 0,
+            dma_alignment: 0,
         }
     }
 }
@@ -106,6 +108,26 @@ pub fn capacity_sectors(mut self, capacity: u64) -> Self {
         self
     }
 
+    /// Set the DMA alignment mask for the device to be built.
+    ///
+    /// The mask contains the address bits that must be zero for a user buffer
+    /// to be accepted by the block layer. For example, `SECTOR_SIZE - 1`
+    /// requires sector-aligned buffers, while `1` only requires two-byte
+    /// alignment. A value of zero leaves the block layer default of
+    /// `SECTOR_SIZE - 1`.
+    ///
+    /// The mask must be one less than a power of two and smaller than `PAGE_SIZE`.
+    /// An invalid mask returns `EINVAL`.
+    pub fn dma_alignment(mut self, dma_alignment: u32) -> Result<Self> {
+        if dma_alignment >= bindings::PAGE_SIZE as u32
+            || !dma_alignment.wrapping_add(1).is_power_of_two()
+        {
+            return Err(EINVAL);
+        }
+        self.dma_alignment = dma_alignment;
+        Ok(self)
+    }
+
     /// Build a new `GenDisk` and add it to the VFS.
     pub fn build<T: Operations>(
         self,
@@ -123,6 +145,7 @@ pub fn build<T: Operations>(
 
         lim.logical_block_size = self.logical_block_size;
         lim.physical_block_size = self.physical_block_size;
+        lim.dma_alignment = self.dma_alignment;
         if self.rotational {
             lim.features = bindings::BLK_FEAT_ROTATIONAL;
         }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-c6c764f75819

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

