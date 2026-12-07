Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651292;
	b=eXMlf8S6MPRPgpuDPBs/9bj9I0WXaVax/7xFj+XibMcrS/FbA5Tn4Yir7x+DPC71srZ9
	 Btqw8WLSQma36RtEv9FhHrEmyFfls4mY4B2dEkHz6BT1DBb4rSnEVXvbdutG0dqEii1d2
	 yIZ21I6VAGFAndqlV7GhGxByw3rAllU0dI2pqJXcWiaIw8gxySEY19Nwk5sKu1d7TgRR+
	 crpLS3poHnvYQhNc8rQ+XtlsXgO49KYp3X9bG1i879remkOzxmzkXHqEylRWmYifXut/Q
	 KuGuNqaBtGH20ourEqRlVK8emFREmskxjrqFDk5QyC3/z/CkKZMx9bInbIkSSWmSReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
	b=jVp+X0Sp6u9LdbLjEmC2SVTCCOWhKpsXkEI0VyzNyVXfPp/9vR84JSn3oLMU3TEURPm7
	 1tTHHNC5d80w3utkUp0quXsYEL5yjGlJCX6i2l+sWRCJzBQb1hLphEhgqz/UW1QZDz2YD
	 ME+0v9wsfCfSk5DRaxDCnf4yfc0g4+y+yPoDNzaymdNjKslN5nEBo9a3jB93MuvzMoafG
	 VP0RKctXdK9N2hcT6Z0I+u3HtjQdTADuY34SW1VLUw5b/3L29U5Fin4fb05O0gpQNdPUW
	 99xKP+I4jKhn6tvUzqso2vQ4xboJyqLqjJqniS6bEbug5xPjZ0IdjysilHq4/gHySdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHAy9FnA;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1456606A31D
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 13:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1456606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HHAy9FnA
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso1994504a91.3
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 05:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651291; x=1797256091; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
        b=HHAy9FnA9XwdVBc+oG6zs+JyClTKxy/gIr6e+g7mD1F8wUr0tNC6q4PcDoRTwzSns1
         CZq2eKNuBwPjLZDpNrpA+4kkFe+z+fKHJnsIwmxDDiMOwlz8rcP9DtmvrzceyxtY9SwV
         e954yxyUjBfXU9qHs7J1wemp1CzPXBYem+mFCbtzjX4PzNQb9aYgPv/54Q8PBZPtsESz
         k3G7zPulsMRnyG8+WuZPffnZ6VVePleHQuubjkhI/qI7bOIZBnNAVKNf4lMXNwrdmm9H
         8Fh3yShWOkDS2O9h9uEjuZDbzogTejYGgleaK9gY2NZFhZwXXyuV/HF9KmAxoGK+p6v1
         8UFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651291; x=1797256091;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+X6Z9nlEN2zqSywaarOyOMahCv3yiGg/WV+hIPPoAOM=;
        b=qWNGWA9wf2hUtKjqqsQvyA4QOO69ysNOAsMqiydAan3qIitHq0vT/ybAAoVqXIdylo
         JqIn3xz/ZbKNXdRoUOZvd8nxXu0W150ILaULMld2UGzl2mGftRzrOuSawWRKVu0pHrIg
         kR/JJcJar2jrd8fB5EcnLMqtXrst7WyvcS00hdpXirpRHjT4D4ESKJPq1QIE/6iZzBja
         WRK/4gsarN6cVQLS60qOFlYKjRTEHjkXi7KN4naR7wVNLGIf5WpEdAhoyxQoRwVTmkZ4
         ce2YDYInIwNlJBgbdssqSFEJS9h7cb8xNWvOKd/WTfUrXIHkExJr32flvMjOQBA2gIW1
         KEwA==
X-Forwarded-Encrypted: i=1; AL+hErHBwtovYc+O80lHT9an8nhTlC3+jqPfJlHxXTUQw/Ajw7dkrYwDtPLVVDUAkopHPCHW/CO/@lists.linux.dev
X-Gm-Message-State: AB4q+uG8K05EZbgOFU/ekpqSYUa5OWs2jGwyJGhEHh5q8vasD77tklEn
	fb3IhIqM855KOmld36V0H68tjg/sNlu00PTXHpY/QmqN7X9Mo3wCq9/Q
X-Gm-Gg: AZFdTZekRmuc/x/pIJozO/h8VbwSpRuZj9sOjz1AUpaBJE7QA3YE7HeMt0i3+LS2T9a
	bbpVT2qnoFM2pT952JdpqHpsLTb0OEPUlJJ/V/6HA/da6tl54Bf06znvYe4E5X0iV69IevVzAhp
	rnEExDh3J4tnLwPCOUWbgNHJoBceqUaGJJBz1V+tvvDXK1TdGXVTOUhKcwqs2BrURiKlcUmXpFa
	61QAbi/pnK1FkwEmvABfZF50fM1BUbrDi//kofGhe+eL7wjRv0DpH+IiXPIb+C6J7IGrZGeo4aH
	PKFKkkXZ49M4p3YCDFnzrcK13q44cDdQFbKFWj4L88U6BUClXNX8gAmwxxeQ3T4j0TQUmuRTvr5
	mOVoDeYRnwSJd3DtGZcX8ImmruO5+ffWersrS+8tPIHE2VeINHk/ffUu1Qux9iRFfFJovyB0Mhr
	liUKpLkNwad+V7NAUGhIZCnaJbt5qrXFtmXvVWLP0CqOlvQNKeItmVS8QoBs/v7oSLdjZ7/SYPT
	Y+PCvo1DR2uDOjVUBxUTntIWHpnpZah/eEYGEz6h64ObBx5XXi+wBW5ylsC34WgC/k2Evsz7lnv
	grJ3kLBeHv6N3tH29/XoVaOvS3uq7TleAzSOgPZkcrmb1d13duyrGgoIF6iImd7qlA8TLm1dxbJ
	XOvKlDZSxpXylFoF+2luzg7Ad8tceOCT+yPRUgb5paXeadvk=
X-Received: by 2002:a17:90b:3807:b0:3b5:32db:11b with SMTP id 98e67ed59e1d1-3b5e0658b61mr10356563a91.22.1796651290724;
        Mon, 07 Dec 2026 05:48:10 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm4017804b3a.25.2026.12.07.05.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:48:10 -0800 (PST)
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
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] drm/tyr: stop polling AS slots after a command timeout
Date: Mon,  7 Dec 2026 21:47:55 +0800
Message-ID: <20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0008-8a3b667d648b
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

An AS command that leaves AS_STATUS active causes every subsequent
command to wait for the full 10 ms polling timeout. Tyr currently has
no reset support to recover the slot.

Remember slots whose readiness poll returned ETIMEDOUT and return EIO
for subsequent waits on those slots. Validate the slot before accessing
the register or shifting the fault mask, and record only polling
timeouts. Other errors retain their original meaning.

The first timeout is returned unchanged and logged once. A faulted slot
stays unavailable for commands until the address space manager is
destroyed. This limits repeated waits during error handling.
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0008

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..969729818012 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -148,6 +148,9 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots with a command timeout, retained for this manager's lifetime.
+    as_fault: u32,
+
     /// Parent device used for logging.
     dev: &'drm Device<Bound>,
 
@@ -177,6 +180,7 @@ pub(super) fn new(
             return Err(EINVAL);
         }
         Ok(Self {
+            as_fault: 0,
             dev,
             iomem,
             as_present,
@@ -215,16 +219,28 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Waits for an AS slot to become ready (not active).
     ///
     /// Returns an error if polling times out after 10ms or if register access fails.
-    fn as_wait_ready(&self, as_nr: usize) -> Result {
+    /// After a timeout, further waits on this slot return [`EIO`].
+    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
+        self.validate_as_slot(as_nr)?;
+        if self.as_fault & (1 << as_nr) != 0 {
+            return Err(EIO);
+        }
+
         let io = &*self.iomem;
         let op = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
             Ok(io.read(status_reg))
         };
         let cond = |status: &STATUS| -> bool { !status.active_ext() };
-        poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10))?;
+        let result =
+            poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10));
 
-        Ok(())
+        if matches!(result, Err(ETIMEDOUT)) {
+            self.as_fault |= 1 << as_nr;
+            dev_err!(self.dev, "AS {} command timed out", as_nr);
+        }
+
+        result.map(|_| ())
     }
 
     /// Sends a command to an AS slot.

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0008-8a3b667d648b

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

