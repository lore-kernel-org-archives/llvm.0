Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994401;
	b=j+qnkrRHGQfo/TwEER9+qIqMTUr13KTUxxx7+0OpPC53Bo/zSbFxIMgpKtujtF/9o7hF
	 lYd7yNvMX2EL5bFb4Ttnc2Qj4uTqW+zLs2loY3Mq/1jO9kJc+Oxt3lF6A7Sx3kbz+uBPl
	 Ss1CtsvqYNSAA17ICqioeNfi6qDpTcAruGTEscg0sMFm5ame4j8hS6Rgm3KQte8I/1QPD
	 CYIA2p8IstmeHK21fMJDJpjWVjqFZ9S5pMtp0To22pTknwuH7vxe4tjBY+vdk2muDDkY8
	 dglebTY/4AHBMlb0WhmdPH0k+BMC9CR9BHWHkMYi9VNSjuqTSRyf33oYQP5TcX3mzQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
	b=WSneA2j1rY4asS9AoWhEmManqXNtFK20BoElldfAS7OhgFvS1EKNCteWLBi0c4k4/XSb
	 eY5hV+ZoSUeVxWdxgnY83GlEiSIJHLbT5Ap2VpJWZ7e2U/lyKY1/oHaF6jg4SN3D7719P
	 /tzlvVulHN5dtauT6guYBXeGKqbcDDb/hxy63Da90rKZUHW4qGRAik0jea9bBtb1u8wMX
	 b0hGaVG7lxEdqD3cOCwQbIx0D1q4I/rZ4Motw/ig+4a1jqBb8rCjcqXURwPCK1nvJtEXU
	 1yDdy7c43MoCQkNo/1uT5iBegvOwXU1JS9ijgdx4dztrSqcTzA7uB9eqEevrEshN4WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6fCZye3;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74655606A331
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74655606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6fCZye3
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f045b921caso5349405ad.3
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994401; x=1797599201; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=d6fCZye36AV9BYcJzkvsZSa2Zdcu1Rq88fcauDCE18fZ56N0J/xy6ALOXj2cVfKhoD
         Cx3n7UpT1ux1zVR12bQ3qs+hAgDDslLU6KOWHrYz1c6HZUhM8L5/78ChdoE4mdXGwHZ+
         oarrpAXQ/K9GaL0mjAzZq/Y7INGBS8m/1x1EyHhfoRZBIYLqxkrxc4VT0oX4Dq2GFxQb
         fMeLT0f6MuuzZqwUHUHJDnqyNPIOpn9vIilCiMX1QYnpJb1IBTFlcu9MRQ2IKkBggImY
         ptHl6/hysKitKvidqLRvjctEk6JDeFQb5wcY+pdCmyYw7zqjRtmZAsbmRrfZD1JjDPP5
         xCcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994401; x=1797599201;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pi1lLSnp6CRPTBweO1O8AVF5Y8Z42ILJXnye3YBn86Y=;
        b=DvvjKhumjTrLKQjxLEM63EzSLZ68RosZwwSFzOapGpbNCGnGYuhqNPX5ZMsW+fAxBS
         R0h4eoJdbvWY4fvYUz2oapf7AIDLFSjwESQkcOoJMrR8EmGAvey8nUUNB8W2WuWncrfD
         5gdinIO5EB1yYEsJjuUDjIlI3CvP8OmQYLGootYBvTSeZRTPI3znrUGWqRB2pXzmuuoy
         yuWEKLQqT3lH9CaZHkjXIU+rZNGx4NrtHa5Ee0fa5OUYtHjUvp2UsOscIw36hSIxYW35
         5imsaco4Vqnuh95wVwaZSHag3HC9brM5Qnv7CjCAFy15/lTrR/1U9Zof50Mmr0FSfCHp
         uc3g==
X-Forwarded-Encrypted: i=1; AL+hErE0oyRlmmq1dtDCyso3lZwpbKgva28fU4yMfxDCauF4rlsGAYJgdxBcdlcLd4XG4tP/YZ5s@lists.linux.dev
X-Gm-Message-State: AB4q+uEyK2ZMufDu5zp7tApohCZ3SZyUxnzHvc/tLA97eUIgUHWb24Hx
	W/+xsXUckkcoOmSubcNhCAjMxEEFzdh5Pj25X1wO01ArE4YcNHHDaMP8
X-Gm-Gg: AZFdTZdwY4dQizH+iQi2G2Zp5COHgDI7tl60GJGsuVvJ2v/LIx1OTDttKKCNupV1LBh
	RyRECEKVWx9Vg460B4mQtUHvEUpvO91OUqt/7qyyC9+gC6t8M2ZHVdOaI6J5oDM6EKfk36UlBin
	szDnGpn77z8bnF/DV9HUF0ftD/wuTiCOp02kYbDwVrHl4+j+mrq56XI8I9hNmg9hvQSHgQedfej
	Aanj7iKPY6pewzubi4GU0zBzurXA719JzYxo8KRBz9DYsltXOWeRzlauTwXeItWVnAqAf3t4UUE
	c3b64Gba6HNeiW84XzGMnEsao878/V9uQOtPzgJ4eGIpp21gElCPdDH2YRtMIvKd0YVzTW4KVJr
	fhxRUeESECelC2E4GLzFHyKrwNbgn2GwZUhwCS5QAt8iixvuKYAz0LT6s2B2N+vMpiK3wZcaq5J
	KK7ywRKNzm50CF0seOQm3rk/KAb9xs5lln6XoZA31mR88opsKIizy4uK3hxtfLuSwgby9+oJMF1
	xraRKVy9//BLQzUKVWjYYDhmHH8QJilrAOuKBwWkI1MTDtoKeRBaBion9UmEZiUjyswK0hMPmRH
	aLqPQFnykKPfbweu4OdIXF/+I8L8NyZI5hllCHveGw+Xc56Vmm2sJhHE/RQtvKrTSKSInsPZyrq
	ZUYJvymbGOt5d1lXqiHWTE60TwQ==
X-Received: by 2002:a17:902:e5c6:b0:2ef:d82e:87ba with SMTP id d9443c01a7336-2f47b58e69cmr26132775ad.3.1796994400761;
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d597csm17892535ad.4.2026.12.11.05.06.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:40 -0800 (PST)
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
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: return EINVAL for overflowing transaction sizes
Date: Fri, 11 Dec 2026 21:06:28 +0800
Message-ID: <20261211-binder-review-18-v1-1-63377603b071@gmail.com>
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
X-Change-ID: 20261211-binder-review-18-595a645ddfa3
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

copy_transaction_data() checks the sum of the aligned payload, offsets,
scatter-gather buffers and security context before allocating a target
buffer. An overflow currently produces ENOMEM, even though no
allocation was attempted.

Return EINVAL for an invalid size sum, as the C Binder allocator does.
This also matches the alignment checks in copy_transaction_data().

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0018
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..71cad241acb4 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1075,7 +1075,7 @@ pub(crate) fn copy_transaction_data(
                 .checked_add(offsets_size)
                 .and_then(|sum| sum.checked_add(buffers_size))
                 .and_then(|sum| sum.checked_add(aligned_secctx_size))
-                .ok_or(ENOMEM)?,
+                .ok_or(EINVAL)?,
             size_of::<u64>(),
         );
         let secctx_off = aligned_data_size + offsets_size + buffers_size;

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-18-595a645ddfa3

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

