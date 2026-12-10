Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913051;
	b=CU/YfxjMIX1iOBUKUoFPZl7nU6iCb5V7mZqTl1/UhzMX1IN3Rwgf912vAEnXTiauKxie
	 Hl0DJphEazsdkFV6z25lPVU/WlLyi6auTLfRft0B3H1GqBDLdRlr+anqtOXfOo4OBKMA+
	 gOrRfOyIdK20uKHUBuauzZDbVP228SA1DewiEQE7JmbnO9p2oI9wx5RQQvGZDfEJH5bcH
	 Plq0jlUuzjln+FsPQnCFg/NXUvRUAcIC9KYDlhlk7j+yu5i1q61OKB//XgzHDigTtYu2+
	 1S4gO70+RkDsYG/Ye7g6HbNWlQ4Qvp0Bj8Utpb9st+Klso1DNWuthYI3UYsk/usPeyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
	b=flI22VYYSkjZmwP6w3zKhFc4Ds1HL2kjGz2KWkKmmfhWA17OiAXfN3BiuLTmYoY/tyGo
	 ujSmjB8JxhLtBPf71zNDNKCFj9yfG1PDV9sz02hIvAezbQ5y6FmkxmWAKUWgNkF5fazUj
	 S+q+P2ghoipMPBLscDr33Z9mtbIk+YojVk6xt7ho0EhBAkceXWvcX50/jdL1qXP4jtc5W
	 sL6pscd+1s3zjOgzDZXQ29j8Bn1BuEFKUsOaHbWeY8Sd28ldH/jwrmj7WRIPH/UPn7ah0
	 +mzABZcONNwUWZV+UlSomw2DoxWElMCKtJtvgxgucZWAPV+3y18Tu3/uvlKAH6qmIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mALX1XXi;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4027606A31A
	for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 14:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4027606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mALX1XXi
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c557d82fab2so89051866b.1
        for <llvm@lists.linux.dev>; Thu, 10 Dec 2026 06:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796913047; x=1797517847; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
        b=mALX1XXiprOWLDsUjHgtG/iwGkm6+kEnl0382cw4ARdUuyJE8QZzcViaK/+3VYuYsz
         8vemKyZeCbXS3Lx9eUCyggEeHKcYTGRVCEy+z1A9eWUJLKsWW0un0cRG5k4J6TUm3mRF
         W/akUlYu/7OXhwsgwYk/egM2AHpsbSZFr6lkHyl2+Q3mWXUm/WjiChzXioK93PKquxi9
         PRamfJ8UlQra1JblSJYvdgL02IqSmtn3MOkmXoPRtbneeLFXR/M88Y77ko/1Q5VXZoxn
         AKwKt8r+1/pC40BDmm+mTXgeM1c+WKUZDTATW19w4YRcDSmcZZxeglh9Vp+rLyLvjZTm
         8svw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913047; x=1797517847;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viQaEtdH117iNxB21PE4ztADohkkaUqrwEV7OSHFDcA=;
        b=wSR0Ej/FS8SHMp5098Vl5heKD9A28iE+qlq+lBvReYsetSp9SSq9MiLs5eiizd39rx
         4u9Zh40e15xWHrg2a+grEXxQZuA2imuc+AYjWIFr437Db8A+PtqmzQzsrUGehv3cqOub
         /pn5vfLTzpZ0WHqFceQANbhiKWvU35GHGYpvzzyHVFHPdCcvrs4Qzrn6SXnqIbFZUaCx
         HpNO3zN1J/E5kPcCYXr14Fm//QYJL208YXDbl/7PCHWSbCN1ALBDK9KxNFhaXUP/p1DD
         iwaOZPhGWzgaOPlcyf7PCKZ5Dz+r6MMCmZXxX6vvxHHUyyIBln6ZSIsKI2co8HkOfA9c
         TrnQ==
X-Forwarded-Encrypted: i=1; AL+hErHELB6g3o4QFs9frO8Fe55r2Tj4NUCOE1jrZEXAESJejRLWUxXYOB/XtOnzhgHfYueQtnFp@lists.linux.dev
X-Gm-Message-State: AB4q+uHWwJINzBhuwevUrK8tQUoepC/ko3uBQ2CgxMrt2oIDRjO1M69M
	1ZyTJRdNWBNjSNLXZj4aUVFGuNV2nQpcSW0alhATOFMbdaSzfzjwwn9pnW3ll+ts2OldVbgOsKY
	z7RzRtzrd6P/vpi8jyw==
X-Received: from edsw14.prod.google.com ([2002:aa7:da4e:0:b0:6bb:9d61:a5c4])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:7951:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c55ac46586bmr206379266b.6.1796913046928;
 Thu, 10 Dec 2026 06:30:46 -0800 (PST)
Date: Thu, 10 Dec 2026 14:30:36 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIu3GmsC/x2MSQqEQAwAvyI5G+iFUfAr4kE7GQ24kXYGRfrvN
 h6roOqGyCocoSluUP5LlG3NYMsCwtSvI6NQZnDGVdZZg8el2OviHQ4/mQm/cuKHazKBgiHvIZe 7ctbvte1SegCIjEgdZQAAAA==
X-Change-Id: 20261210-tyr-arm32-build-fix-5e7d0cdc0d33
X-Developer-Key: i=aliceryhl@google.com; a=openpgp; fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=3100; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=SeU3lHS6Dtg5APCj//sSZBfBH+FeS1fkuEsSyI8MFIs=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrGreRCma8NmxSTkF00cLTx/h32sNausw1CvwJd
 c7O/QQfpO6JAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaxq3kQAKCRAEWL7uWMY5
 RvJrEACqo/qKXJTXQs3wz7cfOFW2tqvpdPxiJ/P8aGpnxVpO+ydVDv4vzXe4Jt8WAoEusYrmNQ3
 bpGBY/15xVXP15WqhlpQ4uhPxFSbKo2khzHfPa1QTabHZjY5LFWT+fX/khm1W8GzEdGHoUKsCsG
 N/Ps9QZztWiZkCG/e9RU5xZRQeSt6cq7g6azpK/ag4PdmUN4Ps9UjxBqoj136HJ6pM+q0IGCstt
 e9sFJzoBVW9yHopKMr/0a+/4hebNrLwdKZ7wmG0YN/P2I5NbUMAVpXHV4UXb+aY9lBdgut6jrmv
 Op/ohJaFu4HzwAT3+io4ptOpE50C/lY7qBjaxsWz7c7N55ZwI6NUpMOkB5NxLtVmJ9CIh96wqqb
 Ns49Pqt/lxnAP/N22oA6L/Zek+c8n4j9yAY539DMVB4oJNge7pivDDVFBrQ5QtogrR1LP0ChduZ
 FRAf6/AEl1y5sSowxWjWK6wEDuv+KUJupWY1zL+ZtIY8Y9lnv7lDKbfQB06Y7OPPds1Jjqhgtlp
 Q/LXJRlNnUVad7yhTAzUeVUOg2PZbsviC/ewLjEUJ5oQYUAna06s5Ho7mkRPc9e3wUJ5bMhtaGN
 PaVUQnbdjFdiDa+eQKzOFCq960lIpOiMojDMmbucvn1WyqbInHTe7nXrz9pWWba3KVsrEYu8jjp MFOm5mZkkQ3Yi3w==
X-Mailer: b4 0.14.3
Message-ID: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
Subject: [PATCH] rust: io: register: assert RegisterArrayLoc index bound in offset()
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"

On 32-bit ARM with Rust 1.85.0 and CLIPPY=1, building Tyr with
CONFIG_DRM_TYR=y fails to link with an undefined reference to
rust_build_error in AddressSpaceManager::as_start_update().

    ld.lld: error: undefined symbol: rust_build_error
    >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/address_space.rs:0)
    >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_space::AddressSpaceManager>::as_start_update) in archive vmlinux.a

In most other cases where bounds-checks have failed in this
manner, it was because the index came from the caller, so if the
function is not marked #[inline(always)] and doesn't get inlined, the
bounds check is not optimized out. But this isn't the case for
as_start_update(), as the relevant bounds check occurs within the
function, rather than in the caller.

For some reason, marking as_start_update() with #[inline(always)] seems
to fix it anyway, but as far as I can tell, this is a matter of ordering
of optimization passes and seems quite fragile.

However, a much more direct fix is to add the bounds information that
the compiler needs to optimize this out as an unchecked assertion. Thus,
add a call to assert_unchecked() to RegisterArrayLoc::offset().

Reported-by: Miguel Ojeda <ojeda@kernel.org>
Closes: https://lore.kernel.org/r/20261210082013.12462-1-ojeda@kernel.org
Fixes: 20ba6a1dbcb9 ("rust: io: add `register!` macro")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/io/register.rs | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/rust/kernel/io/register.rs b/rust/kernel/io/register.rs
index 08129e20698d..ec76a0fc69bf 100644
--- a/rust/kernel/io/register.rs
+++ b/rust/kernel/io/register.rs
@@ -172,6 +172,10 @@ pub trait RegisterArray: Sized {
 }
 
 /// Location of an array register.
+///
+/// # Invariants
+///
+/// `self.0 < T::SIZE`.
 pub struct RegisterArrayLoc<T: RegisterArray>(usize, PhantomData<T>);
 
 impl<T: RegisterArray> RegisterArrayLoc<T> {
@@ -180,6 +184,7 @@ impl<T: RegisterArray> RegisterArrayLoc<T> {
     pub fn new(idx: usize) -> Self {
         build_assert!(idx < T::SIZE);
 
+        // INVARIANT: `idx < T::SIZE` is checked by `build_assert!` above.
         Self(idx, PhantomData)
     }
 
@@ -187,6 +192,7 @@ pub fn new(idx: usize) -> Self {
     #[inline(always)]
     pub fn try_new(idx: usize) -> Option<Self> {
         if idx < T::SIZE {
+            // INVARIANT: `idx < T::SIZE` was just checked above.
             Some(Self(idx, PhantomData))
         } else {
             None
@@ -209,6 +215,9 @@ impl<Base: ?Sized, T> IoLoc<Base, T> for RegisterArrayLoc<T>
 {
     #[inline(always)]
     fn offset(self) -> usize {
+        // SAFETY: By the type invariants, `self.0 < T::SIZE`.
+        unsafe { core::hint::assert_unchecked(self.0 < T::SIZE) };
+
         T::OFFSET + self.0 * T::STRIDE
     }
 }

---
base-commit: 34a06dc40a08a7e85cb1a4cb4325f197a43bc035
change-id: 20261210-tyr-arm32-build-fix-5e7d0cdc0d33

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

