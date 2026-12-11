Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994438;
	b=s9NZKaNcn8pUsBranjzT5wXYHbYPOjBC8q+sIAo7Wn6e1djQil75rgHR2shTFWh0Frlq
	 52qwJW+4C0jf7Lg37/d6c/oGulc3NdI1c+jRZltSbq1rio7ybDVU+eKFLn8SBvzF+1HPz
	 H29W0M1VETU+o2bTUTyl7xSVHCIr3p01gI0neaXQUGOto1RZUc3amgimkU4+IgX8jy6ei
	 kFT4NwNW95+H2O/2yBDOsknQDCEyPRNwqS+YZmnd+IeohWwPu2tT2jEBq5ZmM9ptBtmvG
	 78sYqKHdCWNddKW8UB1EFdO1+y4SGPcLxNwghwUhj4kUTIGmWXQyLqswrg0gHo7Qthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
	b=nmfxkMqB2J8xT/GbJcgG7coxfQLsMyvEwK5sDQRZgLvAwYCogvyGDZBj/0jSce3bfxsA
	 RV03G0ME+7pv6WLTp+Xbj5smJKTVlG4x63909AnCyhujySvdxwQxHix8kb+OrBVtBOsqu
	 elHg1dlXxLgy6QX+fE7jlICO4j9ZtE9OYfVabSzjBchQpExxyVPGoqE5zO9z+BSJXrpWQ
	 QC3S+so8WnmPZnVMQVMSEOLZ0wJlvh7rjdeLalGbp16MVL/NStYP2WbLCSuOyvVKqywDu
	 nD6zeBXqa7fKiLi8o4h7gKmZIFZvn0heuZJCX6y1eJ8mmYFtelpHJT0yWo71nBPla9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lGJLp7k/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B07606A329
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B07606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGJLp7k/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b877050391so418099a91.0
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994437; x=1797599237; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
        b=lGJLp7k/m620tXy2lhvgmmhYKh46tioDdQ0C70OXqta2lTCiUNoKKhdlS72RNPe6Ae
         zqGuMVIlW6Jx5uL5kaQnnkdG6O+wbTiGjuGFZjQ7OTvmpWXa9kFNjwzsgAI7/LPmOvWe
         R3JcanPda0EPbEaa4n/GsskvkkZoO+Fh/2DVJJacO7wsADwddL/n9MYP+cemm4+PKlgI
         y13bAfN3q8SvYp7X2kIi75ZE0yJUkgEwMJAgXl91sXELTdcLulHsgbV1UqCL2HaRkw4E
         VF7vi41BVUQKE2tD/x/XS4q1NZa/rPqJbwqsnqXz8K+UZjVZSK0EfVd7DOTJAafQfsAR
         04AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994437; x=1797599237;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iuxfr/ABan/r9bst3YPbZlq1ZOQGuMxfAioHzejxSVc=;
        b=xtiBoh3RYO1EShwwVCA4KmB2wYR79A+/iXCOVkxrpZQ7GJc5YD9fmRh2doH77pX23B
         uqsJgWm6jf1Mk3ZWGSw2yzpyWVZjDt1MYVsWymbnTSmVhw37iHWH9wC+3al0LRWKXV9i
         5vchJeaThlPmSMPsTlp139ujobpDHfAWx1fdQAO4H7vMqCvxnd3WB/V/gUYuk9Z/hLxo
         eJfL7LjsB01A9EoP2a8bU1sDvO87+yA0Hly/hrnYVhbglnpj9HxQAFk2/07q6D1MeUh6
         Okgb96szfR8GeWWaidTVvUIV2U4A5Ge6wo8GBhFXBBqT7Pgr5QsAKM06gOsGVe5+nCnz
         K85w==
X-Forwarded-Encrypted: i=1; AL+hErGnKBTM8sJiWLYZX75YPi8CuYWXgMUDHii+RDgWvh2BcmlaVitZgddfnJGyi22TozfPqhQm@lists.linux.dev
X-Gm-Message-State: AB4q+uFMQmH4JdCzhcKAzZqk/9UG7QFYMLw/WctxU+aJ33O3Ms2C1CEo
	pIqmlCizHEOjuKSwTc9ETtA4b+vfrIpAnnWvaaGvwAUttK6KJEuhIQvR
X-Gm-Gg: AZFdTZcVUDk/8rjmrP/7OOh974GsNZd8zw8W6+vGwN2rnvQpGrvOX1kyVHZTJqL1Gmv
	6rSQxBFiPaGandk6kksXKVZSqJhvnU6dohcKx5DhIltldsImYGKtqboNjfxhs667LrkL9gaaWqs
	vdP7tzLSGSk4lw/3f3KTwP85DmkK+n+MGl0kaFvRwQwSKoz4OZhZfxztoQZvXSIl1wfRLerLcOv
	WUyPvYw4kJ/RsvJcuq3OpZwO8LI2WOwJaknAiRrVThBhHGCsU0LG69e6nHZSIDJOlWVzzivGy/X
	u8DRVs8VTR4SfPmgHUImQpaz0wJQQhYPXb0j45BKb+86Jg522yQeIIHlZycxmSSEJRXW4b4072P
	V30je/bc15pSF6+PtPAQTqak0y7dLF6+qNY5b7rvWDP51d1Z0IMqn7OzmJtcCO/oTyxaFwPBYWs
	yHTX6GxOBPILwEQl6DY17oO1Bdgmk9TZ/VUhAH9le/lEFHeZ2Yrm5ogFBAvrYKPc0KKO6Vb2CwR
	9Tdv/kFiTf1OneXBrR2fxTIhBPBJLE2J0Dt6nPrEUMIugYgcluQnYRWhVkcZN7Bcr4EhFf4EQuy
	dh2dCV7GGRjc1NnyZ3hz+T2MhxX8JQFYS8yf3O7+5ClgIKRop5RhjDh4TaxuF/e/QUxYEbpespn
	00+e0BXwAmACN5Zr8UUuDomt+rA==
X-Received: by 2002:a17:90b:1c83:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b8c3008323mr989019a91.35.1796994437090;
        Fri, 11 Dec 2026 05:07:17 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm3673020a91.13.2026.12.11.05.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:16 -0800 (PST)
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
Subject: [PATCH] rust_binder: record extended error for failures without errno
Date: Fri, 11 Dec 2026 21:07:06 +0800
Message-ID: <20261211-binder-review-21-v1-1-5249b6dc8b4a@gmail.com>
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
X-Change-ID: 20261211-binder-review-21-c300045993e5
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Thread::transaction() updates extended_error only when BinderError has
an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
transaction despite returning a failure to the caller.

Record these failures with param set to zero, matching C Binder and
the existing reply error handling. Leave the extended error at BR_OK
for BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0021
Reviewed the affected error paths and the corresponding C Binder behaviour.
Build-tested on Linux 7.4-rc5, x86_64, with LLVM and CLIPPY=1, including
rust/kernel.o and drivers/android/binder/. Runtime Binder IPC and fault
injection on a running kernel have not been tested.
---
 drivers/android/binder/thread.rs | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
index 4ce6fc533203..5f60bbaff681 100644
--- a/drivers/android/binder/thread.rs
+++ b/drivers/android/binder/thread.rs
@@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
             self.push_return_work(err.reply);
             info.reply = err.reply;
             info.error_line = Some(err.line);
+            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
             if let Some(source) = err.source {
                 info.errno = Some(source);
+            }
 
+            // A queued frozen oneway transaction leaves the extended error at BR_OK.
+            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
                 self.inner.lock().extended_error =
-                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
+                    ExtendedError::new(info.debug_id as u32, err.reply, param);
             }
         }
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-21-c300045993e5

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

