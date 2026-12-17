Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499984;
	b=me74J2RNIU1VoaetYpfU98yFsSjDap5FCxwWi8zh9EYT43ox756IvYHLoYOEKzzJEEmn
	 sw9JtA0Ebzc4Lm2aRCkIVjcYI1cAW7JeJmBh7AVDqM8m42LpqI5xL9XlERHXxs0U/XUx9
	 7vrGk+c8VyUykqZjoMmtRsnyjao9Ddzg2RFxvgx4ssHBqsD+q/jaiF8/B8g5IJAkatoVa
	 BvUybhySVonJXTc77+UQtIydrac0nJNkppJeB+vVMU8oVHqyXK++aDl7v5QJGTkna3kgz
	 Yicgr4ymaAp/FTj33A9X5v4GHM3IJWqql/3eIm7QiJkhb8GI43JdCZxJhCdJfw5o9RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=2ka7J8GEGmipu7oaV09gekShKmpyJ3GXYw1S0T2e8J0=;
	b=BhgJLvfOQ3WOkOVFodpOPjyKquGcR/NagC9ZeC7ZWI8xH8fwcgHJpx9B7ns2Zttou5U3
	 N7SYkOBeGgZlx+cma0tLvZ350FSwOIVxWcWBmdmI2q93lkVdU47rslI3VRGqMJmAKhdQ+
	 6G9UPK2ixwPYE7JPBaxhgeCXZcXhcGTJ/Vo0YY2URy9GM+rZhtov1kOEoXdntZwc74e9U
	 +7G+QGGVnwlMWOd/+/v8vCyerNKS+Ry4IC/3BYSsz9sTu9NewhlY3DxG8VOzYn0u/+OO7
	 RDV3c714N2WXInI6m3eqw/dUpJVaFK6gaM137jf5L34lddXBY08/HUqa8GG2bipNEhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXE5DLHq;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245A1606A329
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 09:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXE5DLHq
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f07a960666so5067195ad.1
        for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 01:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499983; x=1798104783; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ka7J8GEGmipu7oaV09gekShKmpyJ3GXYw1S0T2e8J0=;
        b=UXE5DLHq6EgS9N18syGCIF75fStnct5CrG2SJLVXE40YSmDEhLXS/mtiCntJDnyDD8
         KvObhiHOujdRfHqLHMdSjpaCBJFpwxzrFvqiLgf8I4o2marnWlUZOxlTdpd9I0ICDvDx
         nnGbARrFK89jNz+fQ8WHkgKqoZ3QDF+XjXerFH8updBnjYNrJStaFDcgx+sGaQbEDL+Z
         bj4ZOkrm0tZ3TJJggUtLTrRFDZ/hHNOdXmnYSXrhOqPdvN700aywvVFy1sNIv6WHcqC3
         UWPkNWPZkzwPEr+jw6/HZR821K0gD3ppDm/OAZKoGKkIRSBGj2FddYoLhE+/LLPtdURb
         KGwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499983; x=1798104783;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ka7J8GEGmipu7oaV09gekShKmpyJ3GXYw1S0T2e8J0=;
        b=Wq1ko0X+jjtZ8s+lYFUgHXGOhxRrSSk/d9IbdC5wRlHijQXuK57C5qjK88f90L0cu5
         wL59kSB/PdVuKCs/VUFqmshhypYMn67K61bVqEH97S1/n2hMegZh3D2VnJ0VUUlAnflD
         82YjRCkoq0H4wman1i2vdYnXC4mzNc/HGQctZlG4n3Y5znqsIykUzcb0fOwo0P0yWSVd
         6HLLOHeMNNzXXRcMOELm9N/d79/lR7GdEhyzvZzqW0DCETGjf1XVUfI2jCPlzRsj10Ec
         5zqxvzSp0ksNOs9pYqiQrhMx8emEQ2Bwhp7gyhNkHa/ZtR00He73rZhwDlYoZO/9fhzN
         QwTQ==
X-Forwarded-Encrypted: i=1; AL+hErGHKnacIINMtr50QuQNun4lpUDrcQjVio/a6/IVOl8gFUvjcEgVKVD3NiuKfwm/r9GpWR2I@lists.linux.dev
X-Gm-Message-State: AB4q+uGuw2//DVST6cWUjLfCTkfocjom2G3U/99AKLk4jB79DZHVnVJC
	4AePgHijZeqUitYcohafIn9DDRczHk7NQ6WOXDS3FPtPvZrHuYF8aY18
X-Gm-Gg: AZFdTZc7q1RM6eLtW4eUulCTIaUfjQwd+DhNTtv6YKllrGDIHa/UECPhnBZ679ACmgX
	LfyaqM7oUNt9VbW0sJhYjJBlUnn1Fnyx0RaYEatcxNw8U/JzHZo5bSoTLQn3br65J1QoJC3Zv+U
	tRP8T6MP7KFkokqOddweRg79YAa1K7y7OgJWO3NRrTdpwPvPcJivzRKZ2I3/Ipn7F43yQlD5SYA
	eptAk2CH/MOCmPtcx9EZ2HzExVQizJQTY5RTLNcAFN9sLfXNnLJM0lc12Hadrei7vrJRnHUptbS
	KdH+Mt7zDvd+q29rL0ptfUTO+RjSF5e+XAGrGwq+PNe2ibBQq626YEsp7MzTKjNgfwHdbmyKJrD
	9WCl16NZgQPWhJhbyXTJ21adF3XrNBktpZ0T81SakuSu03FmM25YMRl1ASHdt9eHX3dcPTC9A7w
	nn5ipOqNiSuXKwS9pI1AkE5rDd0aJS46F6sELNmI3L+vinC7gC7xT6IbPB8qdiThEgWa71vr/nb
	7liF85BmOAXIH/2qSMYzLX66WqjL9tlc4YKIR/iIauqeKGxOz9bmlnmnqd5Qs0MorI/YgSj/sJd
	p27eyJoo329+du2uw1GURVsJDDnpEB2FOOt1SJSkxLJSmIm0Mmf4TSKOJf6Odf4poFlj94uBI0T
	84uvjI+TEmOsgLo4TXFHq6yo8uYpw9UdZD1TQEcRX7Z097xmsI0ZRRFcXvcdMhCXpnbWE
X-Received: by 2002:a17:902:ced0:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f5488e0745mr13061135ad.3.1797499982925;
        Thu, 17 Dec 2026 01:33:02 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm69185635ad.23.2026.12.17.01.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:33:02 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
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
	Justin Stitt <justinstitt@google.com>,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v2] rust: block: allow configuring DMA alignment in GenDiskBuilder
Date: Thu, 17 Dec 2026 17:32:27 +0800
Message-ID: <20261217-batch4-work-v2-1-be7e35af9fe2@gmail.com>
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
and drivers/block/rnull/rnull.o. The source-derived setter test passed
8,193 valid and invalid mask inputs. The exported patch email passes
git am --whitespace=error on a clean v7.4-rc5 base.

Changes in v2:
- Mark the DMA alignment setter inline for cross-crate driver callers.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-1-9a7bcd818619@gmail.com/
---
 drivers/block/rnull/rnull.rs     |  2 ++
 rust/kernel/block/mq/gen_disk.rs | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+)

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
index 0fe640f3aec6..40f658f8bc67 100644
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
@@ -106,6 +108,27 @@ pub fn capacity_sectors(mut self, capacity: u64) -> Self {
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
+    #[inline]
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
@@ -123,6 +146,7 @@ pub fn build<T: Operations>(
 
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

