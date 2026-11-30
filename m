Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079239;
	b=Rh3jz+iyuPb1z1DHXyM7J3syJuU8Px/6dEu0YUf5FvFtzPogmxpMM1vNttqXIR7OfvOL
	 P49a6jN554kIAhrLpSwK64jwBAEEuDD+KWJTIqqX//QFNxpMvLDVRxo6H7os8OXTzhUe9
	 pkHL1Xe4NpGmwKwXKPInJPyKI4gHYeyiv9MWiLrRSpNy7qHTFuXK/MMF0RVNzhyQfS4cG
	 4NrJDJ8/EHiMNsM18aRBn3szJJaofo4A4xcxBaPEWM85M9nct0oQ/SjdGyEgZ96DJG6FX
	 ZnFYmJv+YYUnrJPLfHohQtpefmRtTteMLdRyE4qWKD9mLpEyhu2eG+bHWI0jfx4Ltyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=62Wfy+i8FJFpSMnVfrzLH+SU9wxJ0R0rHXMC8fiVnRQ=;
	b=nL5RvEk+J4S6DtZar55BNupo2KrnBdZIE/sgAX/Z8zLOmEhDB80nkQS3YMCVRtQ9kQbE
	 ghlf/PoiR34Rl8ybn+4VJdiXWG/7jM14MLlDahshdhp/o9n0rA81e7nGzvo3OuCriLEDB
	 G+kbJicXtrd/pBCt2xiCfjAmelNUU8QGfPDBJ/14QcvicQcLF5diphTumf5ueO1TYcS4R
	 sIsvIzpM6OJAhAjLP5yF3E47jaCw3grhzI50K9NKJJN1sWdx6cG1WsGY2q12D/O8GoVR3
	 3t2XTh4WlfbJHpZCwr6inHP+E9sC3hUPJhfgepk7QTn64C5crDqrkhMfI6cH7Vi5MKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dz57h5dR;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E53C606A33F
	for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 22:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E53C606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dz57h5dR
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so2215769eec.0
        for <llvm@lists.linux.dev>; Mon, 30 Nov 2026 14:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079238; x=1796684038; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=62Wfy+i8FJFpSMnVfrzLH+SU9wxJ0R0rHXMC8fiVnRQ=;
        b=dz57h5dRKsD6/UlBO9ybQdSLlweJOx+eghiIHsNZ6bctkE+2hiUXzhbY1DLCEsl+Lx
         cFGyZXp76/jhNPMGrm2H7Yca0pT0ttb9pqewAFgB/n7mUz5B378qUh97bQkkCF6uIEsD
         tNbHVqk63nrBQ8l/xai1sed6/ood+/82Lantsg+m2LXdKtsrYpwWjNpE40WKA5nLojc/
         D2wSEeg5SImWz6QzHSthWgE5gIBSz9g4vJWzwR0WnFWP/1UoHGtUxsNayVgjXt7AhJCg
         AIaSlLiv6fBOhhm95Vw36T2O9YzwYuWngGGh7WmlFpQFkgyh045ojVi4+YwdvVkgd617
         6DKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079238; x=1796684038;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62Wfy+i8FJFpSMnVfrzLH+SU9wxJ0R0rHXMC8fiVnRQ=;
        b=iwIwuRvv/CMQMZIcTXYiaYs3gHAnU+LXQkrIt3qyI5mND4VEmfdgNOBrmsOb9Gjyh8
         wh0CF7lVrfWntf5S+Siffl+w9NdI5r6/gL9EinvxlzK+B77GYf6sPwADdRbWz3+ud1Bk
         qr6H9860mwHtYCpQ1ogFi4cgAEQ3H+RUqaQ5XWYkCQuyEoaPX4JcR8fT2ySUjEI8sTl5
         6pCq+99bc63EhmkXegLYzUNTdSd1qDg+DbhJCthJ+7OMy1OxfrFpFnZ298dkfnQUUd34
         FOfZs1nvFhBT8tGrDn+Kd7BfLzsjO+e00nJwNuLI1hwoHPmbd6SMCkFnFo1CbAqniB6l
         rzaQ==
X-Forwarded-Encrypted: i=1; AL+hErFp0/IOCtLP22x7ZkKKEDgunJVq3Hrt19WkRUCDV9pLaFG0yh32mqVq7oOcaimgTZ1/uwy4@lists.linux.dev
X-Gm-Message-State: APuU4Z/ztqKTdLf4ZaqRIlcaUwBkcVJGqQEA46rJ/nfvWYa8Q755O57w
	En477VYFMXdDggY74AT4Agf2KvJtzPPK9mD14tGCQqxRJGqN2WnjzapmcSb7LgdXVnG8rkmxmYD
	pEb4ybQw/JA==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf84:b0:386:ebc5:3dfe
 with SMTP id 5a478bee46e88-386ebc53ea7mr12209233eec.22.1796079237788; Mon, 30
 Nov 2026 14:53:57 -0800 (PST)
Date: Mon, 30 Nov 2026 14:53:40 -0800
In-Reply-To: <20261130225340.96859-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130225340.96859-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225340.96859-4-irogers@google.com>
Subject: [PATCH 3/3] firmware_loader: Annotate mandatory fw_upload_ops with __must_init
From: Ian Rogers <irogers@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>
Cc: Dave Ertman <david.m.ertman@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

firmware_upload_register() requires prepare, write, poll_complete, and
cancel in struct fw_upload_ops and returns ERR_PTR(-EINVAL) if any are
omitted.

Annotate these mandatory callbacks with __must_init so missing callbacks
are caught at compile time.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 include/linux/firmware.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/include/linux/firmware.h b/include/linux/firmware.h
index 0fa3b027f02f..65126ca6c8d9 100644
--- a/include/linux/firmware.h
+++ b/include/linux/firmware.h
@@ -69,12 +69,13 @@ struct fw_upload {
  */
 struct fw_upload_ops {
 	enum fw_upload_err (*prepare)(struct fw_upload *fw_upload,
-				      const u8 *data, u32 size);
+				      const u8 *data, u32 size) __must_init;
 	enum fw_upload_err (*write)(struct fw_upload *fw_upload,
 				    const u8 *data, u32 offset,
-				    u32 size, u32 *written);
-	enum fw_upload_err (*poll_complete)(struct fw_upload *fw_upload);
-	void (*cancel)(struct fw_upload *fw_upload);
+				    u32 size, u32 *written) __must_init;
+	enum fw_upload_err (*poll_complete)(struct fw_upload *fw_upload)
+		__must_init;
+	void (*cancel)(struct fw_upload *fw_upload) __must_init;
 	void (*cleanup)(struct fw_upload *fw_upload);
 };
 
-- 
2.56.1.839.g22a8290db9-goog

