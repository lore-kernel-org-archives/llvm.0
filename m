Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803145;
	b=yc7JhnfCIIMFMC0zD9nmNkeiFIeOZydM7msCjNPjo+T9JPveAZybukMjgpHcY3CU91q6
	 R+WuIiM6adgYfqCy+xE4OMu+6+hQk8VWgtoYMyEIXw43Y2zdnP3O58yXKqOTR/nvBoMt6
	 e0HvvMdMafpAImFkmWOK1+3lhQIZ6iHzTkQR+USWBm6FIWKnnHSDO+gcZY5rD+kC9rnt5
	 m3iYhvRHcADajJ0PcVQiz/mF2QHKgJrxz4v0Lj4w7AIZiLtDFFMnYluPnBm11X6fsLxDM
	 diOfVCGlg+rzbtxd20ASg0ioHJBsQUtVRpUhFTXBwRlLKEAu1PwrvmSaywUky2Yaepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
	b=gjSB0HAvN6XtEc7ZeclefukI9LiqvwePJzd/c20OSKN4bePLhBVpBpC7FUDglijmaxvQ
	 k5XrBHfdO7vGC3s5/fu8OY8jf5640rCPYXlEozgSBThwy2un7jMmmrQyiT2kRNvA1oEY2
	 aTQBpIZpLTj/E5kHjPDCJqJHUURyL4v+1xVy8zfSYhhESGui+A9q7LBjBYv3tn2iwS8pN
	 +AvZbcETfErUOvBHhtwL0l4p+BNvBpCx2aHMvYM9BJ25++NoF8OGUQfoiB3nmeM5O+B6M
	 8zy6sqbMjQdCbJ7lrn4SMfACbMzPEjz7f+uluXjgxboVhGlG57gVxTzSqmxlMXWch6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3fNc1Yh;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6413C606A32F
	for <llvm@lists.linux.dev>; Wed,  9 Dec 2026 07:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6413C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3fNc1Yh
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso406985a91.3
        for <llvm@lists.linux.dev>; Tue, 08 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803145; x=1797407945; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
        b=G3fNc1YhcjrCTP1+NrPrYG7Ng0LT14xk83ISEjOTLWPhE4XydV6zqxuf5Bub3C9/8U
         b7TU165D7W3mEz9N2EIGGv3B+8gXU2vB8PMZhr28mQh/bGH6/IuvbXn/qzrmbRgcXXhf
         clxYDNKi/ikJa0E7sspSEvKBTa9BSyhUFyoLvSK8u+Fm033dQSv/wP0PW+VLlT/8H/s2
         zmk5bEfH9FCT10J9SqwYfq8M+SOS8OPbgaSFhKlJVE4LBFi7aOge02cGj5+CgCemPSY1
         FaEd4XC0kBuRGv2PgXVPYrwGkkFQgNa+1ysEEgxDRdLf/KGN5JOSyRP0orKIb7olW1Mi
         MCIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803145; x=1797407945;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wyYLEFLEUgZHnyLoij25w+C7nUyum6VNgMZoknaL90U=;
        b=iiKDHE18Tda8dIkfIBrCr528HSHyBDkc4SGh2kCApYmxz7z1YuQ2XzOAM+4G/td0J0
         wJg2f3ms9o0+UB7LfLmXIaI5DVxYU+VbKGJkPjQxbWrGn9d7DVx/NQaBmWQHE8j62dxa
         URoRXRTemyOCCRxyKOd0E3CrbtkvhopCbYL/4jY5Ka/YvEkPjep3cDU6B7pa92luoNqW
         XC0mJ1rvB5NV6XZotiuN4MqfzdOpszW2yFT8K9doPwWYxxLEQDSk1s4z7fLfy4XaxIPY
         VrA5I2m70/A7aWG3k1EERVf3iqM1WvjpckQDXv4pwvAsv+iK3EWqBfDepEFwe3MGRpSb
         Izyw==
X-Forwarded-Encrypted: i=1; AL+hErFsvAPmf341QTwi5VO6t+A72z4nJDLlPNIDOlBfE06qcYRTyZAPxpOpPfohXitahF+X3Rc6@lists.linux.dev
X-Gm-Message-State: AB4q+uEUcy7HtvTovZ4uOcSTyG4db1MTZCYu1LXrgKCzdAni/frqybOq
	QuggbdpkBZO7fUwgnIITgRZmK9GdCmnJDW9A2hAa/6+48vv5kxOdqAfw
X-Gm-Gg: AZFdTZeI29u3sTjbDhP12g42gf0Jd5AhGFKL6hlUkKePXrVjP9JPbW3xdzL96v53e1j
	3YJKHK4T6jSA4gs0Mfw3Xzs6V6bAq++fChWD6n+dhw9zcdpIi7GpkAsP10O1WtjmnbrnIbP2gA8
	qF6kGhMq+7v5DTUZ4YY8Qwowr6JA42o5Kzds3tOcc8TVM3kzBTPPo6LsVEhJ2iQuZr+cjcr+qiV
	fQDzMYOns4rU0NGomCQqS3zqf3prAvXOwTeJsPtfu1ACiJdSye/cvRHNyysIaDO7e7eM5dGmV5C
	WzQNL4QXTuIACkqWySvVO0YHjQs+J10h1viBdpdm8G98JWnFS8J3qjcpqWfgIUg1e4Mbzdsre2h
	QiHUQbJpyP4jQX2qzUX12I/UDe5LNc0SqyjmRxUGM+UNaG11Ymf4+hrlqTEbtcUg7YmFlmr7y7j
	sAAT35S/6o8qvwR9x6UQ95RMalCw/QJlwnLHxaaeagZ2PlCdE61X0AyzBZE6ba5+h+CLzOHX6Bz
	cxkEqp/sx/ZuP6B7uxu9vjj/pH71d2QuDJHelSM9sEuMI7Xcm5KR6WTL1SaRoI/j9bsFUgBfd92
	BWyCohOljZB3voKA5a9bP7hzCTkB7U2ZG+4zfxu84z6jMr4GIF9y+R3Af4SO7VW17Q3cGjx61VX
	KK+qKF0TG1T+E8A4a5o6aYhg/
X-Received: by 2002:a17:90b:6cf:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b86f6ebdd2mr2281601a91.24.1796803144556;
        Tue, 08 Dec 2026 23:59:04 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884ca7feasm986884a91.12.2026.12.08.23.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:59:04 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Daniel Almeida <daniel.almeida@collabora.com>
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
Subject: [PATCH v2] drm/tyr: stop polling AS slots after a command timeout
Date: Wed,  9 Dec 2026 15:58:48 +0800
Message-ID: <20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com>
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

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0008

Changes in v2:
- Check readiness before configuration and LOCKADDR register writes.
- Recheck a timed-out slot once, and clear the bit when it becomes idle.
- Recheck STATUS at the polling deadline before recording a timeout.

v1: https://lore.kernel.org/all/20261207-emailbox-review-0008-v1-1-2c9eff3e39ca@gmail.com/

Build-tested rust/kernel.o and drivers/gpu/drm/tyr/tyr.o with LLVM=1
and CLIPPY=1 on Linux v7.4-rc5 (fe6ff8d5d675).
Ten host tests extracted the actual AS methods and replaced MMIO and
polling with controlled inputs. They cover parameter writes after a
fault, late completion, recovered and stuck slots, invalid indices,
register errors, normal commands, and slot isolation. All ten pass
with v2.
---
 drivers/gpu/drm/tyr/mmu/address_space.rs | 45 +++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
index 76e3d2df6afd..d3ae28d12a03 100644
--- a/drivers/gpu/drm/tyr/mmu/address_space.rs
+++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
@@ -148,6 +148,9 @@ fn as_config(&self) -> Result<AddressSpaceConfig> {
 /// Coordinates all hardware-level address space operations through MMIO register
 /// operations including enabling, disabling, flushing, and updating address spaces.
 pub(crate) struct AddressSpaceManager<'drm> {
+    /// Bitmask of AS slots whose last readiness poll timed out.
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
@@ -215,16 +219,43 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
     /// Waits for an AS slot to become ready (not active).
     ///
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
             Ok(io.read(status_reg))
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
 
     /// Sends a command to an AS slot.
@@ -251,7 +282,7 @@ fn as_send_cmd_and_wait(&mut self, as_nr: usize, cmd: MmuCommand) -> Result {
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
     fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
         let io = &*self.iomem;
 
@@ -294,7 +325,7 @@ fn as_enable(&mut self, as_nr: usize, as_config: &AddressSpaceConfig) -> Result
     ///
     /// Returns an error if the slot is invalid or if register writes/commands fail.
     fn as_disable(&mut self, as_nr: usize) -> Result {
-        self.validate_as_slot(as_nr)?;
+        self.as_wait_ready(as_nr)?;
 
         // Flush AS before disabling
         self.as_send_cmd_and_wait(as_nr, MmuCommand::FlushMem)?;
@@ -394,6 +425,8 @@ fn as_start_update(&mut self, as_nr: usize, region: &Range<u64>) -> Result {
         // because log2(32 KiB) = 15.
         let lockaddr_size = lock_region_log2 - 1;
 
+        self.as_wait_ready(as_nr)?;
+
         let io = &*self.iomem;
 
         // The LOCKADDR base field stores address bits 63:12, so remove the low 12 bits

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0008-8a3b667d648b

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

