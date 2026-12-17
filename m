Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494012;
	b=gvGz7L4tBV3YowqejarvLQ0crJs9JgIkYYrW8/L9Fn3HPyZcyz6TQZWD6DE56C2oqMGL
	 RODg+fw3qD6NzkXKNl+V7Hgad1WfrIGy3mD2JIxEhQSvYtpfs546YrOOkV+NZot2x3YWG
	 E5iGvBQKHJLPxGVl4gev/kNEn2z9LYBvY1FBI9LK4TdNdC0MXYnVzVT+g+B2L+fDtHFc7
	 /80uPriVXs+eU6L0zilALbwTpMgzJ0yCzRnwDM6L8Q1gQ7PMHSqQ/hFps2sP054tR+HP9
	 2sVjI13+7JhIkB23ts7JXVVUp81EaJ2De51m+9Cy4kwKy/mqxSWfMhTZfJBdG8PZSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
	b=wLkBBUb2GrEIRmICv5WGlMWv3IUnD1SesidMbvtC6Z1RREEr0Nd+BjicSM8gpCg/IIhQ
	 DBurje+QS8+MmD3UsGSd6ggqZQWDss9z1TUfDpfeY4oP4APl00yOAOh5Rdi/Ih/mFFjX7
	 DI2YCLUdDv/pQPvoq9Vc9MtUO73+HLDxL3XHX4OOjw7wdyDzTDfPPZrHu+FQmOlnvKmls
	 oNcfJKD55H0oKbv2m9vFS7IHZde+3gPcTn3P3wlFT5O7DwKX3qVww7lhQ/JkTC/Re+ynq
	 OQfWSS/d2g8BqmFm1uJDCEQpRZKT59NOxmfBhFCvFp4vxUR77jtsm43vlgfKtORyd6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a48PSTfE;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE6B606A31D
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 07:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a48PSTfE
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b2382bf051so216669b3a.3
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 23:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494011; x=1798098811; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
        b=a48PSTfERQnA5jEGrD99Gx0mflK2BM9bIhaKHkddZl7LrdiwJInzdFVjt0M8Fvgtle
         GZA4Zt+/rGz+YPYPqJGi0pnsuWLJv+Pv2E89+AE/vRilF9ltLj7fTSzSJ9vTYjEvzXbr
         L/XD3rKuVvHdQu7MaJ4uCrzHIE46EqaQlhhRnVsCcM9hqWTuSK46FTDBdv7S7i5cG9d2
         whttDVq3+LV3OjW1C/6FQua0rjPHWKUqoB/cnapFmZxvaAxkdJ8PbeG0uYhdUQkPRACE
         LzbP0gOGcAJ0X27A/OzFWj1WL2fC2dvVbI/YQHRKQU1Nwe2Pg1pnTaksqp0elB2bZ4Xi
         sGcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494011; x=1798098811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAbYxri0jdTDdps0O7mdmoEkKWM/MXyfuExKQ2g+4eU=;
        b=UuI1bz8PX4TS78BrFI7nF/Ur6unjF+ZkuLBP9U1YQoc5uQGzcrbq1g0y98bCUTPhNV
         1IFcVYACI7E0t+QBZXb6cNPnZ/lW7dp+BULpU+hdmct68wSlGubCAlsXcAeMfgrpXOOI
         T51UVLj6wr0bMaU2D1Sj1H7EKK+XY2b3ZatHT5PbFXsu1/+fTIFWLoQIEVmZkAbBaaA8
         vwNePGcenbsxMvWCbCX6hCzk2CTMH/edfIv1V/s7E+s6CtDVQBSdiMzo+97+7NY3Lbvn
         rbAg01Iet8sGxxrUsRwDjM+mqFvDxU7gFqFh7z6B2De12bnYTvNLlNKd57bM001Duziq
         fCqA==
X-Forwarded-Encrypted: i=1; AL+hErEm8YyHOC63mMriahANGM2IvwusfyaaYeIFKon0CNQ1w/rKTTdp8qrvS+ohL9FXvg1sQpRS@lists.linux.dev
X-Gm-Message-State: AB4q+uHLyvA58pGvSxOb/zBhoxH7p6isnVUPboVxp//2AelylT5KOAk7
	sXkD/bDhTMmlDaRCcFPmahCBkIuW+9lSYma+SCLwkbH+FwPKFOKSZqR0
X-Gm-Gg: AZFdTZfMWjo9qDyZR9Htr27zAE7Kmmj6yrDY0hu/tqRUgSLUQR3sfmS7P8tfOmz9M0f
	VrAXLQMZrkXGefAe1hwIQ84Za/473zYJXr9noY6sFcn1d1cRkitWwlIOcEW//fRIzGUewgOePJ7
	wy+XvdB2AOvcxYKGzDwsBr2vetsgbCAdG1nI4Nt+iksTp0mEv4bjl2iM60zYajbaDnraU+r9vfc
	n8KENnWxn6Q8Vijg0ivrXkzkEaEVpME0LWsSxyKE+eC2VZfjTfZUYTq3o+3dULCnKwSkXwUgHm6
	t1cgI94YW0rrfHr19tEYSUoqh+sYaALCrZyfis5BeHNEpF9uxsmHoj5Fwd3zIiSONWQ6VMjfTul
	dUvOOWyddKsm5esF2F4/64F73gtqH+fG+80SaqPCrPfzd9ZhTGDaK4Zkm74T9Gjc4jPAAz7v8mK
	Zun6trVb+tMDcAtJlJSY+6/V39iNY1cQQ/GTmvIuJwm5u7WJyDEvJeBIKz/ecjkKHsw26kuMFB7
	O1OnzPmrJliLvzXgaG51D3VQX5qcr2FLJQPBeSemtOaqF2hXgE9d3xefvCZEwJMSFBefuK8HIAw
	UlmxXeBuFO1nOGemJ68bNusOZkdzlkE3ktUo2ebokd7qezqifj5P0ZxnvXeWfCmZ6vd/+48cWqF
	FASTWLW89ST4+5RikXk/h+JH0DT33uQfSkzpx2daLvi9ZZSM=
X-Received: by 2002:a05:6a00:1f04:b0:8e2:3cd6:4243 with SMTP id d2e1a72fcca58-8f21091addbmr774638b3a.22.1797494010955;
        Wed, 16 Dec 2026 23:53:30 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:53:30 -0800 (PST)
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
Subject: [PATCH 2/2] drm/tyr: stop polling AS slots after a command timeout
Date: Thu, 17 Dec 2026 15:52:32 +0800
Message-ID: <20261217-batch4-work-v1-2-43f61b22479e@gmail.com>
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

An AS command that leaves AS_STATUS active causes every subsequent
command to wait for the full 10 ms polling timeout. Tyr currently has
no reset support to recover a stuck command.

Remember slots whose readiness poll returned ETIMEDOUT. On a subsequent
wait, read STATUS once and return EIO if the slot is still active.
Clear the timeout bit once the slot becomes idle so that a late command
completion does not permanently prevent later commands or teardown.
Also recheck STATUS after a polling timeout before recording the fault,
since the task may have been preempted after its last register read.

Check readiness before writing the AS configuration or LOCKADDR
registers. This prevents a retry from overwriting parameters while an
earlier command is still active. Validate the slot before accessing
registers or shifting the timeout mask, and preserve non-timeout errors.

Link: https://lore.kernel.org/all/20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com/
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index cadf400d2f19..3522444f3674 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -150,2 +150,5 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots whose last readiness poll timed out.
+    as_fault: u32,
+
     /// Parent device used for logging.
@@ -179,2 +182,3 @@ pub(super) fn new(
         Ok(Self {
+            as_fault: 0,
             dev,
@@ -217,5 +221,8 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Returns an error if polling times out after 10ms or if register access fails.
-    fn as_wait_ready(&self, as_nr: usize) -> Result {
+    /// A slot that previously timed out is checked once and returns [`EIO`] while
+    /// it is still active. If it has become idle, its timeout state is cleared.
+    fn as_wait_ready(&mut self, as_nr: usize) -> Result {
+        self.validate_as_slot(as_nr)?;
         let io = &*self.iomem;
-        let op = || {
+        let read_status = || {
             let status_reg = STATUS::try_at(as_nr).ok_or(EINVAL)?;
@@ -223,6 +230,30 @@ fn as_wait_ready(&self, as_nr: usize) -> Result {
         };
+        let fault_bit = 1 << as_nr;
+        if self.as_fault & fault_bit != 0 {
+            if read_status()?.active_ext() {
+                return Err(EIO);
+            }
+            self.as_fault &= !fault_bit;
+            return Ok(());
+        }
+
         let cond = |status: &STATUS| -> bool { !status.active_ext() };
-        poll::read_poll_timeout(op, cond, Delta::from_micros(50), Delta::from_millis(10))?;
+        let result = poll::read_poll_timeout(
+            &read_status,
+            cond,
+            Delta::from_micros(50),
+            Delta::from_millis(10),
+        );
 
-        Ok(())
+        if matches!(result, Err(ETIMEDOUT)) {
+            // The slot may have completed while this task was preempted after
+            // the last status read. Check once more before recording a timeout.
+            if !read_status()?.active_ext() {
+                return Ok(());
+            }
+            self.as_fault |= fault_bit;
+            dev_err!(self.dev, "AS {} command timed out", as_nr);
+        }
+
+        result.map(|_| ())
     }
@@ -253,3 +284,3 @@ fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
@@ -296,3 +327,3 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
     fn as_disable(&mut self, as_nr: usize) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
@@ -396,2 +427,4 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
 
+        self.as_wait_ready(as_nr)?;
+
         let io = &*self.iomem;

-- 
2.43.0

