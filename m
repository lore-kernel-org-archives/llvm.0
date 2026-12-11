Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994426;
	b=KXr0lD6lQ1LxoYkP51V6xX1AovknY+owLmAsz52xGTOA9N4Ekvy8klB0vox9a0ILsHH0
	 FGpW5r1953F2dGHAOc/XyouoI50r12JS01X8HCltTUUW/f01kCs2uFdRTUgbiNDii/9NL
	 oqy7Pr4dLSOVIPG+XKn3MgTQh1Hji9f8y4l9CMDJhobu/BrOMgjLwog7qE5FqY2inB2IY
	 NS/oMLQYYXzIbognjOLeEcaWRb3vtojTgJ0HWO6pyxXY+E9sHCEYf20AL0Cpa/eTYYuj6
	 qdnDqcLjwyDV9a92edvV1Wrcjl6ca5rbRfv6qeqp0vCgnvpEyG0z8oSKGdco7I9K+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
	b=L1ynkHPOI8mZeOvzZZpbpzWQVsKDg6HuComKBi6mWuCIfgSAXycNC45XVI01vFF47CF1
	 Y3IY7W5ox9+j9hQaM0WjGvR0a+NihGkuMUlTq+7nn9oTPLC9jwjDyVZSxMVcDaasBfQVA
	 eUANmg4SwMbRBd0k/jI8ONQKBBZX2UVRC8PqoJvwJomYv8uNrBsmPXcXQ21odwTA1nr0a
	 0ehoZRqXC+ulAvL6vfADolQRDxPa3WdxfwuaMDpraDf72R8DlxZAu2fXu+WcqMtqKRMAT
	 WrM+Wt7OMVTVheDHsXdS3IC1ZpVAjtfKJIZ3XUKN2yeXmLb5GNEiv57F2f/J4DHo4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/g4ShEp";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D68606A327
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D68606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/g4ShEp
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso452977a12.3
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994425; x=1797599225; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
        b=P/g4ShEpaMoSvbReRxJ5T9rxf7N8m4nJg9xAfhdFXEorn73SBEUYTv5chMnuTJduWy
         daJAntPSoZW5KQ5KWLPYZcgNEOxr6+Z8gwWay090q2liPovxIp017A7CkM7hN7saN/JW
         Ioz12jIKrl/yNL2aaV+1qUqEpSQHHps+FgxekBsaYpVQmAbWCGeiDgl5o3y8SewAYJeI
         7sYYjdDUya8qZv4we7iGFqWso7oK/Yw3ryKam16lCAA/UQDTDyarFblYXbkW9wmfC/PA
         G5lbpDMaEe72ZSSE9rl1A7E02TsQF2GhhpIsGOVk2UC+Z8b/AVVC0Mx3psAqluPtmiIA
         4KZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994425; x=1797599225;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PaaT5a95K81QRWQQkNX2C7RhGDglYKivNKJDj3P8QpI=;
        b=qPoU4oMVOaGwmROc4bXSJ+xAlOAma+tVOGhS/57ZBQ6OJZrMxqpGnLURGCDE1FVyZ2
         TCDVMhHceEFt1Nc35BROv5S4ZYy1ckSImJJLtd9Hcc4r+QzvyvNjIVVgkmu47r/4Okwb
         gcVX+Uv5788JFrCpYcbX5ZIF/pvEB8XGPrZBKXj/Ex7p8u5yt00PkewQrzicEJuj1wPp
         xyl/KSR3I4j8Qj5+acZ0js30X+G3FZzcZ8aKrjkkMvHVK54ftS/s7hFFCGBfXp/Fjll/
         MLKx3degwHioTNvjeGiKVXdqA3bn1mY21e8FG/jJV5DfPx9nBJVmyXM5P7uv5/Bz/wIs
         zu0g==
X-Forwarded-Encrypted: i=1; AL+hErGgHlCUsTeGwLXkysD1Y2rFh/WV+3jlFqQjNbGGMcniJT4/zMDZjCZJ0ADf3ILRyMTnMlCN@lists.linux.dev
X-Gm-Message-State: AB4q+uGyT49Ruze/JJwvikhZT2qSH8X+W55RE1yRGyKv5ch1Nj3mIG1b
	Ytwayj69mH0WYpZOVffqfRAxDXEB4kRD/XOAWihCv69/Q4/T/qoykHE5
X-Gm-Gg: AZFdTZd5i9NaEE5vVtKnlfFjU3T2I+PJs916t7kYS+JjJSwGfqqoeEtsllxGbnZFj/k
	qipj/qSaNJtHbZ7Y81WzwWMb7X/Qsy9GJQ8L7CthMjTWMMq88HH0wJbRLs/KMOlVyt18EXoRaQb
	yR6YPDZ8KvJXGPoM+NM7BjEr3HZNRnC/nrXB6JLX1UXnVgHVXVTuwn1honHNljbcuDm3G8TZ5JJ
	0zSJZoTlnzmDkqgbKhkrzyBPG5R+ylkMLSs/ZPRlNH+8drgIurlcABS1m+ye3Jd/R7oVN23KuPT
	kkXZk2pAKeIMDq6AHtyjZcuWUs0dOj4vqIwusI0jT/Dwwprl8mZxmOWHShc01nAw4OU345y2wib
	/YzlCkR3OjQFl0MiRDCuEhqTCQbZGimI+AofrF+mPf0iouvNwdM4KxDYVQhHa7W22sRFmkuyudA
	2MziJwGq3pf0gpl3nA7j1RfmuxUCtlgADdZoQ6KnleMLnn4TnjMjH4uznvjVtJMZGaQPHu6JTdu
	YkUHMn0/3ZId8oiNIwQsCHsi5pcKGsT9V/m3qH/JpkIDYsm1JFUn5zXQ67wtq1WZlxcntTWkO83
	WA6F08vQR7aPwFaMnSOmHgs3vwtrc0h/Ce8bm+43ZwOKgKsuieZEYzomm1XmBVOkGZuoUnIIoQi
	7qAhy78MxkdWRZBXzFwgANvm/wjLfZmre0rKrIf5xxXGB74E=
X-Received: by 2002:a17:90b:4acc:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b8ba8b3b9dmr2207265a91.58.1796994425536;
        Fri, 11 Dec 2026 05:07:05 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f206dd2fsm1774546b3a.31.2026.12.11.05.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:05 -0800 (PST)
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
Subject: [PATCH] rust_binder: do not send a freeze-state notification for a dead node
Date: Fri, 11 Dec 2026 21:06:53 +0800
Message-ID: <20261211-binder-review-20-v1-1-d39397be938b@gmail.com>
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
X-Change-ID: 20261211-binder-review-20-6f6f77c25a76
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

A freeze listener can be registered after the node's owning process has
died. Rust Binder queues the initial FreezeMessage and reports the dead
process as unfrozen, while C Binder accepts the registration and skips
the initial state notification.

Check the target owner's is_dead flag when delivering a state
notification. Use the same owner lock as the freeze-state read so that
a message queued before the owner died also observes the current state.
Clear notifications and duplicate-listener accounting continue through
their existing paths.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Link: https://lore.kernel.org/r/20240926233632.821189-7-cmllamas@google.com/

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0020
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/freeze.rs | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/freeze.rs b/drivers/android/binder/freeze.rs
index 69e058e6d818..4a866eedf382 100644
--- a/drivers/android/binder/freeze.rs
+++ b/drivers/android/binder/freeze.rs
@@ -120,7 +120,12 @@ fn do_work(
             writer.write_payload(&self.cookie.0)?;
             Ok(true)
         } else {
-            let is_frozen = freeze.node.owner.inner.lock().is_frozen.is_fully_frozen();
+            let owner_inner = freeze.node.owner.inner.lock();
+            if owner_inner.is_dead {
+                return Ok(true);
+            }
+            let is_frozen = owner_inner.is_frozen.is_fully_frozen();
+            drop(owner_inner);
             if freeze.last_is_frozen == Some(is_frozen) {
                 return Ok(true);
             }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-20-6f6f77c25a76

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

