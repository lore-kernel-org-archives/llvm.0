Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994414;
	b=2RvAi4PxMSIX3Sdbj/FKQBgYkAzSDsnN57JwieCn9wyWRfSLhaHvLV9wsPBfGL0/bWul
	 /d6DGK9JUh/1xzY8+xv61HyGFQXSfsNNksph+Kcs3RIBnW8vI/SYwJmODlijxwE9+imEE
	 686dsT/Jwecnj8WpRwISEO4a4ntWxbf+QtFwfMrUR9a27vst/gUHs7pF4/GUHYTkRLR5T
	 uXBlblzTM8/i7RCDMrsw/Nd9ng3X+QjCmUt6FEBVv7ZFZfyKZAZHBlY8t/UBChuzytEii
	 kA/YC0MRrPagBuP6CNR0cuiXg/fD3R4wIzuieoqhodaN1S+NeKupIo6BeSxXqYD49Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
	b=h+t5sr32dPJ7TNSdAlOAIsQYXOgtW95jfsh69KRrNsHMu9g3THfky/9t54rNJBawWLSF
	 aH3mRkGnh8RQatuDZK7QaFbyUSFD7UmMu9pemBGwH5JT+OJPq5boI0tnYPoXeohvDKaA8
	 0y5DWs5o9gdiJ5bUqjWtVB795qWCBH4F5kkwKDk71kAhZO29Mvz+p0YNAkeyv85wWl2L5
	 a91WaPaviHL99wodqHRY8MsyIAZEu0qcJ15I+72qwGEJXO+2qQ2DIILAJpVDTYWl84ph6
	 CoaPvWzQAro78liasxpHJca195S99H01NLlg7UYV0UuxmBkflOBPKXOgSNs+6tBNFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFnr3ppl;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE84606A327
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE84606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFnr3ppl
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so593997b3a.3
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994413; x=1797599213; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=UFnr3pplWh+r4GhKwL8fMQ++qUBsRo8efGnkkIS4fxD/4BJARkw3bKmp++9gByWOgt
         WAbaLSx4L1gbN2LTln1KASWPQAKoCjiNpaTlIP37QBJWzsVNe/KekMM3X2q5xN7drKT/
         eeGYonl+a2+uwOumT66T1EqdT2PUEm0SdYxnDoh9Quu11dMJpgeg8RPDWf2jlWp9rdvI
         VmQah3WsL440rf/koIxviGDBuy6TxbBmmE7ZBvM821c/BiQWDwmJ5OqcNLbjD7434iAT
         foIgIMWPoSlSk67NEATDxlWWwmTHPU6zgqziJGg3VgdWUa+29qtUYaj0+8D1MU4GydHX
         eLWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994413; x=1797599213;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhpwJgr3lWbycYSvk8lHxzsJM725ktdmW4DSkjiqPVY=;
        b=b9RWO03SVNAP4oINnB32U/jGr2WBlzziZHeU6Rgy6hFZOOD9HGzUdqCnRiiMhUCqUl
         7ii3XOIZKUBm9L6qzyW5cMClYE5KglQvdtvBvP5tRAs4rOX+HHC9e25z2zSeFmR6bUcy
         TcUzv7jXXQKWkWh5z1r0BidgWUTskf/Mwk+ntjSkT8u69ETLKsfIFlOAGyoZq9ebP2hd
         59eBh90qDlJTwphGXZwli57yo+24Rig+Vjxd1oQr14wL0OPFdClKRxo15mpS5nQowX81
         9INq0xDZoprngGZx+ZWsbGwV0wqxT9yF6Uavj5BOauKYLjvmBixnkrfOsesO/Sftf7aJ
         +4fQ==
X-Forwarded-Encrypted: i=1; AL+hErHpm5y9qSSiF8vDTBtXm0pRAc9bbIrWlD0JaSNCSR/CeYm8FfElbT0JOyZPUX8X6+uerGj5@lists.linux.dev
X-Gm-Message-State: AB4q+uHiG7gJF3kOe0e1kuxj78EZqsSjJM0Tj+J4ZQMvxd1Puej4p1g+
	SMCjlpsqiXVPkeePo2lydaXNU7anmuUyb3hdnXLvZAwQ+VUWVtfomZa0
X-Gm-Gg: AZFdTZcQ1IzwMhFPCNOlehff9N/oEo40eBFQZixLRU8rdKJkqCM0p64RVEYQTG1PczS
	Wv6bTrOcAHtfC5oH+MC37mc9FbZvV9RjttX1F3dakCvD4cxDIuUJSoLkEzoNvVKJUqpRWmSn0uP
	I0BdwftAeTWyVvrIWozwSolrpCPb/gK5uWLSLMFwj4H8Otjd+YnSKDXjx9Slu1TZnIOrLtZ4cFQ
	m9JmK3m9cwt72yxu05fVc+FD7PMe5s9/umTIFIqi2DCmQvlM2yZcqCy8e8LFmtPoK3bYemBlnmY
	zEBFMnBgkr4spwR0WiXcQtpuYOmaodBFVBXA+6CH2u0wWOZqTT2fwXZVjnR58L6nLUELBgWJWpg
	M1FZtWQXQE8qg0ybHgxNhu1MnjTh3HiRJbjLFZDBsYmmT91/6MTI1HJdJhUfPrF1qekzOSvl4oR
	NG1FxA6mrZNjUJt1yZRoEM8kNHNRSod8jgMWu3IUnBx+TuuM99SQ/XHnFpV/q8uiuhXPHtZ6cmW
	a7BJHJcoTB8RicdIS5fg6BUScxHwcgN+CzJSlfdljXzZlp664u2Iu/bxNE9LjwY7oP/qxIRG8V/
	l9w06TuqkXjENF1+9JYXsKswwb2L7F9+IxR65qL/1is7eMq2tSXHX0emMcPknH+0MJ4xBcwsgWc
	N9oi7pHbe5ghTFooUQYMcRB19SA==
X-Received: by 2002:a17:90b:3d88:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8ba6c4daemr2178719a91.20.1796994412944;
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781d5sm1754668b3a.28.2026.12.11.05.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:52 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binder: check freeze notification state before allocating
Date: Fri, 11 Dec 2026 21:06:41 +0800
Message-ID: <20261211-binder-review-19-v1-1-1e03b9c00428@gmail.com>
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
X-Change-ID: 20261211-binder-review-19-02ed55621aa5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

freeze_notif_done() allocates a FreezeMessage before checking its
cookie or whether the acknowledgment needs another notification.
Under memory pressure this can return ENOMEM for an invalid cookie,
or fail an acknowledgment that only needs to clear is_pending.

Check the listener first and allocate only when a clear or updated
freeze notification is needed. Drop node_refs before allocating and
retry the checks after reacquiring it, since another thread may have
changed or removed the listener. Keep listener state unchanged if the
allocation fails.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0019
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.

Cc: stable@vger.kernel.org

Seven source-derived host checks cover validation without allocation,
allocation failure and listener changes while the lock is dropped.
---
 drivers/android/binder/freeze.rs | 72 ++++++++++++++++++++++++----------------
 1 file changed, 43 insertions(+), 29 deletions(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d818..228fc0f8cde5 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -269,43 +269,57 @@ pub(crate) fn request_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReade
 
     pub(crate) fn freeze_notif_done(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {
         let cookie = FreezeCookie(reader.read()?);
-        let alloc = FreezeMessage::new(GFP_KERNEL)?;
-        let mut node_refs_guard = self.node_refs.lock();
-        let node_refs = &mut *node_refs_guard;
-        let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
-            binder_debug!(
-                UserError,
-                "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
-                cookie.0
-            );
-            return Err(EINVAL);
-        };
-        let mut clear_msg = None;
-        if freeze.num_pending_duplicates > 0 {
-            clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
-            freeze.num_pending_duplicates -= 1;
-            freeze.num_cleared_duplicates += 1;
-        } else {
-            if !freeze.is_pending {
+        let mut alloc = None;
+        loop {
+            let mut node_refs = self.node_refs.lock();
+            let Some(freeze) = node_refs.freeze_listeners.get_mut(&cookie) else {
                 binder_debug!(
                     UserError,
-                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                    "BC_FREEZE_NOTIFICATION_DONE {:016x} not found",
                     cookie.0
                 );
                 return Err(EINVAL);
+            };
+
+            let needs_message = if freeze.num_pending_duplicates > 0 {
+                true
+            } else {
+                if !freeze.is_pending {
+                    binder_debug!(
+                        UserError,
+                        "BC_FREEZE_NOTIFICATION_DONE {:016x} not pending",
+                        cookie.0
+                    );
+                    return Err(EINVAL);
+                }
+                let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
+                freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen)
+            };
+
+            let msg = if needs_message {
+                let Some(alloc) = alloc.take() else {
+                    // Allocate outside the lock, then recheck the listener before changing it.
+                    drop(node_refs);
+                    alloc = Some(FreezeMessage::new(GFP_KERNEL)?);
+                    continue;
+                };
+                Some(FreezeMessage::init(alloc, cookie, self.task.pid()))
+            } else {
+                None
+            };
+
+            if freeze.num_pending_duplicates > 0 {
+                freeze.num_pending_duplicates -= 1;
+                freeze.num_cleared_duplicates += 1;
+            } else {
+                freeze.is_pending = false;
             }
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
-            if freeze.is_clearing || freeze.last_is_frozen != Some(is_frozen) {
-                // Immediately send another FreezeMessage.
-                clear_msg = Some(FreezeMessage::init(alloc, cookie, self.task.pid()));
+            drop(node_refs);
+            if let Some(msg) = msg {
+                let _ = self.push_work(msg);
             }
-            freeze.is_pending = false;
+            return Ok(());
         }
-        drop(node_refs_guard);
-        if let Some(clear_msg) = clear_msg {
-            let _ = self.push_work(clear_msg);
-        }
-        Ok(())
     }
 
     pub(crate) fn clear_freeze_notif(self: &Arc<Self>, reader: &mut UserSliceReader) -> Result {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-19-02ed55621aa5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

