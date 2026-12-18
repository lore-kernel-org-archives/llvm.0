Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621382;
	b=EYIVpfsPSzxdM2iEtJbsD3F+J+gJ9o40Ji4QGBcq4KbEM+kf/EG7sn1KdCYWTmHU0T4F
	 6QuXxaXiUifP0KeKKtFaf/kDM7PDJ1C2Bu+cotx6uVRXsJMW4dK2R7bXIual+IuH6DJl/
	 J3+jOE1/3e0JwowoM9na1DOxsn+M3nQubykw4QLKIYRZiSSdzwvKlOa+Gl1ZAoBdULke3
	 k5KvZtTQiDJZhnWaQVBK80yK7LfhKAyOcNzDvK7oOObYZJXpGpZ+7Kn4VDziCSuj3PEUe
	 bqq6Cu/hcEA+L9M64O8FW8IkYRiVLW5/JeNBYUiSOZ7XlmJViGN3g4b3yRRft9/me2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
	b=kJvSkWTdy3QVkcjKFtFR8/QD0x04ZM/Zbr1BI0tRgQfSIAEIWXW5J8nFmd6SMWBQ88Zj
	 v9slAtwbsmBdHpGvZ76mYHzt7S3F6NMPfMR7rfVlk4hmB154OCY2bOcn/v6jLApO/dhHB
	 SKg0OtPETasmEUXvxNh5NXudNHWA3lC9rXDU5KAf0mCBbf0WB8SiQq+azWVdIdIP4PIMz
	 fuhIlIL/s103AFIStXP8z6dIe3QOcExlKk2AcP6g4tBG/UknwZPRg6xrP0sOy5rp4Rqay
	 z7B18cxzRX0PebFTQkPikxyglX6g8k+ox3QFYi32MUrzR9GQf0hNi+W4gdMXM2LGNeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jkg6nh2D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71863606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71863606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jkg6nh2D
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55fd7f75ff2so26275311cf.2
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621381; cv=none;
        d=google.com; s=arc-20260327;
        b=Z4RTDagrETo1LaX/U0Z5yjQ5WtEP5HElDqChrbsyp23PHf86z/TRLgPBfl7bxKGb00
         H5wrtvd60hhE1OLn7lnUPlErAXp8VZMxtsWzSDdGQF2Q7k+WysLdT461eXTjatBisiv+
         S+JjNMWbSjDTZ6cm+m3ecNeO87gX4biRW8YmDQe5MGpihQtcEg4m46FyhqNclSIXieJC
         96bjcpnZSejtU4oaOyYVtzQNNBvfaVSBNKn0nKfWsgtpA64TCZ8BRprbOlEviZ/nLAKE
         OdIn6ExDZnmxEwC7FhsxFYzadKbYRJ3GrbOueicrqd09/1w5KWL5HkOf4xn32lESqNLl
         dIzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        fh=WgvudKM+0IqHoAkjRw3kdStLp7a7fGhzySXmuOVqRnU=;
        b=JSlanzb9I62TyV+uhmv5h56bCxki+XzRotWNRSeHiXvGHXPJbP0dkK4MI8v+buIQ6P
         ZpeuObrxYAfr74wrNXfFoJrtkdLKhDEZMbNMg3bdteSWRzJv3+GlYhPQhY/rytrlr5ed
         8UJwfupjuPZADqRF+52EdF1wKKHAA6pmtdLe1KUIfp/9tmnJCdICuwogQwqQtCAJu5qm
         8IbuFGN1W9QHkSKPNMoXh9AkunU0UXTsE7Jn/0BRkaU+VPDt7PeKagEfMjaPU+38F6e7
         1KAmJeuel3u1+1/VaQOUm8/gV/q84+ZapKJyMxRmqz4RzF3POhysMYcKfZ19EOO8U6Vt
         qxCA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621381; x=1798226181; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        b=jkg6nh2DtVGdIWl31nHgJ+Wc0cHzuz1RjYJ9GrZzDH/Wg13uXJcmjD1wk71RKKUpSk
         irCG9C0w5kGdzv7PJLu0BS7aPptHlKbDL0fgEj4GBbZgE+iq92T9QGoP4l8J85QSr/xx
         nt7uAl+F0bgBc+nX+LlQrsRNgaqIpcQO6NrRBWhlX8FOPffWItqtUSabcydiJ6Z/zH9N
         Kj4Bky5zRaNBIG966useZJ+jNSREJ8+Pb8s8cujU/2cIkF2jOrHbVnEpUObdsyEWsw8w
         qepH/U4dDq/H+2W0QoY444kxOTH2FSgwgMKViHNkTaCMd2PY2Nw07GoR1yt8cH0kzHxv
         tQDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621381; x=1798226181;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4GbzM/Iks33PQELeaeiM1t0s2Tdyagd+dGeoGALjMCc=;
        b=Roi6i7zD/UGlRiY/xs5PJwm8chz1yvakanlYvnKvS7HvjFF5yPxxQBuTtX6VGGnJ3K
         UkWfQppCtFKKTSJz4JtLQw47q1KCmxAbnmEYbrLcATLHjRpLnQivZMvKkcQOYnJZP15g
         7VivbPMDiwWpYMEYcjJfVWNhh4vjMiLWr0mAyDo0MDLwgKB+Yd+smVfN9BAd+ONbeVpr
         ZH/mcuQeBdoEsT/tWXga3WvDkXxcUM9Qyrg3POwaVjI5QHHAxtqChnF25SBSe0kEcQtp
         QFVQkoOx4ybOauIR0K+3JhLelOTAqxzyIRNL3MdvSpaG9f019dx4z34ql6NHoaQa5bwz
         RFhw==
X-Forwarded-Encrypted: i=1; AL+hErHXHwmduAStXCoJ2IhVnyQkgKX7vH7d03YjgGh8sV1qPI5pJcrhisfGzHS++RSZposTTUxX@lists.linux.dev
X-Gm-Message-State: AB4q+uEWdAb2XBE37pOoR+fnAEnwZ37qTU2/V4ZqcDW9HiBp1UkiqY9G
	kDkItvPMMPHeYDy82jmsdV39P6GWIcoVrtt1hD/lD1SaoYDJAdz5UYOTMT2RQQ63xXfWwJUS9Pj
	OELqaauRMS+HxHOE6RQh499c6+kCYIid8sTsfdg54
X-Gm-Gg: AZFdTZfaf2NjwCL2gLON/fKlFJtbcnxE+gNn8CRXraPrx5Fic/0r4gTxnasBjOHI89t
	Lg5X4uhrKp4Yc6kcX2c7FHPZBpWrUQAa8lzX55zWo2Q8HtI+vyAfN1PfMiGtaDIpMpW9fZCz/vx
	mZzp2w1eQmcdgW3GMPRC+3JZKgO1sKex5auwfFcZ4Mz4TmchitgLfbD+IqlwfRDjji0kB7BGr2R
	K73UGQb59bL+cTZPry3Bp0PjxbnX0VhlRoo1Sdxb6gqoidDyPcEdQwt5qUGJ7ixRciav4qvmE97
	SawSGkEhaVUVKGCEePhI7PWjOydZ1ZtxyvP2aUdY+k5knm6frQG2f6Dq32Ovl7K4lbRl0DMLyxP
	hr5Ofk0HGIbkcLR3rHBwQbX9C8sF5C206XxX2dD1ddwQ9RMiU8YjTgMDkdSPlspaWfd0SfCJz3+
	VmBQe3nSXaVA==
X-Received: by 2002:a05:622a:8d06:b0:560:4613:df1c with SMTP id
 d75a77b69052e-56050b13c37mr95072681cf.68.1797621380922; Fri, 18 Dec 2026
 11:16:20 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-11-009c1c59b71a@bootlin.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:19 -0800
X-Gm-Features: Aa3M54pQ4pujNBrGYoaN3U817V4E2dCNhtKMngOUE5lu0TXSxnUsv1VsyI_UJog
Message-ID: <CAC0gqY7HiS43Fny5jotajXZdCopeXTY378aNfGKTJfZx5OM6ww@mail.gmail.com>
Subject: Re: [PATCH v8 11/42] drm/vkms: Use const pointer in vkms_config_get_num_crtcs
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:00 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> -static inline size_t vkms_config_get_num_crtcs(struct vkms_config *config)
> +static inline size_t vkms_config_get_num_crtcs(const struct vkms_config *config)

Assuming list_count_nodes() already takes a const head in the target
branch, this looks good to me.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
