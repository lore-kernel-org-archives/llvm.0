Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994389;
	b=YeqeFXMCyZll1GaIl8K3GJZ3K1VG7RyyAOKS8XtTaIvvM4cI+rFIjo7Xe6Vew+hujJyX
	 BxbTau9phrS677/tCYO/u2GKnTOCdl+mZ5gg2wF5QOyeP1RpF1VuKEZN2P4xz23p5dt3L
	 f8Sl7JWFCb4naoSa4J5+Ai0GtcmDbtGYAOWWMjb9f0wb/B7wuW/Zqr17ob7dlBwwd10f8
	 FHgHOFHHWEYyb78pUKUFl9/CNi4Fp1XzoYUY/HXJKYNNP/MaYtWfpTP9THvhW0lOhQzk6
	 rcOb6F60pVOp5PF1vi4U3SfpAkZN2jsfqZGkUUA8n1Il6ca3Puf7/O21ivWeyVvUqeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
	b=c2RyV0Q7t/MnY51EXLi/5IqpazA0tVP4krLkYeOReuN3QPEuDxm6o5SvCDaPX+BH73jK
	 OXwuV/EtpDVAz5SZ+RDrmT75hxHCJEtMkgtLQlhsYqOyjD5tKNMca6RpxF1fo7h6XFMUR
	 V1WAA/OQjBzNHTOe1YpKx9jXqapzW/vyFvWcJX5C10UoDncaH4GA/ns525RTmX1er/ocv
	 4QHCmx2746ZoPk/lkfWaN3u+3yFN52mo/EatbeP60Mav8FZX3COarsO57S2h4cxs6aEcg
	 DH5lMZ57k57Ym1Gt4axC1Q0SINmpwej1Ag7rFFtADeGPa/UGyeh8e+mWq5jFmvU0bsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAtkGuq+;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD08606A32F
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CD08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAtkGuq+
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so375164b3a.2
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994388; x=1797599188; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=QAtkGuq+MCgy7Ml1Uv8Y52o1yVKzK/muts01tVwTln11P5fJnmLN7qHNyOakPQPyJw
         KE5QZX9HuNzAQGCSXzAqNToErxsYhNAnvYuWuEAps1Y+5TPVlZcIC6AS2RkzMOeOxvn3
         16qYzEc/SmBeY3oLuUavNs/g95e33Zt5rNPrYXkDbIAKuIMXEumHVEam2uT+5/Lm+zlQ
         UXY9Nnr4J6y0PI5SVdGW+D4F8P/j8FcfYE4P/00iT4p4EcxPqH4eBssGbEWqWp2PSFcQ
         ASG1S2mgdB/FDicfKWFeQ9n97rhyruyQIY8fFBv9ax08W64fxl/yzB6RUoNRO0Fx49cc
         v+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994388; x=1797599188;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cMx/x/lJfi458UpUDK/U9eawCXg4tFOI1hw4cYaaxNA=;
        b=Tit1NsKKcc1qTrN8BTF/gm7cQaW8bbxMG8/bnJCU+4EplK9O8uUI0dmcBY43pvgPoi
         i7GtzWMr8xFkAJx2YphpMRvdv9VT91ePbHlz2TAg4pQv5n8fC4rOxgqW9kmY95LLwySA
         PltvCM8TZe/DIHYQKxzIWkbStpqbnzaPSqIpZo8bYUyhzTb3FqErwlqAgO7cZ1kI/rMZ
         /rl+viSekR7EzqbwdG/CMTxjDRVGeiyLL4jaj06DxByktGIFkWDTXjXztgoDsPGzTx5V
         3OcB+khR52Kt0w1RmnzRu7qLDdgxfFZ97+r69UHjLK7AtGNbZKuXvZtSI2R/De/WhmQq
         7ROw==
X-Forwarded-Encrypted: i=1; AL+hErFuyl3d1x9w+GA3w6iW54gIBcrlz0FZwf3c2GEUunid/BFqWyIkZX3tWtKM96FTevK6NtSf@lists.linux.dev
X-Gm-Message-State: AB4q+uF9743qYPbfYoejcogSdtq3NjL0KnMETk6uKG39eJDk4KCrotzm
	br9d7bgHOgHkj/1exSUHHCSc8NuWHlqG3OrCycCXaA7vuCzRf8xq4Z27
X-Gm-Gg: AZFdTZf/rTD9aUcRxf4x9U4T9UEnC5Xx1IWX5ZaGtJJJfoBopdLW/6PKIdQcPlmKO7I
	x5zJPv7VAYDZjfeWC6m/6d/mgkSR7ZUv2ITSneDVgN6yiqYEr4DMkwiGj1sTXWbwKD3C3FYeSXE
	2HRfnygONoIUOUyR3ZKUpg8HC8KwdZ7UZu4YBO4f5oi0pHK0lRnFJ/UIgA4K7VgnV0pQhOCbllN
	W8xFHrEua4xhqqQRFleNXw4mhREtGDhaJZ/bWhFwsMjADEUvtla2Dv96H//iVN1M5SvkejHPeRP
	a9fsjn3AvE/qeQBFGoXFBwkWmS/6MIxorcFlY7KuP7KMgUOZDGF8ub/a5BZ3f3oxPXsiiDwyGgQ
	BneiVPjtGrXEqlfRG0ZsmLbH98zTePuQgz5HvksDcO9ikCRJGzqfXZKXn2uencvYR6vi13nbZbP
	7WlL/pNYrxKf2pdyqBtvnhys+zK/eulN74ngakhZtmSu/f88hJGzyQb+jnJPts9BdsouMcQrLPl
	Z5GTyof6y0gdJK950ThxLn2Oz7CtrviQ6y9+Xtdu5w6yfcTgNBYbI8twxstGgeNvfxLiefU+GAY
	K9XG0xSOM91kezK47NJieHzNa5O2PdpqqDg1NmocCX3wUgo+ZhSHzQ0GgiZowBIWu9vszM1OdNu
	QHzT6iaViHvbhdQFqoh78m8Rbhw==
X-Received: by 2002:a17:90b:3c0d:b0:3b7:e55d:1fc7 with SMTP id 98e67ed59e1d1-3b8ba7fcdf3mr2175098a91.32.1796994387649;
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm3815610a91.6.2026.12.11.05.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:27 -0800 (PST)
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
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report death notification allocation failure via BR_ERROR
Date: Fri, 11 Dec 2026 21:06:15 +0800
Message-ID: <20261211-binder-review-17-v1-1-37f9d1db3ae7@gmail.com>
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
X-Change-ID: 20261211-binder-review-17-c30d8ca0ced4
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

request_death() queues BR_ERROR if allocating the death notification
fails, then propagates the allocation error to BINDER_WRITE_READ. This
reports the same failure through both the Binder protocol and the
ioctl return value, and prevents the read phase from delivering the
queued error in that call.

Return success after queuing BR_ERROR so the error is delivered through
the Binder protocol, matching the C driver's command handling. Failures
to read the command arguments still return their user access error.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0017
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..15f829d4ddb6 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1278,13 +1278,15 @@ pub(crate) fn request_death(
         let cookie: u64 = reader.read()?;
 
         // Queue BR_ERROR if we can't allocate memory for the death notification.
-        let death = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
+        let Ok(death) = UniqueArc::new_uninit(GFP_KERNEL).inspect_err(|_| {
             thread.push_return_work(BR_ERROR);
             binder_debug!(
                 DeathNotification,
                 "BC_REQUEST_DEATH_NOTIFICATION failed due to memory allocation failure"
             );
-        })?;
+        }) else {
+            return Ok(());
+        };
         let mut refs = self.node_refs.lock();
         let Some(info) = refs.by_handle.get_mut(&handle) else {
             binder_debug!(

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-17-c30d8ca0ced4

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

