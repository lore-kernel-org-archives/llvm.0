Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318871;
	b=SVWAKdzaYbVKSFL5noUYj5KTSjjKWemdZcvPEjENUbiMeZ70LbpRCC1+B7O47d9BLLBJ
	 4yY9G/lhxLII0RwYYvmuRQzIBw0jbxLixvqbF/C1gmE9h9PSffvLIJnM7lFEcNQK6qU6p
	 IEixDs5lkb0y2HGMmLq6bk6cUIf7UwalCgCeuQeN4hLujUFt3zrYzNkVWWBzmhpxOsj+N
	 69VEvqROxEb5ZI4Qv56K62JpCTEZ/YbKk+yfEes0JPtn09yVLeI2dHZq5z6YWTAAPfTQ0
	 mSJTK5CgVbVLEEaRRdrwesGx7cBW+1V8N4n5srwHeSZ1af4mlrniyznbys+P1fNh4Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
	b=dqdm0hiMrX3o8gWh1yQFLhldJsBiVJAd5HvuHc3+qqHpp/lqorVhv0G+FuXuZXrc8vhX
	 iJiiXCaVn8y3K6nRrYva98r5pyzw13fia1cz171f4Qq+D4l2ieGsw/3j/qQU5QYjcq510
	 oNU80AWIs5CpsxV63oaA8/3wRAA4TM+gQe4e5mPeaQl2Uk4GqlYVnKGOqeAmUkH6Nx6NM
	 88l1w4TzUAOW9jMYiJRar7F1rgdyw0RrHzhZGj2I4YSLQS/sRMohrmDWnQ1xkV+HoALUI
	 dS2XigCtcE5DDkxEqwp1x36R+fueW5KDrtSIs7ZjfxAR6vn98y/kqrn5EXQGi+TOyIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fQ0Nd7qM;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4547B606A32C
	for <llvm@lists.linux.dev>; Thu,  3 Dec 2026 17:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4547B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fQ0Nd7qM
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f48795so38414c88.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 09:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318870; x=1796923670; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
        b=fQ0Nd7qMo4HZcWmBeNYbcaWfEafa5krTtLOBcYLVmn4XQ9t7fvsT2APg2NrA4dv4+7
         gn5T2V8meT5rnKs/Kt2ChLz9dv6yQVG1pCBKkIxKqsTFQgb3nzwx/FJZMpbHRgl9hU6D
         3QBAfjO/YgTsL+G1NDSp00NGVq396Z2xT6BK1HSTrud3wgAkDbT3yM8QvFDRG4LZjLpw
         ajuBYhJ9QyrNDVa3a+/hedLF6C5KwVzJ2HQ431pqmw59TWV3SdioYRnwJ1xgmJh2lTMQ
         +f0l6wak5xcrwA619SSY51RN5BJb6xye8XVepzemL/9+kJj06DT+/YPK5iJY7czfdBXX
         hJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318870; x=1796923670;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
        b=DFhStLl0Y5nn6qKVeNj6az09s+EoKHTkRC2cLMwMkPVqTJDrzEBVd6dbQCBnk6lewp
         5UiaCX/oyZx6Bp1QzY3nS4SGxKFiBkpv1mLJlP9U/dvss+rS6lheGD+pkC3Y2J3/Wlr0
         MopLOj3wwojtXIZzeexYCDFdYS2iHg69jsgGvqf5THPgghUki6x5Vvn6eYS93QopQClk
         dVumm6EJTNN4RqnLa5+OXiDdxbmQlERU5rcdXvIH99HC84fe5SYJURSnDbtKvk7FShzO
         i9kS+l0HAsjuAccE3GYqelRamy4pFo6Ww1TfA7+i5OyIpumlCJhbKgfLUnQSfg7F0D4H
         wAhw==
X-Forwarded-Encrypted: i=1; AL+hErH3aysKW7LF6BFhYsfhc7tsJLUg2rlpn2QLUafwbbapHwi34zwa9hs7+rU25iTLqRGi0Ao6@lists.linux.dev
X-Gm-Message-State: APuU4Z9Ndzq1AjT5mWAZhDjI5gNu4+IbnpLcEHyu9vrrOKGOk/e3oVEV
	o8jWl9FDzvZj9B8a0sP3RGwg05Oi7Fmq9/kUGkUW2jrMBdXABOf4pF/pE5032j971n1vOJh7HsE
	XdsDdgONG+g==
X-Received: from dlfz4-n1.prod.google.com ([2002:a05:701a:8444:10b0:1b5:d4a9:9c68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:2207:b0:166:b307:5855
 with SMTP id a92af1059eb24-1b556688160mr63001218c88.0.1796318870034; Thu, 03
 Dec 2026 09:27:50 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:39 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-1-irogers@google.com>
Subject: [PATCH v2 0/3] drm/nouveau: Three fixes from Clang warning audit
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Three fixes in drm/nouveau found while auditing Clang warnings
(-Wswitch-enum and -Wconditional-uninitialized) on an x86_64
allyesconfig build:

1. Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0 in nouveau_connector_create().
2. Clean up nv_connector and return ERR_PTR(-EINVAL) instead of NULL on
   the default branch in nouveau_connector_create().
3. Initialize primary_crc in crcca7d_set_src() for GB20x RG CRC capture.

Changes in v2:
- Split v1 patch 1/2 into two patches (NVIF_CONN_TV mapping and default
  error-path cleanup) and aligned the NVIF_CONN_TV case with the
  surrounding switch formatting (Lyude Paul).
- Carried Reviewed-by from Lyude Paul on patch 3/3 (unchanged from v1
  patch 2/2).

v1: https://lore.kernel.org/r/cover.1795106937.git.irogers@google.com

Ian Rogers (3):
  drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
  drm/nouveau: Fix error cleanup in nouveau_connector_create() default
    case
  drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20x

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c  | 1 +
 drivers/gpu/drm/nouveau/nouveau_connector.c | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

-- 
2.56.1.911.g883d8bcb20-goog

