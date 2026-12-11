Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994334;
	b=RopRpx4HMJcp5O/lAZ8P2qaaWWIZs0wHntq0d4PBc5Sx3kM2/NovL8qvdNUF++pUONb1
	 i7tCuAQ6nvWqn8cmTElki8MmBLw6vzomEjDf+FZyZTHV3ErrFJKZLNxrlPiYElkzjYpmg
	 cbhdO8YnQAEcb8tBcIe5GKM9KVsHMRBQKbTcMY4alFvdgVtOo3+v1RWWY4eBsaBuzl/X2
	 X42/EwfRu/AoPNGGECtWKIOeFrMZScfJ7lX//t8RvYbHlhrhrg/LY3JY+/12l5I7OQaFP
	 ndjLBjM3ws0TPGkd1Hbim7/3wCfZXFWJXZ+fXtMbULqWyFgwjbzvF+jB2UGbI5YfNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
	b=F2nMcFUtFngR/8R1yULC/9Pcnu9+FBYmY3XNw2p9zsTYlPQHNquAlN6DqPWjnJFY4nfI
	 cG2LmxUSvsJCzrTgEZM9OvxrcN+IoZW01LB0wbCxu1TFXZz4nTohDVbbTYBV7hZJVMw2v
	 p+YxhZz6GZwg8cUh58wews529L9J8Kj9QaYaCpxH/ZsUkPvOnJIZRmjC0uin7I3fFiZIV
	 hF3k/6lGObpMy4oJucLuPF1BL+QfoRqGkbIOTA5UijI5/59utADE9FAPb8Ud7ia9K+Lpt
	 cDAONCpAbz1nAhUgGqPsWnpaz7d4RPw8wUaDBF5bHMMOOvG8dCHrhUlNn8d71Alz/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0vUQ6Gz;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADA4606A327
	for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 13:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADA4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0vUQ6Gz
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so829796a91.1
        for <llvm@lists.linux.dev>; Fri, 11 Dec 2026 05:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994333; x=1797599133; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=K0vUQ6GzuuhyfYLtJQajQvpElmD7+lvqsR3bKas84o+xLywwoi+n5ew5qDUTMrmb/z
         tV7Wo+xKssDYRGfZkIi6RnrbwNRGKL2FtmYWPbkTbJOZymAHJB/YUZFMEYnE3vP9bXMu
         fbwVBNBBQyvJFo9+uVJdCexzn9AT2g+gZEdyCM6xTy/j2UxT7HM+U19smVX4ndazXeAz
         GMkWjQ90Zrjida26WsOr9/0OKM5WQZOaKu3eyAHWHUwvn7RnEajL+2utV9GctjAbiyKW
         sr2Kx/FQO2vR8PTSe47PKLwcnJkYLWUaCnFgzzFaJHAWCRlMqOs57gJcaMP10VnADrG0
         ACcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994333; x=1797599133;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5BBhgmZjcNvCCfbPWjudCYKcMK18FfmyGWxC+B+NLnk=;
        b=iL27Uxwd6jYv0ww0DTt4x0SEhOnnTeYyeYL8DT6UCi4iuwSPaMfhh/3AIYbxMzMTAE
         I+FuQAlGL4Dh16YYRVHZiiBn39ofe1hKvvkdpbqekQoeDuXS4uQINfxR1p8wpImQSQb8
         197EOuFfedWnO1kG969u5t0f/7DOsNyNSLiZ3awymkOTm0eeptKGsxFsL/0iRDAMXdKc
         yLJvwcnYeHpLbqcWg6OvOdETAzzlOPNBFzhw8z+jdM1Xk7w0+lbSrY6p/+SJOqUehPos
         FeJlkfCI99pawR5oCC6qCIeoSkEdKzUdFk1XVS7LnWPrY2KHRMU3gnV8b1LJfG/f1GJW
         2wGg==
X-Forwarded-Encrypted: i=1; AL+hErHQYSAmG9qwzYdWi3QNHj185mg+mpB7+Vb8iYJSsusFm3aYMCGWwnvKzFEsy7IZkm+VpAy2@lists.linux.dev
X-Gm-Message-State: AB4q+uFVN70ukvM4+M67SHvMISpnY4Y2Xc9BXeCnE/E+jrqIEadRGv6W
	SItIJNAGx9RqYl8GXQb45sAONEz4RMRalxsYWwe+3ghy+5E8D/FO9a3b
X-Gm-Gg: AZFdTZe9BkG2R+3UsXrtg4vxkm8OHmwuUYi4cSoTxBnKVKAhlLoSf1LU5r0+1hIEta6
	9h6mgIngrUuqR1lCquERkbNf/QKRyO7tUndSQBqsjsIAnP/Pj11kK5jh8jwnt6SidldcOFjlYfP
	A5s28EkzVaY25kTp2YBEmB0TAxbAjHRxnygZ58/lkieqnfh5VycdFkQtdChsUjk4pIhuCT1vl+S
	kwhK1Ocghu+zZgMsiM8M+0GP9g22XACqiE61xKiOZmZ7BxTdSWtMBT0lPU2KeZaI1ZzuA8Bt2uT
	95JT9pGTyxwzQhmW4bFAD5PHBx5YbD/DBx9b2ENNn1k23AL6eUUFYFLkAhESVp/u51jZhezJE4w
	dxJJ1pzLecvqf1K66Kmr72y1KrSCamjM+0al6bznPTwT1xSdfH1NoE/6vXFXM8lDKzB42EMlgJa
	bD0l+q0APq0vlO7KC+cmearqf2W1iHsbzoGFpNltJEbquQ1FNCo5/OyxqtqV6kTOmPyVWa7TDDV
	KfXhg54OrhGQL2YFNCgJBUyJZYPDl1Uz+/cpyFPoB3ouHOcrEYzcQ2lJ1IrbuBA0kLXGrAEFnB3
	kuuYJguwQEgAalMyg2iD1LdQMWnsUDfjs9EenKFxaBKxbDiVMZB03lMO1KJNcEXwI6k/SLWCRzV
	MANaymJSAwf78aAjS90ipEvKesg==
X-Received: by 2002:a17:90b:5810:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b8c300fd14mr957533a91.39.1796994333145;
        Fri, 11 Dec 2026 05:05:33 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([2409:8950:6e9:f29:6816:b067:bd45:40c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm3635980a91.16.2026.12.11.05.05.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:32 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>,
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
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Date: Fri, 11 Dec 2026 21:05:20 +0800
Message-ID: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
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
X-Change-ID: 20261211-binder-review-13-85ff6e64d293
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Rust Binder registers its filesystem as "binder", but sets s_magic to
RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
Consequently, statfs() and fstatfs() return an unexpected f_type for a
Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
recognize it.

Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
The source already includes linux/magic.h.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Local patch ID: 0013
Checked binderfs registration, its superblock initialization and the
UAPI constant against the former C implementation. Built on Linux
7.4-rc5, x86_64, with LLVM and CLIPPY=1, including rust/kernel.o and
drivers/android/binder/. The existing static magic-value check fails
on the baseline and passes with this change. A mounted filesystem's
statfs()/fstatfs() results have not been tested on a running kernel.
---
 drivers/android/binder/rust_binder_internal.h | 2 --
 drivers/android/binder/rust_binderfs.c        | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/android/binder/rust_binder_internal.h b/drivers/android/binder/rust_binder_internal.h
index 50a50df14c77..6128cc61035d 100644
--- a/drivers/android/binder/rust_binder_internal.h
+++ b/drivers/android/binder/rust_binder_internal.h
@@ -14,8 +14,6 @@
 #ifndef _LINUX_RUST_BINDER_INTERNAL_H
 #define _LINUX_RUST_BINDER_INTERNAL_H
 
-#define RUST_BINDERFS_SUPER_MAGIC	0x6c6f6f71
-
 #include <linux/seq_file.h>
 #include <uapi/linux/android/binder.h>
 #include <uapi/linux/android/binderfs.h>
diff --git a/drivers/android/binder/rust_binderfs.c b/drivers/android/binder/rust_binderfs.c
index 5f020226720d..0e5db7bb7a28 100644
--- a/drivers/android/binder/rust_binderfs.c
+++ b/drivers/android/binder/rust_binderfs.c
@@ -668,7 +668,7 @@ static int binderfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	 */
 	sb->s_iflags &= ~SB_I_NODEV;
 	sb->s_iflags |= SB_I_NOEXEC;
-	sb->s_magic = RUST_BINDERFS_SUPER_MAGIC;
+	sb->s_magic = BINDERFS_SUPER_MAGIC;
 	sb->s_op = &binderfs_super_ops;
 	sb->s_time_gran = 1;
 

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-binder-review-13-85ff6e64d293

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

