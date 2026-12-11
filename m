Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994464;
	b=UOLLRbkQxFCmvdVRcWPaeiuQsgz5XQ3rBIRMNHBxqMymhO9qOXRmjZGzGdjzCu9Ldf1q
	 hol2ZxU8nSfYwSbYHZFbeWHuE0UJe34eDyf0pJ75STaXDIVSYIwMBLYosLewmMqXMPmus
	 fCqg92TQnrR3k3b/so9aZeKmjrB+X2MtbpZ78rh4LM749tbwPeb7KyVcyqLo/fcHjccfF
	 P38z584IIOMukp+lxtByZHq+ieU2Imy2+YAp/7UrRlUPuwWIUYo3v9lIPfhqxbMs0oqP/
	 kWNX1wh+TpDUlyL1KU0ac3yEWy+oGaal1DaCNkNECRae9bPifmuC6MWtCu8Qv6o7obQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
	b=jSO83+6eyjPGxq1OjCM7c/ZCMGCmTLFvi4FmqqJLN7TMB7fKbFoRLiSRygLeYzRZmYx/
	 NOTEQVnDvOyb9K2VeZqeeWnK57ESRdbhtsTCN+roIhmt2V6+c2Xgi4I/M5GV11RGjHEFw
	 e3wpTNdF2KqlDi7M9g9/vIcBe44OxfEo10gaT6cw9C77dSFuFiWjCQRCiHpjH+0jHNgYT
	 GOTbsKoW/NTw+ugwvzpAX4q9IeOE/BtFXM9jBZT+nfkdYZsm80atphPCLZG0AUFU6lMVy
	 y4nCm/PxBKhHHZlqZThHjvV5Ni8JxjkidmAogxavTOWvhAn7qiO/rUr/UWMittk1r8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7l+Wr1m;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40688606A32D
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40688606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7l+Wr1m
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05bc71e01so4974665ad.0
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994462; x=1797599262; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=q7l+Wr1mVSPjqPODkLoU3wPEBuBT/Vnv2FUrsjHH3FUAKTM5b3v29a9+r7gWRnAQqL
         B2CWcrbNHEGXpUr6Itps3EcJByd1g+8ZGFiNRuzlUSroLbsmkCYpLVMi6Sx1ngbSQeHH
         ys3V+yE0CWuTNTyUDOI0hJE59HCjZDPg9OcukQTtdY5B3AhMlvFtfeK+oYFKzHTTj7ND
         9AMFdHNYMQUE5+171zGKyfxUMnJhNF/zwoblREFSj935kBcd5dA0caT0/FlvTay5Zqe9
         2LrVTLTl4hm13XbUo2/sc+tcgm67n2CyvLhaawpqtsUgzJfWY1f53UdkRspxRNFhkOl7
         YNXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994462; x=1797599262;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQ043zKlx42tX4rMRSXMIZpj7CHaq6IzIDBksue5LEw=;
        b=ZN4+5IWu/XsVoYB471zG55qwUBMJvj5WEk3VLj0uL7kUuFMCkG6UyQO5N/QpAcwwBL
         f402t+HBIqajVrh7Lxhw3IdMqS0tR1rSIjKSlFfXLHmedzlMdkeodGztjZAHxabK+mYk
         QdnBS+EMIxCudPrYA0AOd01ifuEpx1QbCc48v9zCxX71BJEQ/FkpOAzNzh2AIpZ0KJZX
         3B4m8OH+JhOKecHTYiwejRE+BnxBWM27n+JtXe0GqDzSmKDefk5dPgGOdyW8Q3fzT+PJ
         VB8THplAXNyDA9DpIVpz7NIzjLpGr+KjqwhvaUBsPYyRjVdORQFj1fl3+oONU7cnMZ2w
         u4NQ==
X-Forwarded-Encrypted: i=1; AL+hErE85KLPt1NSZvaqt2PgiyWm0XUkM3UZqf9hmzY3IzKY6CoWtAeXVqP55/P1ZIHUW0e2cTCc@lists.linux.dev
X-Gm-Message-State: AB4q+uGZXhaisZwZ3DKylduOm33O6U5wJ76HpSBECcQUquy2WPJyvz/6
	9ArmBcn0r1zKAPUe5LsIqn2oqnNI/epa2CIxCQOAuKWlJ5KKOwEB6L+lLqlyM1cgX48=
X-Gm-Gg: AZFdTZdSGygl82Ce/qD44s+nAOYoJijH7AFnfxv3WH/sEhqOXBOJjXlxUpWc4zoYpc/
	gPDCiq6DN/1r2A7BqYjKW7xuduDIuI6m//c5Xe//jzrLOU3FSKxZfpycqP40zar0hmsR4DQfQAH
	uoG4dxALId0c78i9D8maDKsl/fAr0vzrP3rXgIp/m5r8UGrnXukQoMdZ97t4lfdc7QtE+/ZQUc4
	GmJ/GNaDLsLKv+wym+tTuQs9dwCySTxC0LmLkGTC5htZXbKNq/tm58vrpTX8eKMerE/nsefAVMt
	BZhn/ul0PDv4xz5+mjpL88ZnzObxS150zWrZQwFtB9EwHq9QZ5IlqwSFcUJ2mPIiEQb2mtbV5xO
	2FbPfZv2B04vvPipaaXm8u53KOxhosyxVQHki1i7bVZ8rUzS2AtN3SCjVuBGLZjm/NS4rgrepiN
	d2RtihluoQ+WWc+I454sJS9jQgEa8FQrRUxdtI1TeOdwAruY1A6bFKdzGPdMqWmQoqctVgablAy
	S75azbFoDnaH5gBFMq2S15Lc1ohN/Xf70s/FSc7DepAgvKv3i9ULLH456vvV21Ac5CycFcI9neH
	pEIGk6lHIuSQCwlKtFccz5jF89QAqFUoH+vum541w7cCM0I+qaJueNpfaTOwWLZJuY3Wcw+E6Hk
	GXmAwEChfU0ZooetbT3ic0AYmqg==
X-Received: by 2002:a17:902:e843:b0:2ea:8265:7320 with SMTP id d9443c01a7336-2f47bb0a78emr31740855ad.56.1796994462278;
        Fri, 11 Dec 2026 05:07:42 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ad693sm17922815ad.65.2026.12.11.05.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:41 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report EPROTO for transaction-stack protocol errors
Date: Fri, 11 Dec 2026 21:07:31 +0800
Message-ID: <20261211-binder-review-23-v1-1-49dbac49cc3c@gmail.com>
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
X-Change-ID: 20261211-binder-review-23-973632c84ea0
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder reports EINVAL when a reply has no matching transaction or
when a synchronous transaction encounters an inconsistent transaction
stack. C Binder reports EPROTO for these protocol violations, which is
visible through BINDER_GET_EXTENDED_ERROR.

Use EPROTO for the corresponding stack checks in
pop_transaction_to_reply(), top_of_transaction_stack(),
transaction_inner() and reply_inner().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0023
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..e8f93022437b 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -367,10 +367,10 @@ fn push_work_deferred(&mut self, work: DLArc<dyn DeliverToRead>) {
     ///
     /// The `thread` parameter should be the thread containing this `ThreadInner`.
     fn pop_transaction_to_reply(&mut self, thread: &Thread) -> Result<DArc<Transaction>> {
-        let transaction = self.current_transaction.take().ok_or(EINVAL)?;
+        let transaction = self.current_transaction.take().ok_or(EPROTO)?;
         if core::ptr::eq(thread, transaction.from.as_ref()) {
             self.current_transaction = Some(transaction);
-            return Err(EINVAL);
+            return Err(EPROTO);
         }
         // Find a new current transaction for this thread.
         self.current_transaction = transaction.find_from(thread).cloned();
@@ -1271,7 +1271,7 @@ fn top_of_transaction_stack(&self) -> Result<Option<DArc<Transaction>>> {
         if let Some(cur) = &inner.current_transaction {
             if core::ptr::eq(self, cur.from.as_ref()) {
                 pr_warn_ratelimited!("got new transaction with bad transaction stack\n");
-                return Err(EINVAL);
+                return Err(EPROTO);
             }
             Ok(Some(cur.clone()))
         } else {
@@ -1405,7 +1405,7 @@ fn transaction_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResu
             let mut inner = self.inner.lock();
             if !transaction.is_stacked_on(&inner.current_transaction) {
                 binder_debug!(UserError, "got new transaction with bad transaction stack");
-                return Err(EINVAL.into());
+                return Err(EPROTO.into());
             }
             inner.current_transaction = Some(transaction.clone_arc());
             // We push the completion as a deferred work so that we wait for the reply before
@@ -1439,7 +1439,7 @@ fn reply_inner(self: &Arc<Self>, info: &mut TransactionInfo) -> BinderResult {
                 UserError,
                 "got reply transaction with bad transaction stack"
             );
-            return Err(EINVAL.into());
+            return Err(EPROTO.into());
         }
 
         info.to_tid = orig.from.id;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-23-973632c84ea0

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

