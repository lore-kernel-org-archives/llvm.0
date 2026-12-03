Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318885;
	b=rYAySH6QsjZe5j9ruGZmzTaYJpWZlNh/zSKdrwP5eow+HQ3BdFjLfv6pM5uqZ8erpc09
	 TqBhCDYGg+UXs6fXdJJrQ9iM5MV4/sAVc5x87S8od9heoslwU1cLSNfccytEM6UxF4+RG
	 tzXiVxqtRyAbMnht/OAogq4hc9fhTIgs5bLGe1eHdiTZCmS2E1JSaoAFdIm5rWGgv6uv5
	 vU1NLGx+NwtDFqjpqTQh6Fjry+Iv8Th5nUwU86J1tqzAdIUyEYTlfkKvT0XFX14SQYM4j
	 pFlxeGPbTEqBewchwiSXxXvt7AgYFw12LY5Oxs8NwwPnCPpimKlGoMLa9Q0UybBMjBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
	b=rApmaS0NVZfCkj5F21+053Bi7sIDi7EClfEwAtZ0UgeG9b093ShX6D3t4XHyLNhjelRd
	 FeVV3fUvLnj9aQVuktpGT3l8UZb4JJCrjs8AGCKD5vbjqylsezncpIdYFdjQiE+svSvfZ
	 tWF6yzuay897XMnWNSyj9L8EIJts0hh5dRHnB7U2VbQbLgPJsX2O7P3sWuiLI9h1HD6dU
	 +cTz9qb5VRpHRm+qlv48FrND5/Pyb0ZWf5Pyp2IOZDTj8B+cPZdQyPjM6FX0X4aEqc9dw
	 7NRoZJyni0VyNQuwrxNVyf4SofOURZXjp9UwVbreXgFtc3YETOhw3+pfsbNQQ3YbEMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m4pZ6iHT;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C0A606A322
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m4pZ6iHT
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so20060287eec.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318884; x=1796923684; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
        b=m4pZ6iHTRf6zbhJWqkUKgkoaMICkmeHe/GaSUxcDbGJWbiyav+KprpGY9vNy11lSRS
         Ed4sFxGuP18v232CqVhXTRUrc29df1mQztNcu3kR1f3AakrE4ujtNTABCf/tAGOHrNxO
         wPYU9NJ32/Hx5tNLetV13BEbvQ6NuYfW1VU9zDWazZsYMyflfveLpgqJZGF++G6BvvAq
         fkjH7ST2T9fygK3sU1SZEtII3rH0GGvBdlhj+8HENhXeMHdIiKqQia7cj/TutkEF6P2s
         gvmielkZIgbGw31ATDKKhG0UiRfTXoOuG4iTwsQNQcYbKFfTuCf7VbMqvgWyDNZvG7DG
         uRNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318884; x=1796923684;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
        b=N/UjN1dApA1C02CagAzNWTNKMYzanclsH2YwDvSlxpVArVH5U+7HrnCL47seX6BejB
         CDN70KuWN9e8o+OgpZo8Qajb01nqYlYC7NG62gug6KTiArdX/FHikuEs8RE7cQ4r4ogQ
         juhLnFFZKE2CxrBo60QPENMqReK26yyX2z//oWQLVUFtOOu7l7NlP0qDdM4/N7D+hOD2
         QHeNhCEUDFmbSV1amCjzqYH9QcYOznLrhqPMsWqhiYx9s1d0Tj34PoTVAel5/1Ow0f/Q
         xAC/vHyqfeHG8x9cNhRLjzRhp5EgFxtJcq8MCGKFrKdqhN2EU+JK8lyDsX7qd//GYec3
         ELaQ==
X-Forwarded-Encrypted: i=1; AL+hErH2tNbtztujV710DBzgJ4FeZGnTb0S+b2u36oxtItb3ha15V2u9ooStTfkFmysXj9KoOyTf@lists.linux.dev
X-Gm-Message-State: APuU4Z9Xk2u6m0w7MajChhg/9YE1yoIh3jTCNmZjjSMdDfxXbBrAUPNF
	rtKCFbKW+vKlUFmFAoSH/RA5C8IkfJzOY7A5EltUfT1hIBfMhVd2581GPYBWktSK+QAeaYFhRyP
	7VenHuGLEjw==
X-Received: from dybme3.prod.google.com ([2002:a05:7301:1883:b0:381:fb4c:34e1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d941:b0:381:3a24:1be2
 with SMTP id 5a478bee46e88-3856fd5d566mr45504725eec.13.1796318875089; Thu, 03
 Dec 2026 09:27:55 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:41 -0800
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
Message-ID: <20261203172742.470932-3-irogers@google.com>
Subject: [PATCH v2 2/3] drm/nouveau: Fix error cleanup in nouveau_connector_create()
 default case
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In nouveau_connector_create(), the default branch of the connector-type
switch returns NULL without destroying nv_connector->conn or freeing
nv_connector. Both callers (nv50_display_create() and
nv04_display_create()) only check IS_ERR(connector) and immediately
dereference connector on a NULL return.

Clean up nv_connector->conn and free nv_connector before returning
ERR_PTR(-EINVAL).

Found by code inspection while reviewing Clang's -Wswitch-enum warning
in nouveau_connector_create(); Gemini helped draft the patch and commit
message. Compile-tested on nouveau_connector.o with LLVM=1 W=1
(-Werror); not runtime-tested on NVIDIA GPU hardware.

Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based on nvkm info")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Split out from v1 patch 1/2 (Lyude Paul).
    
    v1: https://lore.kernel.org/r/f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/nouveau_connector.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index d71a920f0a3d..1e2ce2b46ad4 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1404,7 +1404,9 @@ nouveau_connector_create(struct drm_device *dev, int index)
 		case NVIF_CONN_HDMI     : type = DCB_CONNECTOR_HDMI_0; break;
 		default:
 			WARN_ON(1);
-			return NULL;
+			nvif_conn_dtor(&nv_connector->conn);
+			kfree(nv_connector);
+			return ERR_PTR(-EINVAL);
 		}
 
 		nv_connector->type = type;
-- 
2.56.1.911.g883d8bcb20-goog

