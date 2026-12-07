Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651276;
	b=f++naTjMv8VQp5B9itsUZwpQeyKcrpLl2iNz8jme+RbI7LvhhrRnalM2wylBpvQ8vEwt
	 z+pBw5Ob9aDddvyzY39nl90I7hH9j5Oo31LW2KYv7K5mEH3KcANms4cpXlfEicpQ/cnjd
	 xG5VSCgQcch/dfd5PJUUrZEnJRXXeHOabhBPDhNUayYTt+0f2oYRPSobZV2Idy0FWI8xq
	 BNxfYTLjl8ghfU0e+vxTbbAw2PuEFinZUn2HNYliWfiZQu/IjJmqvSadPuAVa3V5VSOxY
	 4V5wRXWGcX/dqXxra35WdyeLMndgZhwdqCO0Ds+5tJ6cE6IV5k4/OpOtcm21Jhyet5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=GCmglwDwL4F0mA42adb1Le+RQElN3Va8SUau71oShmU=;
	b=p+ee7+RtuMAPVWy3fl4uWzI+UR0x0E/uessKqCO4uHxyrFnCd06yX+3KpAtrduvxy31S
	 B3Vk5D+zWrYKx2oJR5B+NUF+8ePmbIDYRkkJ2SZ6ZGY2yOnRnfHLHAqr4Doar0wgpQ+rB
	 Bh7Olt2oKG6hCv9Rxf/u8k50DABtYDJBa9nmYWMvKq4RRpfEXhsJDQxMpLPrkhm6MFnOL
	 OdcolYXLlyzoZW/FnFb7WwAbOwDQinPJwcUE+cEt7vwbHTqyqKsJC+CbjYY5jrcC4FVdK
	 W8RGycNfNhB9oxvfcYZBIESj2whcs9bKx2obz9OOMVFLGpqrQ4McuZO6NZ/lcDKHfew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS3dHIp0;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F20A606A31F
	for <llvm@lists.linux.dev>; Mon,  7 Dec 2026 13:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F20A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS3dHIp0
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ccca948203aso1623479a12.3
        for <llvm@lists.linux.dev>; Mon, 07 Dec 2026 05:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796651275; x=1797256075; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCmglwDwL4F0mA42adb1Le+RQElN3Va8SUau71oShmU=;
        b=jS3dHIp0iI6oEEHSvz/yNv+NKe2YPUd4+ffN0y4aqTokylSEbZd6tFuBHrgoXe9/op
         MlD+7oU3GvvHRGN2qg0UMnwRBEF40rZzsb+NALLVu0poSiBW/Hqs0xK39EJ0Wr6saZm+
         5f2CA7QZwsqyfwk1o+tAIe8eMTncdPY3UNxvva38/3+HF1aBOFgR4SJTG+eRn2S07BwG
         yIZabyM8UzQ5ajfsQbKHCrks8bZrIu00P7sy2F3iKlSwISUJRGnRbcinyLc96VI5/kLf
         4/8WsqQ4nf07cInSNXwRW/rLuIKCuDvVZ/otl1Uu0CgnIf0D40brTFKJy/wNTqZ2ZJDM
         F0CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651275; x=1797256075;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCmglwDwL4F0mA42adb1Le+RQElN3Va8SUau71oShmU=;
        b=qs2Rt199SujWb0zpqdACuz8Qb+Cx5B2PmK+6Zq7fpTFJ4OIeT7bfqyK5G4ghOpFGfd
         b8TAQwiBNrvhs4jgOJXisYk/FPmlzI2CVMPgx/aGwFrxKXvMiDKcDuIM/27nymJipt63
         RlOzyNuxyodTdpccEC1mPBCPS7YzMGOAEOH/1uRnsVCucYmCCgglM2ykKr16GXp+yia1
         8E2jeqNKXAMeAQgdjaYqo66q/HBBAT/3FP23xDuKjagHewSlirJ8Hk7wMxHBw8rIhc2h
         rzOTg29ZxiVHJYA+u/6fxny9KCAdVTX1GeXvVSIFelT4FBTW2LKtVT72fvyBOettSnp3
         oxWA==
X-Forwarded-Encrypted: i=1; AL+hErE9LfGW3z0MqZfbuj8wIwO31Y3nsweqCTEUv4j8nLy0FYMSi4lMSw8E4p7FfMA1UOO/ijyy@lists.linux.dev
X-Gm-Message-State: APuU4Z9OndeEBCLJ0yU1XP7RyPUwCVpiUVut6cy6ERBV5NWc1QRWmop1
	mACu/2e2D2Bh9ZAi3v4+a6zyAhPeF2uwLnS85DnlAJBR/vCrhdZNcM/9MHw+37CBySBOFA==
X-Gm-Gg: AZFdTZde7QyzMaqx4wy6+Ofx/uB7jZuygKi9fxCV+AUc5LC3ocnTzjW4pKIbSE3orfF
	GFDrbT8VgS1C28IR7H8xGuOhxTpJrFljQ/PudpU1s7ja8/ssbzCcYPwflW+f0+P3ngj02VXVwUK
	rvi6s27KmaV5hzn2tLlVxuXch2Qu6JWztSH7yKjNoZRFP5WbF8i7kBuEad2lr0chcXFBfTc+XtM
	gVZqXu+KfaDuGvrvbqJV/Gy121lhS7kXwl++59ZXAZO48cQhzoxo53iYlPDTM/rddvfWDLkyH8T
	B13qPoh1yXjzjwTdyaN4d0hypMzVh8tZ8/tHuFAdyrm8KaYv4qs8IpYkdMHe6QRsg967VVeOP2p
	oefGx3A6Myw+Xanmw33/jGwgjYwyI2HvwtgyBRCkJSy1X52p8d7p7Ebg8jqybXkvFToOpYBOHug
	ZdkuiGhoZq06UKsYeOhiI/bV+HJxCbHPcU1IjHvzF9dkjKQEPVp5eDwCgCJ2bohdbtp3IImbfu7
	ozpXBJ5N7p2mEwrGEP0buGfKxQf/dumhsAhHRxdz88eaFBH0BXqTauQS9I4ozd5rPXi2ZvcLMkB
	Veh8Qf5mWRsoeVHgbSPIE5ewX//m1andQ8sYlmZKM9He5rm+oSuTvlluNrAXWLbxFeCxrMcfdgu
	SsxiUwV44jIZtnW+UVGvgDSh4
X-Received: by 2002:a05:6300:67c1:b0:3e1:a4ac:2d5b with SMTP id adf61e73a8af0-41561f2cd53mr11454238637.41.1796651274745;
        Mon, 07 Dec 2026 05:47:54 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm5023626a12.26.2026.12.07.05.47.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:47:54 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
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
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH] rust: configfs: set the module owner of attributes
Date: Mon,  7 Dec 2026 21:47:38 +0800
Message-ID: <20261207-emailbox-review-0007-v1-1-c2c2e1ee8118@gmail.com>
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
X-Change-ID: 20261207-emailbox-review-0007-c2a7695799d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Attribute::new() initializes ca_owner to NULL. configfs_open_file() uses
this field to take a reference to the module supplying the show and
store callbacks. Without an owner, an open attribute file does not hold
that reference and its callbacks can outlive the module.

Pass the module owner from configfs_attrs! to Attribute::new(), matching
CONFIGFS_ATTR(). Update the expanded macro example for the new argument.

Fixes: 446cafc295bf ("rust: configfs: introduce rust support for configfs")
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0007

Reviewed the error paths, revised the code and commit messages, and
ran local validation.

Validation used Linux 7.4-rc5, rustfmt, checkpatch and LLVM kbuild with
CLIPPY=1 for rust/kernel.o, tyr.o and rnull.o. Hardware timeout and
module-unload behaviour have not been tested on a running kernel.

---
 rust/kernel/configfs.rs | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/rust/kernel/configfs.rs b/rust/kernel/configfs.rs
index dbed72844b31..0c9d61c7a159 100644
--- a/rust/kernel/configfs.rs
+++ b/rust/kernel/configfs.rs
@@ -643,11 +643,13 @@ impl<const ID: u64, O, Data> Attribute<ID, O, Data>
     /// Create a new attribute.
     ///
     /// The attribute will appear as a file with name given by `name`.
-    pub const fn new(name: &'static CStr) -> Self {
+    /// `owner` identifies the module implementing the attribute operations.
+    /// Opening the attribute takes a reference to this module.
+    pub const fn new(name: &'static CStr, owner: &'static ThisModule) -> Self {
         Self {
             attribute: Opaque::new(bindings::configfs_attribute {
                 ca_name: crate::str::as_char_ptr_in_const_context(name),
-                ca_owner: core::ptr::null_mut(),
+                ca_owner: owner.as_ptr(),
                 ca_mode: 0o660,
                 show: Some(Self::show),
                 store: if O::HAS_STORE {
@@ -872,7 +874,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     static CONFIGURATION_BAR_ATTR: kernel::configfs::Attribute<
@@ -893,7 +895,7 @@ fn as_ptr(&self) -> *const bindings::config_item_type {
 ///                 }
 ///             };
 ///             C
-///         })
+///         }, kernel::module::this_module::<crate::LocalModule>())
 ///     };
 ///
 ///     const N: usize = (1usize + (1usize + 0usize)) + 1usize;
@@ -1044,6 +1046,7 @@ macro_rules! configfs_attrs {
                             unsafe {
                                 $crate::configfs::Attribute::new(
                                     $crate::c_str!(::core::stringify!($name)),
+                                    $crate::module::this_module::<crate::LocalModule>(),
                                 )
                             };
                 )*

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-emailbox-review-0007-c2a7695799d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

