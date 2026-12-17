Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493995;
	b=ccHX1M46TUyCjK3bQZcsUtSDvCO0zezTAtQRCK8Q9EknpOC/EubvmxxI9uOwpHAj4CBJ
	 fy93fR+6kPSTgypPPow0oP+0CX3rUGcWipkrYvKbsZKWpUh9xMnVv8oJjIPYCxahdexJe
	 0NNjspxyVcIAmtw0TwZ44vbMd9WkEosHkzJUl5XgP8KR+0YE2MqkfjyZa0hVlfe0LQl4N
	 P+KsiTppJ9Fgya8n3hFgx6cOPihi/ALyNWSJTzH43FQrHposSPWZpjtLz/P2Mr4JkYKaX
	 HhX3IkPlpdtUHm1ILwM+DeRSl23E9Hrp5Hp4MZpj04ZZYqZ9lMbbeOY61axNXqVQJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
	b=ToFDFn7s4UuxMCDvxVu4CCi0gEKMF5FtnN1oiomQsoKN9k5vm/1NMoWIjh4C4sBqNZFJ
	 0/jA3n759dua9FA+ji1eGmk9F70BsRQ/sxcEa9fmUK78pu2DLJo6Okp6ia0hlJVvjv1gd
	 HcYYAfoIU2S0+gk9ldpp+aQ30WwymFDGz9II8yETJ0/r10KIPFVlRisfVQF2c3V2bGTpI
	 gtD8jy8ZTk4bAnxEX1Z5yJHyfO9AXSCh2UuNWoncV7hMGxv4fa5w8nB5DKuXG+WwfHXvT
	 U1WZEe4MI5fmju2qB97Rs00nUpxfUwhEywhEkXuKL264PWwBTSm9RYaqPG0XXW1+j/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3qmOwie;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47997606A31D
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 07:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47997606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3qmOwie
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so194785b3a.1
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 23:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493995; x=1798098795; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
        b=a3qmOwie6Fye4+vZW+yyllrGqA0Vb5QUYO60KsJtblQd7dhDpgh6ZX17TdpnZXx/3q
         VAOWywWW9AZZOnQFgWmwCmUP9ALltnrKJ1E89vDXL5/uW/MeTstVKkUEwD+4ONe1zjIO
         g5M2vzQzBi2MKmD4mNzdTmBq5nZqcuF/5CyZcx6Ra/+seGLybWko0pWnj0RoXMt6QzeP
         kYVmXCnuzc/8adJJqjqh3ZlBlPz+Gl0NX6kb5T2A2UIFdYN0g0LIL0CwLdesf5eck6Q+
         lfw5PxI3reakanfSlOMJyI/KjQRkxAu5Z1/lKina+u0Pbpne8CKCh6qoEfc4CwF2qRF1
         qKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493995; x=1798098795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVHGmoMNrgJJ/BdP5XAPIavat7DxD4Je6lIOhPrVhvA=;
        b=r7+av4tb98WJNwhiz9O/4JgIWeNAD5uws+fSaSszm2LopNDKE5vJwbtrUhgeu95xdb
         z3onmTI1JHQGszinc/KRcFcLf7PDB32PVPufIIMcL28XYgq4KmCbJwiroFLL7NlI+dmb
         +D1SDPV61KOc+7KsYjhyvI6DPUtlIP0AAPsHrNkqS27lyXkhvTd7lw3rPCs3ElLQEoM5
         oyCv1qMT4TbZxhLZLAd44hreTfNBJCaRT8Uv74HFIu6GF50mAVtScgFbJhLjvOcWIbHo
         gT1p2RmuY12kDry4qME4++Ie8/6eA+9eVLAIH4jFAFGTDms9AoWMq1NxbENMjclEXyqK
         HnXg==
X-Forwarded-Encrypted: i=1; AL+hErEz048yba3Sdp1EfGCCUTM+xnAcfoZuTk0LYW6C8TbJz/IhvFXrlHjnpBo4ThDnNaRkLX0K@lists.linux.dev
X-Gm-Message-State: AB4q+uERzlTTU62TU8t5doPeWMN9NG/s5fy8Nn735vxNMucvrhWILm/r
	by1rod3AvspyqAtpM3pZSdjXnD75YZl11+LrkHrkk8x1DvszcPMlyCHn
X-Gm-Gg: AZFdTZdvnTnNKvQfe4mFOydDkWLonLdfVhA2bVnXnWG7ypTo21FAaj/ttmNfTY8IUjA
	kZpO/PEorEJu8xPRKrN7qBjNThqI6ALM/Oz8nStnUwELbz/uAi38IVN5CeZd7zqrgOnlGlSDDXL
	55HJ5ECP/R8FFJYSX9QkHQogynSbpdjl6nZAtRZaQlLMVhvc38NyuVS5gH1qLJsmgZXOD5xZkRB
	HWdSCbGX4ZuNgvzYIkjsE2XFal3A7SVDf4LgXcbIEArb+aNVNX31AgkWogyzqJ7hDwzj8Ge+OI9
	Y/sNC3DS+WB2GlijDbQitJ19Dh2UtRZ9N9CszsTf/JL15jwRvZiD7ebvl64nxLhJF5OPkLGmoEl
	ASJi53V8PJoYdog+Zek7/XLWJbB+RDPFjg/YMGu3DR6TLEKvZKhXLhjjvvQigyHUQPOTa1uZlnm
	a3uNuILW7AotZYyMbyVuA1kbe8bxLvTZkm81R6IXIBNFcz82lwGDvS8N8tauYU3gnL26g5PDYC7
	zk9+tDpDtf79At3kkISX89LzV9KHyVWn3/qDukC579oPJfA0canCJ4T6B9q0W3lHVF9pBvOKBzo
	xdF5m/SFQMHKpyV3aX8QYXHykWgAL8pkJvlHxGE5Do+aycTwYD2yoXR7I+hlKnCNiDXeqPJxJ/x
	rkK4igtU3ZuynWja1yoPrcYqG/n+oZ8Z7UoYSBeP05s4CU3A=
X-Received: by 2002:a05:6a00:28cd:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f210f22938mr693563b3a.47.1797493994563;
        Wed, 16 Dec 2026 23:53:14 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:53:14 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/tyr: retain slot data when activation fails
Date: Thu, 17 Dec 2026 15:52:31 +0800
Message-ID: <20261217-batch4-work-v1-1-43f61b22479e@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
References: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

SlotManager::activate_slot() drops the supplied slot data when the
activation callback returns an error. The callback can have programmed
hardware before failing. In particular, AddressSpaceManager::as_enable()
writes the page-table address before issuing UPDATE, which can time out.
Dropping the last Arc<VmAsData> then releases a page table that hardware
may still reference.

Keep the slot data in a faulted slot when activation fails and exclude
that slot from subsequent allocations. Leave the seat unassigned so a
retry cannot bypass the activation callback. This extends the resource
retention already used for failed evictions to failed activations.

Faulted slots remain unavailable for the lifetime of the slot manager.
Recovering them requires hardware recovery support.

Fixes: ae047468e047 ("drm/tyr: add Memory Management Unit (MMU) support")
Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  8 ++++----
 drivers/gpu/drm/tyr/slot.rs              | 27 ++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..cadf400d2f19 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -137,6 +137,6 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
             // SAFETY: The SlotManager holds an `Arc<VmAsData>` as SlotData while this
-            // TTBR is programmed and stores that Arc in the active slot before
-            // returning. Eviction flushes and disables the slot before releasing
-            // the Arc; if eviction fails, the slot retains it. Therefore the page
-            // table cannot be dropped while the GPU is using it.
+            // TTBR is programmed and retains that Arc in an active or faulted slot
+            // before returning. Successful eviction flushes and disables the slot
+            // before releasing the Arc. Failed activation or eviction retains the
+            // Arc, so the page table cannot be dropped while the GPU is using it.
             transtab: unsafe { pt.ttbr() },
diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
index d194ead53f71..1aa4d220b729 100644
--- a/drivers/gpu/drm/tyr/slot.rs
+++ b/drivers/gpu/drm/tyr/slot.rs
@@ -129,2 +129,8 @@ enum Slot<D> {
     Idle(SlotInfo<D>),
+
+    /// Activation failed and hardware may still reference the slot data.
+    Faulted {
+        /// Retained until the slot manager is destroyed, as with a failed eviction.
+        _slot_data: D,
+    },
 }
@@ -142,2 +148,5 @@ pub(crate) trait SlotOperations<const MAX_SLOTS: usize>: Sized {
     /// Called when a slot is being activated for a seat.
+    ///
+    /// On error, the slot is made unavailable and its data is retained until the
+    /// slot manager is destroyed, since hardware may already reference it.
     fn activate(&mut self, _slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
@@ -216,3 +225,4 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
             Slot::Active(slot_info) | Slot::Idle(slot_info) => slot_info,
-            Slot::Free => {
+            slot => {
+                self.slots[slot_idx] = slot;
                 *T::seat(slot_data).access_mut(self) = Seat::NoSeat;
@@ -237,3 +247,10 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
     fn activate_slot(&mut self, slot_idx: usize, slot_data: T::SlotData) -> Result {
-        self.manager.activate(slot_idx, &slot_data)?;
+        if let Err(err) = self.manager.activate(slot_idx, &slot_data) {
+            // The activation callback may have programmed hardware before failing.
+            // Keep its resources alive and prevent reuse of the slot.
+            self.slots[slot_idx] = Slot::Faulted {
+                _slot_data: slot_data,
+            };
+            return Err(err);
+        }
         self.record_active_slot(slot_idx, slot_data);
@@ -262,3 +279,3 @@ fn allocate_slot(&mut self, slot_data: T::SlotData) -> Result {
                 }
-                Slot::Active(_) => (),
+                Slot::Active(_) | Slot::Faulted { .. } => (),
             }
@@ -290,4 +307,4 @@ fn idle_slot(&mut self, slot_idx: usize, locked_seat: &LockedSeat<T, MAX_SLOTS>)
 
-            // A free slot remains free.
-            Slot::Free => Slot::Free,
+            // Preserve free and faulted slots.
+            slot => slot,
         };

-- 
2.43.0

