Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994474;
	b=Z+6bDAbu8ZU+mcrCayoVT8kRujym5v25m01/FOKY8JslOeg327HL3tea/GqI5QydhCAj
	 Z0amdqe98deHAMwuCsKzIn4epabsK8tjNYmdAnExqLv30wuHlwj6o4s+CF21Xhfe9cmW3
	 lSNDwAtEsWdIgUqY5NWzgFpsPF8L0IVfz4DMLv8lUQSS0iiaB3IgWdAnkPKzihc4LqiT0
	 Of3qJCC0bmopHK/W/JuJg3rXYLBN2DX91u9iLSsGgNyBixITK0IbFl8senVVgOMR3a1t2
	 DfZs/DxGqd94gIRJaaahxYSUs9sAZ9hPZBRmEfK40rpO6UT7HtJCzuIOM1OD7h21ezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
	b=vATwU0rsbjUGc4SjJpBQpolMC3ZlYkjGeSeaxrgE1lDPCrr2TPlQLK7PVDRyvO5ff+Bx
	 JUvDXyupI46JJnhlYv8YAwMt/RcyxmZcH+IBu4cMN15z8+jlbteE0IueZcY038cLGIQ+p
	 ggyog5H66cKuRuYBM9LRhqDzy73OT5+PMFkeu2kPFrf6dyTZTh11dl6HtYJVKfjwmOwHb
	 nbeRfMGREXObFIYvaNXHR/3XYnxO37f/b8SivhkVGc5vgZdR6c206+lOQoA69j+adscdP
	 lX8DYKHZGUYnpcHuc/x1gsyLndf3ukeJv4hTfJcB4fCpFhbL7R7/QAZDha09CT6d5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0I+7N7v;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614FD606A31A
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0I+7N7v
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e07f81c279so467907b3a.1
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994474; x=1797599274; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=H0I+7N7vx8O6F5UiO+Z9W8E22/WBohjSu1pVvyRdvBZJpb7adAY2jvefxhRYDMneLB
         EerhFXeT9LqUrRSRXRmzURXOSqcUH+6pIHTErhoGoohtqcLhF2rXonaQ05kXJJfOAnWE
         EosvU/Vk7mYtrRTPAYbKAdSf41wOZG5pkGaB6LFxf4k43980KwezE8nHm3ugg93Zx1h2
         Cnu+jrihPWGy4bupejLbRTAShcFC/LGAzLoTkRFaZemjlGUCabORjDqTkZTO6iegU5FP
         hOtBOmF6SqIpQvPwNgJx70Xy1VjtCDWyifC+sJKrA6Mf+9pZs3YLr6ZeBbcSX55InGkH
         3DfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994474; x=1797599274;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QGCjQT4dYj+YfIVh8wEvGRaaVRlhFxDaltHYFO0ps7w=;
        b=jNgD0lYLQ6GGu9SXU6Vz5qGf5HhBIRpNjZTQQ14iK89yvJ/zZUQtnKScniDoJYc8hG
         sRWqaajtcMrT9HqFU4Bzc+fa+VcunAjIpfoKw/uCNQFcT07BXRK9kNKIxqhLVlP1qsBr
         UJudtAPOOuELBxGiNOrX3ag4oGgMWVISIowqV22RETX17BHEbzEiUWxDM1Mfg8bGeR8X
         N5bCdNvlddFZVsCdhANzqlzXf1ThI2UCRjLUv+FeJbV+zaNyPhSBnesZj2jnXqRGxTJu
         BB7xp91bpnYCzAiz91Pkuvlzty/NvgO0VlEL+mzGldvIGvp/GswhHIVd7wy0GdBCLHYC
         MLtA==
X-Forwarded-Encrypted: i=1; AL+hErFc9SbWlEHppd/R2/5LBUbt716ucILfRt5/O5pcGg1fah6G0/20vU4e4l5ccFnrWPmZgTsk@lists.linux.dev
X-Gm-Message-State: AB4q+uEgBLxMuUSnzDyky1hHr4QS4EWWiajAU4qAHxANsyOL47tR3bDk
	9nQAA8AB3uovR7JCIepS2SyexiKblKQvKKHZbVp0TTyiRg3bDmbcAUmv
X-Gm-Gg: AZFdTZdeUI8MQwWFVJU0ea8ozTkeyWQ6sH6aKVGLjIw54n9YqOp75KQLxU718tRc9Dc
	yF7GnbxS0xlAjSKG8XXm7mZhzPOOuhFZgAA4VC0wK1S8V00TowBWLoPpsNPLzCMcnkTRlg5i4mE
	vcE5pI9AQf3LQyKBb5Vw9WTHRjdPzHeOcNK1dx+TsT25zLnGnUIwPHR+VHIjZy2T9Dzer4kCFNh
	MFgbfdkVYzQM8tXftc7zu0fMh6+CAAJ37D3+3FL+gc3mV6ninE1CeJb4qlbAwnYe8/S1XN/jS56
	GyZMSf0XNv2kuU4lYLsKYCDeo3b7z2Tc9dbVZzmG3RBFrlPc2VXGxne3meILHGssHN//Nb0uUq9
	UcH3Mv97m04jy5uaVjAMnQfvuxpnNUWMkew7cKl5kDyYkSlVbvlanDEwexJkDQRMZWq3hf1UW9F
	smPxHgMcSEaJSV8Inxk7zF+YdRNV4YJz1NCH4XCZ0CKXyjHCXR4GyPhejc5O4T+cDWAZpqKvjKk
	0FoToYEdvgr01GhP5lKnMKFtja5Wc2pJ2G3P3Mc5PFKcWLSHo9uwnJtz6u8HqAoNTFF27oIWmgh
	L+9EUKiJtu7hK+LFcvynlmzsQUew5u/76kZyV1BXw1Kawx4EpeL9bfZQ63BxCezlM8lg356I+KR
	/R7efyrT/oS6m/+oN+kLluhnPdA==
X-Received: by 2002:a05:6a00:10d2:b0:8e1:1016:4835 with SMTP id d2e1a72fcca58-8e7c8c4c363mr2968600b3a.37.1796994473660;
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2550957sm1767001b3a.43.2026.12.11.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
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
	Matt Gilbride <mattgilbride@google.com>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
Date: Fri, 11 Dec 2026 21:07:42 +0800
Message-ID: <20261211-binder-review-24-v1-1-e6503ff49167@gmail.com>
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
X-Change-ID: 20261211-binder-review-24-80f854d97bc7
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

If prepare_file_list() fails while delivering a reply, Transaction's
scope guard cannot notify the waiting thread because reply transactions
have no target node. The reply is discarded and the thread can remain
blocked waiting for a response that will never arrive.

Write BR_FAILED_REPLY to the recipient's read buffer and end the read
when the failed transaction is a reply, matching C Binder. Retain the
existing scope guard handling for incoming synchronous transactions
and the existing cleanup for oneway transactions.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0024
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/transaction.rs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/android/binder/transaction.rs b/drivers/android/binder/transaction.rs
index 48ac942bb75a..bd93a1393c60 100644
--- a/drivers/android/binder/transaction.rs
+++ b/drivers/android/binder/transaction.rs
@@ -670,6 +670,12 @@ fn do_work(
                 self.data_size,
                 self.offsets_size
             );
+            // Reply transactions have no target node, so the scope guard cannot report
+            // this failure to the waiting thread.
+            if self.target_node.is_none() {
+                writer.write_code(BR_FAILED_REPLY)?;
+                return Ok(false);
+            }
             return Ok(true);
         };
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-24-80f854d97bc7

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

