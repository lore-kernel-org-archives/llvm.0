Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651235;
	b=HfxOYfDgSLL1l/Xc27l8PGZ/YEJABNKI4gGlptqY3ajuTXzClRh6f0dLCOPk4tAFsNsV
	 7xX8Y+GRN6mhT12OV5+Ca1U2wphrPxoUCK+hPA9/F/6G+Gv8MeyOOtgvG2eIzf7pGJVXe
	 LGwRyuVtxW62KFASd1ySPNidYGa0lexwRxrX3zV9oNTOX6YCxe1TNtjjk/KIMBOhDA1f7
	 DOIRca+E9UAS7w/pvs4bnYm6vweBligYitq1AeiJPlIlodpzDAZ+xs1fVTYmQJutjaEIj
	 BddRqBdCW8iWjgQYKx28m4BXEigMWiWHSSjSR03wP7h7oXAdMQbgPnzswawwsqbWlIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
	b=orcZx3GBGRgh+qlLbnEZheaGLBG5Kb8N4h9hmCLoltu0W49amyquabgWZ4247Yo8VXtf
	 6hGSn26vqqe4EAXtQaYmsoKRmoKEDAulJwk13PCY6RLwjD2owRrcZ9X9jdiP/r5CwkCyK
	 6vJhVUpAY27Kh5Y8A7AoVjgdvZGaow3B3GenRVX1aBC+6VusCAQX/Ybf53LjYMKyoZ2cg
	 ZL5Nk/g8nLL5vGM7bCMzEjmEYIBIi6Vm2iqSFa9GgW00L4HS58990fQKOwg67hDkahLjD
	 eZ8sHkEq4R0mAJZOa9qzt3VP9sIub39HGyI5waDHTWVJlU+Qx9k9p7Wsp2HvIoTJBGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQHfPhLD;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60616606A31D
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 13:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60616606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VQHfPhLD
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f048476ab9so26752325ad.0
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 05:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651233; x=1797256033; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
        b=VQHfPhLD5OPhKWIktWsOeteo5Tt0V5B4X6yNuAAoB+XvxI1+iET3/JQVDzaPCcmna6
         6kc/tBFbmg3q3DxfhTxZr6zkbHgi+RJ1yK8wjLkfpfpJ77L+xtMIo5re2i2+lla/UGyI
         FQg3mC+oOB/9nUoErI5Kt8CgaTYbzEgibHfh2x6RAJN7pssMUEQ/brh1/NZaH4CTdH/H
         OS2mU4S5NV6J4CqeVkSC3breotrs6hP0ibUkfVQWKUhoq4UsSro+KpSGpYbvkggBNk07
         AZiNGmMSjcxLRylpfR7PWTgOrnXTB7lpxaJpTsFlxIK1OtetMo1P4IVoRRoRjCo7sRLP
         l+Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651233; x=1797256033;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jTpEKR4PCw96JeUMYApvE7vlZau/dTbp824H6oNcGdc=;
        b=H9giSJX5NDkKFrOrPnKvMANLD7VLXN1DcInEyTxgJp+WMNCZ77MDLyUNhFJNXhpun5
         T8Uv1Zgj8/Tuo+tFhZ5Am1m6uNqWJfLtDZwXXMvnxM3Uap/CQ6elfqfDVwHc+8+VZl27
         q6eUAVPWd4sCle7yo2YRdwWYgDAY1j3a+4mXc+G12p1bM9BuMoYJBZuVuxWeT8ubMof1
         9PD/UkajsEAc6IjoJHqX4vJGn2lgTVM7oK0fDls7OdkGUA9km4eOn76Dz3j1cZJnrUV4
         vO+JmpCrgiqRwcWL4tV9zzOEpvCtAY+TmfXuDLUllZGtKUD/2jhlscTzIMaotGpuWPDz
         Q2PA==
X-Forwarded-Encrypted: i=1; AL+hErHc7guNnmAo72c1DqwkO9ZgC+a+QxlJk7ze4XEBSEaDN058oXTadLjo8DYWGSUkhphNCVyv@lists.linux.dev
X-Gm-Message-State: AB4q+uH7yIDny8Xwews1/jvDMep137RefQUBvE5eICuj2ef7qMqe4xHN
	//OVzcGVd8/XNkpa/pGhEFQi1MuS7lRxUfcAG+EK3W7U+GBDIMPYDM/9
X-Gm-Gg: AZFdTZfu3x9ZFzy1kVLD/A3oj0q3/SwmLqGmNQye1QSANsIB4KExnrRXzq2M81f3JKJ
	SAeNQqyv6vc5/seyrMPd2kVHf7ktOoC/v6oaoW9aSBLAa7fZe48n/LR0k9lVoN6GgTPH0/VY+A6
	I/jAKOY00rDtPIr+npcCFUEbWBlf/n+eF6lsLoCO8t6iVRiwbx90t7UW5JMjDivSivGqW2JST8t
	9qI+ko4khctrQkAZ10XYZyBpvRBjxg/OTN3xqIprqdiYihpuK7JsJ+hQ2JJ8zfkysopS8xdKwjP
	BH7Qa/VU5Ym6+cqmePVvDwClRh9JYDyGy3UPj0laQv7Yun/zvcFlNBoUwv0YVoW5HugO5KEz690
	asZvwn3g/R9xiB3p0ry7bnv6aNWSUbcp1Ckbti08yzNA9cTSFA0wp7t44thDkIKgPxCQoQkBgJl
	ifaakCzRmXXv970RrvjEv3JauauDliFt4sqRxrTv4LgljWfW+xY8sZBgIpP41AohoOphibn4rIo
	8+NzGP8zfVMyDdlVajZ6SydKm5ciASs5VcUb71Rs1RmMPjQttdjKLQe+LZVYXlWirnSOWtp8rzI
	5L5pf88yVZ9Su3RAnykA6JCkwDdvaAi/4m/zN6ldFuc9F3hQ1gH0ykv6jhNRQyJ7hKM46XocokM
	oSPLl1JQSlPdxmBYuF23IL9gc
X-Received: by 2002:a17:903:2f85:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f1ba25a6afmr103227695ad.60.1796651233403;
        Mon, 07 Dec 2026 05:47:13 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1e21ba94csm40286235ad.41.2026.12.07.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:12 -0800 (PST)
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
	llvm@lists.linux.dev
Subject: [PATCH] drm/tyr: retain slot data when activation fails
Date: Mon,  7 Dec 2026 21:46:53 +0800
Message-ID: <20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0005-a0640523a1d5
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
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0005

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

Host tests using slot.rs reproduce resource loss on the baseline and
check retention, retries, allocation and eviction after the fix.
---
 drivers/gpu/drm/tyr/mmu/address_space.rs |  8 ++++----
 drivers/gpu/drm/tyr/slot.rs              | 27 ++++++++++++++++++++++-----
 2 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..cadf400d2f19 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -135,10 +135,10 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
         Ok(AddressSpaceConfig {
             transcfg,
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
             memattr: MEMATTR::from_mair(pt.mair()).into_raw(),
         })
diff --git a/drivers/gpu/drm/tyr/slot.rs b/drivers/gpu/drm/tyr/slot.rs
index d194ead53f71..1aa4d220b729 100644
--- a/drivers/gpu/drm/tyr/slot.rs
+++ b/drivers/gpu/drm/tyr/slot.rs
@@ -127,6 +127,12 @@ enum Slot<D> {
 
     /// Slot is idle.
     Idle(SlotInfo<D>),
+
+    /// Activation failed and hardware may still reference the slot data.
+    Faulted {
+        /// Retained until the slot manager is destroyed, as with a failed eviction.
+        _slot_data: D,
+    },
 }
 
 pub(crate) type LockedSeat<T, const MAX_SLOTS: usize> = LockedBy<Seat, SlotManager<T, MAX_SLOTS>>;
@@ -140,6 +146,9 @@ pub(crate) trait SlotOperations<const MAX_SLOTS: usize>: Sized {
     fn seat(slot_data: &Self::SlotData) -> &LockedSeat<Self, MAX_SLOTS>;
 
     /// Called when a slot is being activated for a seat.
+    ///
+    /// On error, the slot is made unavailable and its data is retained until the
+    /// slot manager is destroyed, since hardware may already reference it.
     fn activate(&mut self, _slot_idx: usize, _slot_data: &Self::SlotData) -> Result {
         Ok(())
     }
@@ -214,7 +223,8 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
 
         let mut slot_info = match mem::take(&mut self.slots[slot_idx]) {
             Slot::Active(slot_info) | Slot::Idle(slot_info) => slot_info,
-            Slot::Free => {
+            slot => {
+                self.slots[slot_idx] = slot;
                 *T::seat(slot_data).access_mut(self) = Seat::NoSeat;
                 return Err(EINVAL);
             }
@@ -235,7 +245,14 @@ fn reactivate_slot(&mut self, slot_idx: usize, slot_data: &T::SlotData) -> Resul
 
     /// Activates a slot for the given seat.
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
         Ok(())
     }
@@ -260,7 +277,7 @@ fn allocate_slot(&mut self, slot_data: T::SlotData) -> Result {
                         idle_slot_seqno = slot_info.seqno;
                     }
                 }
-                Slot::Active(_) => (),
+                Slot::Active(_) | Slot::Faulted { .. } => (),
             }
         }
 
@@ -288,8 +305,8 @@ fn idle_slot(&mut self, slot_idx: usize, locked_seat: &LockedSeat<T, MAX_SLOTS>)
             // Preserve an already-idle slot.
             Slot::Idle(slot_info) => Slot::Idle(slot_info),
 
-            // A free slot remains free.
-            Slot::Free => Slot::Free,
+            // Preserve free and faulted slots.
+            slot => slot,
         };
 
         // If the seat was active, make it idle, or keep it idle if it was already idle.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0005-a0640523a1d5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

