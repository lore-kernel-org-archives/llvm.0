Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318874;
	b=MfgStGnPIG0lh8TmC/DCAsc15dU+LQwgjz3a/teWcfrx5lFVXJnsjjir5Eky3jQWnWeJ
	 hsynRgy3vQikYebu6oNPgtBpAEzvETjdBhBgUqazP1vvTHF4K/3nHyPWc/PdcY1x1weI9
	 RPgb4cMw8xval5cPkJ1QX8FvybgX5p9WP1iuPwkwsrhpLCsvQJphDbLoyc67iwyGN382+
	 CsFS6TliKjjq8oOjGkQc2hV/fmvnjKn61r1qsiHYBcoii5Z2Sx1aqVu42iUBdN7B+g30b
	 KHQDWtgsc240/+BUjL/cIicjvzQLjZll+g0MRCp/6ZVvL4viYMHjuaxcJBtEP+3OFGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
	b=wTlO138mePxKVdw6rPqI0X2i5awYfdAtNsfBbyFDWSO981+YxDlxeM2Ej3fyrctmscBD
	 WbBbi230Ps/WqCN5YsfHWNnJsfvls5B+KFAJIjtpMLiFuZjvMi40HLM5dCm/IxkG0bK6d
	 ZDa2utdFXVQpOjHwGNeJUweQ+lkhmCf5fgA9mMweT/0c023uCA4y7wY2uryvJf+OOvMDk
	 flWfrC5eRYCK0FA/WczOpRXuYDKYj4FSQ/wX5e7BVaS2msIi4eorbQXvzyaxH40HPUK2e
	 +GX2AAC+Cez/vkQnVERDVwvUi1ami8otN53r7nKqf4ean0+n4klnzEOEX+nYQ4eUYUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VQuscD8j;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52FE606A33B
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52FE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VQuscD8j
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3854627c1c8so18876312eec.1
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318873; x=1796923673; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
        b=VQuscD8jRLEnPmwWyHQsrTTkUbTfcl4mJ3Akk739YoP1P1typ1NWXmT4aQzsu+dZbR
         +Zt4ucW/s+JO/yKhFWzLIKtKNzCXUBlNdRVMXHT4ZHptYLiGSIThx+RJHqN/eTKamOfZ
         YN/hEVEWlIgBrfR4Zjn5RhSEbnZUDcCqP9oIswwAGSkjqtu4FKHraZPH4gPSKTfLUjLY
         c0nSB729Ioqge6FXLPtg585n37jo9HhTGWbiNLNQ8Tmr3ham8GsCa1eMaF4qxXSygzNU
         GuHrIOBxukrHrQi6QDXee/i6dL/XX8JhD0+Z7MqHcxtOu285hEMabwPZZ53ewPcFjJ2h
         4pbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318873; x=1796923673;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7CIvl6rxMYV2TwKB4zxXnVy0wbdCcNHF2xYk4avfPDI=;
        b=RKC4m2qCfanDvnatPfSy+ePTcP7M9Vp3lczV0PM8fS6yP0Hw3jMY7BZ3RMOtIQAE/g
         kKAUB1TlLiELPUA0WbfLELWEgLLf25IFEsAtLiH5uSkokq/GVeNDuVd5at4qK+KnvdO+
         Y9pKK3sTCIRE+2YYRXFHGxRqg5eCIn08lte5y/wAmUSmKdLWuVPzlvo6/tqrgRILp4I6
         c5lLQJai+TRev0QpTI2qvwb2IjC5icswA/lWYGBJiLdA8G1QqQHm9cGFrvIJUoNxajWi
         yNBPQHYNeY3Kdno9aYyRfHFTUsEzQTxplmcxYzLXRGoInzKdsU1kuq2g5vdTbeZLHN7D
         e8eA==
X-Forwarded-Encrypted: i=1; AL+hErH49pVfxzGiulG//OjMCiGIRBeFPc8Hk01VT0icJ35BM+LjIIinRkmjVTrHedOqGxAmq95/@lists.linux.dev
X-Gm-Message-State: APuU4Z+7NZ1SkcGpGVnHLrcqhNl1Zb6f6v1STAGnB3G1Owrj+oJb5W0l
	WNqHONOfE4gt68MdIBHadbPycqgcuy5crPtUYzqv9l3PNXqcZbXTP8iRr9C+eZgoIHmx/IyJD8e
	y2/XX9sgCgA==
X-Received: from dycnh8.prod.google.com ([2002:a05:7300:ce88:b0:385:d2b9:379d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65d3:b0:387:435c:c225
 with SMTP id 5a478bee46e88-387435cc4b1mr2254282eec.24.1796318872002; Thu, 03
 Dec 2026 09:27:52 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:40 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-2-irogers@google.com>
Subject: [PATCH v2 1/3] drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In nouveau_connector_create(), the switch translating nvif connector
types (nv_connector->conn.info.type) to DCB connector types omits
NVIF_CONN_TV, even though nvkm_uconn_new() maps DCB TV connectors to
NVIF_CONN_V0_TV -> NVIF_CONN_TV and the rest of nouveau_connector.c
handles DCB_CONNECTOR_TV_0.

Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0, matching the surrounding case
formatting.

Found with Clang's -Wswitch-enum on an x86_64 allyesconfig build; Gemini
helped audit the warning and draft the patch and commit message.
Compile-tested on nouveau_connector.o with LLVM=1 W=1 (-Werror) and
-Wswitch-enum; not runtime-tested because NVIDIA GPU hardware with a TV
connector is not available.

Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based on nvkm info")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Split from v1 patch 1/2 and matched the surrounding switch column
        alignment (Lyude Paul).
    
    v1: https://lore.kernel.org/r/f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/nouveau_connector.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index cc3caf8de64b..d71a920f0a3d 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1394,6 +1394,7 @@ nouveau_connector_create(struct drm_device *dev, int index)
 
 		switch (nv_connector->conn.info.type) {
 		case NVIF_CONN_VGA      : type = DCB_CONNECTOR_VGA; break;
+		case NVIF_CONN_TV       : type = DCB_CONNECTOR_TV_0; break;
 		case NVIF_CONN_DVI_I    : type = DCB_CONNECTOR_DVI_I; break;
 		case NVIF_CONN_DVI_D    : type = DCB_CONNECTOR_DVI_D; break;
 		case NVIF_CONN_LVDS     : type = DCB_CONNECTOR_LVDS; break;
-- 
2.56.1.911.g883d8bcb20-goog

