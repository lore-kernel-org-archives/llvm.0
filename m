Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759443;
	b=pruBsajqN79drk9aFzDRg9bLFKG2beD3r2jhhMAnXPSeg8YugFjV0U9pYfSNAdczVafS
	 /PyZF4SwvAA/UUmjGJDVzUqSWuPCjkZdZmr3RFtUf3Qj+FH9AyESAylhOm8bz+KhU00zy
	 JG+Ayd95h/k7hRGpzYDmHxY7bvP6cWkO/tS+noTKNy9roH+Qfu2yNDKnXlbILgdQhEqai
	 bhlHyWj3LUBSTibZxeYMrU4naBftfB+InptQ6fwfgCtRoSGfrRcj7FLGnN3d3HhDuUJ/+
	 /beqWF1XQ7w916RSUy6RG3axicm+vyelZuQne1orUNKB6WHP0JcT8N9N02FaMwVabKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
	b=FYBZDHJnBfF1lCkWoW31CmwPSHQnsU+KHDT7z9FQGgjqjjZ0aaKXctHABw7KXmm9Zkp/
	 AA2OJ9In5f1hRTjt5BrTfsd/PLiVJB6qwh/7evRQBTVvBi5mZDhtRtY1L43OLjrep3htv
	 hyExupdRa13pNoxQ1OzImccOULKAfU2+FlOvWOYR/i4BeKwFR953yA4CS0P6Y5mPltn2W
	 6NyTAtnZmaOwSzJ5jVyvbx4cShwEDSJIUrf3nfKNkhKfv/6nqCkWCZo+bixuh9xEuFHMq
	 jI7zvCrA1W7MeMeKIL3BnV8ilosKFELtUXHe3B4D5M+YYju3WwhnjD5+tY1qkwu2wfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A8X/s/Kf";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A145606A325
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 09:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A145606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8X/s/Kf
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b586179dso1160136a12.1
        for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 01:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759442; x=1798364242; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
        b=A8X/s/Kfr/z34k9wwhEjoeCLMV5cOX2wtk56tZ+Lk3Ng1DFw5yH+Jj7af6ojfAmuTq
         Zi0uWgYo4l40ACctM6vkunwRGuksP7rwYd9yHO2y2Nu21pzwPwQzUf2WYAts20J9gbOl
         HfJBdAtOY8vGhPLeYLU6G9vYyx+UmLDgJ4KbtL1JCMieAHXOBEXNR7UIwFSCs7EI6Im9
         10b0hTWDUcH9Qcihloue2IIOu09UpgGIZUa0PM8OsPLYctHPBJNh/f6plTWM2WF68P1r
         klxDjKUf+0K+9MVRwYY0S6FjiJOf60+zxx7DYhRfVGeItGSFDU8BYmkmigD9pCQUc/Q1
         ku0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759442; x=1798364242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMt0BMvRXeffuWdm0p51AnhFfk6gU9peyPvUC3vwYgM=;
        b=JxnV2NfZoZ0vZr43Di9jc1clkmRgM/2jGawJ7pOcbUD+hwg0L+Dv+5LzpOK4MBC6n4
         bPoffb2uGNdVSeIGRHFH4p2lvE2BMZCiE3TRShqu9NeNws3qWFSroe5HRLvT6jba4mRV
         0ycv5e+oNmIKxUamyCPEXuUlnoDWOT3CJTV5X9RSz7Qy0vwLrzaIztpH2+lbsltwvQTw
         OX0u0MgX3mbLVwyFMJTZe5Ov6fUSySYg4d9pwWUQscpT6a28oFDQwtf4QAMWdarf9zdx
         Nk+7gMbtVwbTxh6pvLTM02XKZQRRDcRpWtw4+CekwqjK2mZrutmV3EtRjS8XcZhqRYXe
         yDTA==
X-Forwarded-Encrypted: i=1; AL+hErGrPD1kVfuosob8NMVKD+zcbHfs3fQ8Afd6rOns8raN0Zc7QWu3xKkm9GXVTmxEaHBx+nJk@lists.linux.dev
X-Gm-Message-State: AB4q+uGf6atGgLB/tWVIFtFeNoPEq2FeUZ1PFOCqWI5qgc5lqBZ65dkc
	b/1bfIV8NxX1aDs6t5zHsrfZhGeUnCR5KKmhqj3nx0pf2wqMccLbpxvbQiGFk6q5
X-Gm-Gg: AZFdTZf43V6II+3L7FhpHTby79bdHYOd8Brak1afYSOe75l+61qUFCt8SVgL2qV3zwL
	ODi6JTaU62x7eWpIzXSTTfn2YEovBJH/6AQRrxawL0xUKfE6XN3WrfTbooeUdHmOc1Q3y5HKjYp
	CSbBzVoRNUG29uIcvtdcO6katBq5J/pcntSVMD/h6Fu2qjluEkEyvnlCbDf5koEtFjMM6l0M7bm
	P+SIBirPIYJmlYOUvVtzjU/NZiWm2PiuAS7J1MTyC0v1ij/zNyFGBJOGIDO+mFrHlE4qyfqbQcq
	6y7XMfM5Hq2lTldBy/c/6pwO98pfj9msLhNeLV5Hbpgw7qAyOrbwpvLZ2mSr7k3pC+bt2w44Vjw
	DIwE1yCE21mwwYBdFG4YflOAemxDq1SRB18OWX/o6B8QwjewAwvVuhflwDuqdYc1OhJ7fS0LP4X
	sDtHIZ1FF79MnZUeClzU5NWo0+uxyAzWeVS5kxmHiIzBIEe0XxCpBBCQZym0uBma4i7maDsDDmd
	6i6f8yWLIiilMcX7hJybMiyLGvatIaSPwscxFs3To8RLR91cG7aQAZQMpqcdzmjfqYLbJTuTqsv
	uBtUljv7026QgH1XBj8dnDbBMs3SX/n91LHyNL53rRFCgF+DgOYa2T9EZnfhXO5A0V30OLRr8ht
	NmuEryjwBCqt7XAtSVZI=
X-Received: by 2002:a05:6a20:7483:b0:424:f94b:5067 with SMTP id adf61e73a8af0-42cb6caf817mr2693278637.26.1797759441812;
        Sun, 20 Dec 2026 01:37:21 -0800 (PST)
Received: from localhost.localdomain ([2405:1202:e10d:a400:c9d5:6084:9df9:1183])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm3039293a12.24.2026.12.20.01.37.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 01:37:21 -0800 (PST)
From: Haruki Maekawa <mahaerukakiwa@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Hannes Reinecke <hare@suse.de>,
	linux-nvme@lists.infradead.org,
	Nathan Chancellor <nathan@kernel.org>,
	Kees Cook <kees@kernel.org>,
	linux-hardening@vger.kernel.org,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev
Subject: [PATCH] nvme-auth: Mark the TLS PSK derivation label as nonstring
Date: Sun, 20 Dec 2026 18:32:30 +0900
Message-ID: <20261220093230.30342-1-mahaerukakiwa@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The HKDF-Expand-Label label in nvme_auth_derive_tls_psk() is copied
into the HMAC input with sizeof(label), so it is intentionally stored
without a terminating NUL. With -Wunterminated-string-initialization
enabled (GCC 15+, Clang 21+), GCC reports:

  drivers/nvme/common/auth.c:697:39: warning: initializer-string for array of 'char' truncates NUL terminator but destination lacks 'nonstring' attribute (19 chars into 18 available) [-Wunterminated-string-initialization]

Annotate the array with __nonstring to document this and silence the
warning. No functional change.

This addresses one of the remaining warnings tracked by KSPP #385 ahead
of enabling -Wunterminated-string-initialization kernel-wide.

The change and this changelog were drafted with an AI coding assistant
(Claude Opus 5.5) and reviewed by the submitter. Compiled the affected
object with GCC 16.2 using allmodconfig for arm64, x86_64 and arm; no
Clang kernel build was performed.

Link: https://github.com/KSPP/linux/issues/379
Link: https://github.com/KSPP/linux/issues/385
Signed-off-by: Haruki Maekawa <mahaerukakiwa@gmail.com>
---
 drivers/nvme/common/auth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
index 1fdc4e4ed..ff0385a7b 100644
--- a/drivers/nvme/common/auth.c
+++ b/drivers/nvme/common/auth.c
@@ -694,7 +694,7 @@ int nvme_auth_derive_tls_psk(int hmac_id, const u8 *psk, size_t psk_len,
 			     const char *psk_digest, u8 **ret_psk)
 {
 	static const u8 default_salt[NVME_AUTH_MAX_DIGEST_SIZE];
-	static const char label[18] = "tls13 nvme-tls-psk";
+	static const char label[18] __nonstring = "tls13 nvme-tls-psk";
 	u8 prk[NVME_AUTH_MAX_DIGEST_SIZE];
 	size_t hash_len, ctx_len;
 	u8 *hmac_data = NULL, *tls_key;
-- 
2.55.0

