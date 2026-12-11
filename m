Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994376;
	b=Z0srovtg/LkZsBbSbjft6QoIQ+ht5QA+QndbiouAau23uy7R2m80s/KOQs+D9fz1XmYD
	 6QEz4MyoPCV9N4x3bGmUGEoNoQxgJ0mGXu5cWzqV2XvyXhim6sDJbq91GGC8keoAyK7i8
	 k1ZUV+li2SCXfdrSF08wFFF2B7yGeARDu3XxQkgfEhQEL3XMhXLQc/BdVfh5e0nvnNCt3
	 K7iFDlVRdq52AraKSXrQNncoYIrQV2aW2f2lW9J+x3GZ/TjeCJ40xp/lNBlBYXMKM46Qi
	 FC7CIqUPUIPE3C6Sycdz3O1SQsCTWlyUJfbjWvTnb52GM6DSp91HPnc7mfjgP5Zpdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
	b=GF+0RKBwTvT0CiZHm+W0EwSHPy8Je517ob2OtfxxjcPhvZZqKdCMZYM+LB25ygkYvHQJ
	 9Cx0mpELOosVfCoYRL7RkUHQ6kHwbgAbH4JAdHeuCt9sjQWllhq5+tTbKfSlFaXlmkGVN
	 grcmj9uUjLk4vtkgzCQa3ndH2m5ED+8AcytIQOpoqFigcFTI4AA904UBGK9soW0N5lDoM
	 MPBTWcW9rphA5v90cmH/Lcn36BcNluwEHW7eD7eIk0HilNOEvgH+9yC1mhAv3PZlmzcKI
	 hR1Up7h2nXwhVNa22dJ+6TrP5FBmHE3bQb/sNYz0wwzQJiXJSKeyB+WITOUgKwkkZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFA6R7fC;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDEF606A329
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDEF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFA6R7fC
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so446167b3a.1
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994375; x=1797599175; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=PFA6R7fCoXzhjNm+O1t1extJ377SwSLeRAYnzfrWLxvc+ut4TCb+r/5Ogym9QZsKCA
         eiCDEFXdO5CfofxFqxa+PAKJQFVzA0lngJRaspTpWMC+SshNEJVu+y6tm1JanJ2aQUJ2
         rM+LOMZ5CyHN+LBKmAz+VujWvOPIBzsznbmEdwmWkQDgHoW+KgtRKvakK8o86RXqTOcY
         iqVDZ7rRi4+eDUxZtkuDC9r+Forscic3OAjK8f5X+ZC1TcOS3m3PfaX2a8AMRV1AlwYz
         YbmLVIiMMsj7kqhK5o78JBdUUAttShrpnFN/aWHD0rX1xc12LZBbv1hyhebaHbkkhsmF
         gwMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994375; x=1797599175;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h9FDNrT6U9n/xX8eohIgB7XbAweDX/GD538qV5Azc6g=;
        b=XCw1e8r/usjlPZrHJHeHz4Vb4Pqq2/rJVE4wEiS8wIRMPhuMVrixdQX0TCn2LkWh1w
         5FsXvXZPLmvTpJmsewzfOIMboFea7onxEbncAMmQVRLExmWy84D7Pr4hxZJ0wi8uPZZJ
         8pylXIgFfL4VGxxxIlrDxA3mVe64cs+Xt/UQpn+wwUZjQEHmI4gjPrRRR9X2GHeAEwui
         uKYE0D8iPYOsBFBhRuZC82R0naGOGPFzdFZIfapLoNd51/ZA9wTs9eBc5riNR0sxOm2b
         eMquM9uNO2YsaTe4tkf+QsS6gtWQ4QG/80PrEKP1/XoP1sRl90B5xXyZSn9BtygUsA4H
         AdFw==
X-Forwarded-Encrypted: i=1; AL+hErEJUC96wJmcUFV+pDwPcV+62lRxBi8TZIZmUpcvCMw7+HTFYL945HrmqmFCiQEGC8Qx6J2z@lists.linux.dev
X-Gm-Message-State: AB4q+uF3wH4CTzh57RMxA3lh9S9AvZ5JasQhOlJuiLcyAOTbjeGwbs7+
	u4qfJLlFrQqVbpObOPpK41qDRDJ/fvi+1NK2S/jKuqmcnnc2Arh0WDxt
X-Gm-Gg: AZFdTZeUxmtjGYwVNoy2ZlWPQGeCzZigN5JYdK89yxbwIIfpsA+e2EbyAMQRHsXKJp2
	E+A3uKHVE/h48OPT1zDLqQxGtMt+pt0NKs9nBTgFZiiMhxk5d1k7eJkAfQuLTSEF9dUyDjVWAdw
	o8dX/j9QdjO/fq/GGz8Jzlf4yNop7gxCloJAoPxxUCn1Xed2G1GwLWPbQxgNwgBIopLkCPCMJFz
	dgfcHRe05xlAEbXPU3aS4VzvXgzCjwYfG9vlyYcngmZStYl0/RJTvpWy68SUo+T8mSyVtb9nRsU
	frFcX7tRRIg/ouucXxt3lFTQAUx3z1ldyHt1sPRNnC/MmUfIWMR7Ywn8B593DzgGTrfpvDrddm7
	yNRHUSnwMu14bF5rQPhA+ImCdsf7+nlTk6TCtII5ol5q0XMBpebcq42+e024JZROTK6XihyBc4E
	HrwnVezz7f6J8pvQUtf8K0o3iWGyb5OyYv3T8u2zdbkciL946G8Jvr3olw98SUfrOC5NbdEMwLq
	ip0mKBb3u/DwoP8XripqryP+lggJJGwRVFRuWHx94Gaq6ap21GsRs/AlOoZmc+aJN0iEyS73M/f
	sFGjzEOWz7uS/J1tSdEi/e8YpdS4BA3W79yUBxG4lC2PP4to0io3wfiGwatYR5pkd/bMER1feux
	iACLyiQI9HlWj3vLbLYO7/FsotQ==
X-Received: by 2002:a17:90b:5628:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3b8ba6e272dmr2376988a91.41.1796994375411;
        Fri, 11 Dec 2026 05:06:15 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm3712074a91.17.2026.12.11.05.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:06:14 -0800 (PST)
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
Subject: [PATCH] rust_binder: return EINVAL for failed ioctl argument copies
Date: Fri, 11 Dec 2026 21:06:03 +0800
Message-ID: <20261211-binder-review-16-v1-1-109e10664c99@gmail.com>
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
X-Change-ID: 20261211-binder-review-16-9eb67bc915d6
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
to userspace fails, or when the BINDER_SET_MAX_THREADS and
BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
EFAULT from the user access helpers for these cases.

Map copy errors to EINVAL at those three call sites to preserve the
existing ioctl behaviour. Validation errors from set_max_threads() and
set_as_manager() continue to propagate directly.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0016
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/process.rs | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 1f4cb43f1de6..13bf93c8da57 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -1185,7 +1185,9 @@ fn create_mapping(&self, vma: &mm::virt::VmaNew) -> Result {
     }
 
     fn version(&self, data: UserSlice) -> Result {
-        data.writer().write(&BinderVersion::current())
+        data.writer()
+            .write(&BinderVersion::current())
+            .map_err(|_| EINVAL)
     }
 
     pub(crate) fn register_thread(&self) -> bool {
@@ -1671,11 +1673,13 @@ fn ioctl_write_only(
 
         let thread = this.get_current_thread()?;
         match cmd {
-            uapi::BINDER_SET_MAX_THREADS => this.set_max_threads(reader.read()?),
+            uapi::BINDER_SET_MAX_THREADS => {
+                this.set_max_threads(reader.read().map_err(|_| EINVAL)?)
+            }
             uapi::BINDER_THREAD_EXIT => this.remove_thread(thread),
             uapi::BINDER_SET_CONTEXT_MGR => this.set_as_manager(None, &thread)?,
             uapi::BINDER_SET_CONTEXT_MGR_EXT => {
-                this.set_as_manager(Some(reader.read()?), &thread)?
+                this.set_as_manager(Some(reader.read().map_err(|_| EINVAL)?), &thread)?
             }
             uapi::BINDER_ENABLE_ONEWAY_SPAM_DETECTION => {
                 this.set_oneway_spam_detection_enabled(reader.read()?)

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-16-9eb67bc915d6

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

