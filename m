Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994451;
	b=13sasPKVmS1Gkj9C0Ms+GUwCFN85qXvjK+/Gmlz+xOny3hUqpgcF6S0hBPfHLzixyJ2X
	 /O3xkQvEw+ihbzKm/2DeC1rCvk9BT6nAWbeMQuGubNSEma30HqN7Tar/P7Voa7jBJxctC
	 uEzQbiapO6bPTUByUifhi6NZc1oRqHphF3fCslcXFpLRkvYsAC3OwjpfRRieyhY/kp9ds
	 o63/oX2LLScEUaZVZBJesYe1pjHSk98bnbQ3QRuAEMb8YxX19RTQGMHpAvKzRTO164CDp
	 u76A8U2XwkVtnQJCDmCn5MvEqgaP32OcQwNlNTUSu1rJciQGchL/2I3oGaggS0E7phg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
	b=MoOlwYLoSQOk7pqfA8O9BX/+7+aZh1rsw4ruFOrE9v/F3IqgEWofa+pX4RrNk73b7iYq
	 F6ftZdgd6ItDg5FPMebPin+jOxMPYjeTuVWTjDPmRhp4vfP8s6PpZGbKZroaWVK6MkQDC
	 SfDQXyyYClyEJSdHoInyAc0PZf4+SYuxGTm6KHaSaT0pP8B8/wcWmWF3uLigUqdG3Q4mm
	 SQASKiWbRNzfE4OUbFqiJYCGfpqCK/lHtegtx6P8XP90eXYjuVTP6I2hxaB09NuW8Yjoq
	 R1lk+D/rtSQnWIjihvinXHusgeEqsjPdVoi9bb6UB3o/sIDxonniAA63EPBpI+ZQhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOOFxFEK;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC98606A325
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC98606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yOOFxFEK
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so661612a91.3
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994451; x=1797599251; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
        b=yOOFxFEKNvY2CPTFLROtdN3xIoS18cbJzn15P6amqR9eQvxlPNz46iJr7LTsxwEaqi
         l/co7syBabhjAGAug2+aSz/Hi6LFuTvk8LgA6pq2rn8dLu6rV4puX5oxdb929LMUHwlp
         VVGIlGI7ugkQtLhOYFWOmXLj+BJ4OAFSwfY+LjkwjSw+y7y426CAn0jn4793YRd3Rg13
         4qbyHv7P1oYao2b13/fLafkFkVhDRMVvIWFrntxvijewPnfAC3ivW3rSWEOZTbfR9g/P
         DYF1a19ZneouQa34eUIu7MRYGKES85IkyTbG3ymUG2aojCP3996IUHGsR54H7T6t/gci
         iZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994451; x=1797599251;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCTZ/+rqvkUNZ8PySL95GKDkRTpeUTEwIQZSodLeZjA=;
        b=E7yhyLtTftLyp7CGxbOFv3fSaOwUY202XyPeXwyMGamdCjwwzvaGT3uqgMJ8Szpyw5
         ccsDH9oShS880aj5bxEs/8uDJKHvAyp6E2kTFVR+dFLwXPwxYxWKsY3vBagfBO/4J7nf
         2HMdGrD4eiHClbuXCHr/ny/6joeX6mREtWpX4yRPEVADxOwQZLbhwTMs/ZDdQ3RlmvXW
         kXNuFtEQPA8vcQqrLomBlXAZAUOrka20OkDHdgVH8qOV7/B0i+SBB569+bUzIPPc0pX8
         2Q86jk9nnyqsMH/3rLDcaWs7rRfvEIDL7RZak/0E1lYVU+fB8LBqEOYCmIxGyvx8qF2r
         gZWA==
X-Forwarded-Encrypted: i=1; AL+hErEsopcTwHpzj5PxYqKtdmHay+xU7AMM8gu/dN6DWEAQJJfKiNBAaunCk9CB6D0M7EkFBJH+@lists.linux.dev
X-Gm-Message-State: AB4q+uHYjOJuUlI5q1HSEnjMaMIDUZ3/nDFvKwsqD8n2dMK8/7wVER6L
	zrwdvt0gDWpEwu23WImxSiNQMdrVgrw2iJ9yqECfcuuaWNDWm1ERhXkE
X-Gm-Gg: AZFdTZeci1CY6CX2CZDsp9VI2REEuIZhWr3dkAaP+6avvWCVWkEsiBB6PISLDZKrXRe
	9MIHs5srjrhPonUcuTpNMPsjRj37YpFvIVdJQyJmvGEgwRXCFbNjAzc33+jhLz7y6Ssm9wBCGhg
	T77qNHGksbb+DF4zeeyTsO020W0HhDT4NBFhGFplAVgxyliED53/Chmhmg8c3Jj6GFsUbVsxPLg
	ycS+zwxsW4t+5HVOZt9Nw1RadxcYV+7r2leyV1qdRnfVNLdYAykALq8LxQ9vFRe3GyhGKw6xfX0
	34ZdZ/Bv6Oq4v/j0cHnuS6AckemDRocbxneHdcDH8jrvIos+hkXpHraM1rcg2553huImB4tfcWp
	CO0hkM+mKEkXOWG7jmYQ7G8Cp6o6fJ8I4NYYSypdLfH5OscX8OFiVolZEHIBf22JQQLV3m0rT85
	1s8s/BW2IOdmMhmcRfNg07Pg/ydwWCnAYVwetkH26PxuUo6qqU7QtLH2NztU/fnqfBYToJR41Qi
	qGNTXpG9K2WtcsL13v9pyXqMq1v11WFafmGW+kWnnlnOaArxjWwKhT1LeJQPMr47Mc5cpzas6LL
	0rht3qW7AEQvH3aSonpktJbJ5v6WXBgiS7WC7XMom4B7oPLm2MZT0tpCfzASCrlortxTQyQNJUM
	ZOx+BH2TNNi5BGqQb1taW+mKzX8v/o8AlaqaN0wVAExKhaJ4=
X-Received: by 2002:a17:90a:fc4d:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b8ba1c72femr2402277a91.4.1796994450600;
        Fri, 11 Dec 2026 05:07:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm3729877a91.5.2026.12.11.05.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:28 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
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
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binder: report oneway spam once per low-space episode
Date: Fri, 11 Dec 2026 21:07:17 +0800
Message-ID: <20261211-binder-review-22-v1-1-aa188146e6d3@gmail.com>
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
X-Change-ID: 20261211-binder-review-22-a0ccfbbdee15
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The array and tree allocators flag every qualifying oneway allocation
while async space is low. C Binder keeps a per-buffer-pool flag and
reports only the first detection until a later async allocation
observes at least ten percent of the total buffer size free.

Keep that flag in RangeAllocator and filter successful allocation
results there. This preserves the flag when the allocator changes
between empty, array and tree representations. Apply the filter once
after representation retries, and leave the flag unchanged for failed
reservations, allocation retries and synchronous transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0022
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

Five source-derived host checks cover repeated detection, rearming,
synchronous allocations, allocation retries and representation changes.
---
 drivers/android/binder/range_alloc/mod.rs | 31 ++++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/range_alloc/mod.rs b/drivers/android/binder/range_alloc/mod.rs
index bb6e0ec9650e..d660945521fc 100644
--- a/drivers/android/binder/range_alloc/mod.rs
+++ b/drivers/android/binder/range_alloc/mod.rs
@@ -110,6 +110,8 @@ fn endpoint(&self) -> usize {
 
 pub(crate) struct RangeAllocator<T> {
     inner: Impl<T>,
+    /// Whether a sender has already been reported while async space remains low.
+    oneway_spam_detected: bool,
 }
 
 enum Impl<T> {
@@ -122,6 +124,7 @@ impl<T> RangeAllocator<T> {
     pub(crate) fn new(size: usize) -> Self {
         Self {
             inner: Impl::Empty(size),
+            oneway_spam_detected: false,
         }
     }
 
@@ -150,7 +153,29 @@ pub(crate) fn debug_print(&self, m: &SeqFile) -> Result {
     }
 
     /// Try to reserve a new buffer, using the provided allocation if necessary.
-    pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
+    pub(crate) fn reserve_new(&mut self, args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
+        let is_oneway = args.is_oneway;
+        let total_size = match &self.inner {
+            Impl::Empty(size) => *size,
+            Impl::Array(array) => array.total_size(),
+            Impl::Tree(tree) => tree.total_size(),
+        };
+        let mut result = self.reserve_new_inner(args)?;
+        if let ReserveNew::Success(success) = &mut result {
+            if is_oneway {
+                if self.free_oneway_space() >= total_size / 10 {
+                    self.oneway_spam_detected = false;
+                } else if success.oneway_spam_detected {
+                    success.oneway_spam_detected = !self.oneway_spam_detected;
+                    self.oneway_spam_detected = true;
+                }
+            }
+        }
+        Ok(result)
+    }
+
+    /// Reserves a buffer, retrying after changes to the allocator representation.
+    fn reserve_new_inner(&mut self, mut args: ReserveNewArgs<T>) -> Result<ReserveNew<T>> {
         match &mut self.inner {
             Impl::Empty(size) => {
                 let empty_array = match args.empty_array_alloc.take() {
@@ -166,7 +191,7 @@ pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<Rese
                 };
 
                 self.inner = Impl::Array(empty_array);
-                self.reserve_new(args)
+                self.reserve_new_inner(args)
             }
             Impl::Array(array) if array.is_full() => {
                 let allocs = match args.new_tree_alloc {
@@ -185,7 +210,7 @@ pub(crate) fn reserve_new(&mut self, mut args: ReserveNewArgs<T>) -> Result<Rese
                     TreeRangeAllocator::from_array(array.total_size(), &mut array.ranges, allocs);
 
                 self.inner = Impl::Tree(new_tree);
-                self.reserve_new(args)
+                self.reserve_new_inner(args)
             }
             Impl::Array(array) => {
                 let (offset, oneway_spam_detected) =

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-22-a0ccfbbdee15

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

