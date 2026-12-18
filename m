Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621293;
	b=K016UgJyHWB+S5ZYeQgNuKXUF86jnUo+kJDN0XHAUz4gzozE7CoeupWC9Z6PLVp9rCRV
	 3W7z+hkJiaJ/crtVO8DAv5rRcERFH1wNX4PnaZKcT48YdT+/gPx6WQJ+cz5xNUiF7PI0T
	 m8sY4346d1gCTwbGBex+yRyUUhITBYgZsk7IM+PwB6doBK5HtAoXBEKyb77zGSNTNzDb7
	 bXHhvofO25lmvq0GfjfYPRZUmXk+rrucAPExsDNcPpVH7MMjeiQy3ArFFHI6KKtO4GwZW
	 N7rM2774Knvqf65idAHTx0iscxoNPH/dF8ftNqeQkRbeaBM/tp3A5EpQe4uR8OA+kkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
	b=QVWaWK0BfxnwOvA84yuB9pv+VKgfXXHsQR5e+q+SERWnC9uGOY7LBftrFt8oQQ+j314E
	 cFMpU/Z8AfEKsJ3zYR5QJw+nLhEFEN1MZly/YM7R7sVgI4uHZwv+QBrM2WM51pHISFlNQ
	 2W48t0tXaJBCwntKrPe2RedWHFaaQxymvtjsDY0tl8BXBLIh49rMhrBJfyzWJsBvELtbk
	 akF5MROxlMO5x6uSNsuT6ZppvB5sfXtHzpXdRaAKr+MwQMB5pSdFqjeQXACb/mNgpG8ty
	 1W/KiyJCqSa64uXW24Ir3qHy1aPy4P5NB28D9Kl4PamIihyTx7he2LuG9eVbVrRk21w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XJZZHAx3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABA6606A686
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ABA6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XJZZHAx3
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94958650b09so211695985a.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:14:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621292; cv=none;
        d=google.com; s=arc-20260327;
        b=SkGvTExa1VAC4DJKj5UQkO3yH7mQ22ryso5ze43QHx473qFjch2ZGuSQBcb6/tgQhT
         PSF2Z8Sf4hJEpMC+3IezPxE0f+ABcNjfh2TL4ynLmLD7s86ATBxGge5xwUr7yS+i1a0H
         2Z5an3c16B8DpKLEp6P0xFupCykT+7DKyw75Jw5ZkKgbfjelzch0gZZgSTwpiHf/zzm8
         sMIDmRo7cGRGtaH+Xre/ShTtV38pU8qenwuj/vf0dQc9c+vK3PF1991tFXDzUDRc0Vwn
         K/I4Nm/3jvI4CqIfL5x6Ezq77WA3rIOy3YuLg4J9NVpuwwlrRzESoIyJQUkDqSL1Cq9M
         qbTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        fh=MkOpP/06M2NcflF/JvWZ1gSVf/U39eVS/N5bClvud+Y=;
        b=cEqoOG3r0pAKNUvoJdszNRW1+5YJ09Gcneqobg+vJukoptvWpvZ0SYyovZLXG5Glqx
         PKgpqxiHfsRlKQNSqOXNlImQsf+y/wmpWrP6IsGcL0dP9IzlvkVvfgzq4ClwPl4Blo7p
         JZoxS50o6Lj1Waa2YIoMnZOrtHXHa0BBGnTh8wro0GwFEiGmydTllx7LwmCkhHG+RvsK
         J3R2nHLKJlUGUbZDgcgOhrK/6xsDPT+nKrSV6cIXTWu33vUH8vI3LHA7SY3RvtHCWfzf
         c0NFgar0G3jhRlWRHL9n5uU2A1tqXpFGyoOZ4wzhMvUaPQITgNbIcFBH44htgPWSRVR4
         z5gA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621292; x=1798226092; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        b=XJZZHAx3bNQ6MwuGO/X8QgZH1rhgEaQCEIvBIS+8duzC2cjKYF8CQk3E9QHctOd9Rw
         1SywFBjK0BWVV5M/NNBkeYPx1wLUVJlrbistxPNPofl4prDiZ/lbbrBvLMbS1AEXeSvV
         oVWIC5wnRZ7jbbOn+VSE3C1E0xRv4H92S1gUyJYd9q+3CU0iwkcnPOZghbqk2mZb6cgJ
         QI0Qato8jDs1+1le7FlQhP9tL5jS35zUecIqx10WqIWFlYRHvchgxFRXuzOtpr/Qqp3z
         j7t7si6GIR7Q4l0Gzjwy+++4G34mplzHsKmqX7saUPDILq9+X7oQuo8Vj6dvfCev9Prx
         TPKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621292; x=1798226092;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        b=W/FGI4cf7iq6m4xBxcoKuQJLSJTCxV+D5Nv7QV9ef/KEZ3RgYgyPxONJrDgafMpxN2
         rYjeN6lBZgmbpo67WS2yaPHFVPCa0HZIA6w3CO4tOjnCk+MKFabodAtLcaEq/H5bvKH3
         UmKUQiE+/MLFDz80KAkG+TksR+OfZ9u71cEnX9WjeMzfkkjhj8HfCbEb8Y2ybMiAjAKV
         6vDz9M3Z+XKgLzJ2LJq+Gre/S4tChIy4OQqoPCqmnc8jfEhim3YHiYdq6YPgnqgRzKim
         3XgLjbTCkuuSwKZdiMOrWum9pyNoOrnkQrcsrcL6KdGGHqId9jCi7My1LliHzGN6DfwX
         KPQA==
X-Forwarded-Encrypted: i=1; AL+hErHJ6EuycyKmtjxV8SFtan9dGZh0RX3IIg+/hM403lmwE7HpXDklrvPt+ZdERIYsavOcVQDk@lists.linux.dev
X-Gm-Message-State: AB4q+uFwGsSD6IdvBWDxHeYw9bV3lFbpueyUr2OVDaoGVeMetbZeIjy9
	9Ndmo6/lGXH5B7cXu/UiVKWkv9IZA7VuUcGsIGRdI60SzjAUZ7Mnm9O7+MXUckgGr7lgyoHH4hB
	xOfmXK8tugo6hKAxniZZ5E/34NFpf073La9e4+Xii
X-Gm-Gg: AZFdTZe6S5xce93iUsWGsQB8qSagOzlWfymJpuTb8wFtuzOL1dQrlNtaN7T3uW6Aa7X
	dlzNNlgJGesTDUq4nyjwypPVAmJeWLnruzI7TV4BUCUEkLm2kqKrE9NjIGASkcgovTx5jdJaU7x
	XHx8c+w/eIAw/egI3Pmx4+bIctlS4onbYJdcEGlShkE5sM3lC7ANSzj3UDKWwi/n064kHvpyJNC
	aR6wj2UgYHRIy28jakjjThz+4tZBAg/H5twdEIo6QO4XpM9SvbPwg9fur+CALQK6/JX5dbjBQOj
	LB8teu2yy6tPwAclGFuV3YWl9V0MMHGzAp8ZsoX4fhHRuDvMNJQucxMOOU09Es3ay1zLxHDbqOI
	qfBhHytwy5jXigY9mTbt9aSFHODbW1rksDKp/+340ONdGtcaTjy9RLDJ7RZYe5AquxkWlZrDiyj
	nWfjzXM4U9Bg==
X-Received: by 2002:a05:620a:6301:10b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-9504e683075mr421606485a.56.1797621291264; Fri, 18 Dec 2026
 11:14:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:14:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:14:50 -0800
X-Gm-Features: Aa3M54o8SBrE-1XLsoGxclATQJzinmpUUVjwluv6jgTK5uBgH3Qm_U6T_lXMi0I
Message-ID: <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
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
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:49 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> This iteration adds a series of configfs fixes. Two or three weeks of
> locking, RCU, mutex and refcounting work later, I am no longer sure the
> current approach is the simplest one and I am questioning my sanity.
>
> Can someone take a look and tell me if there could be an easier solution?

We rely heavily on VKMS ConfigFS for Android Cuttlefish display testing, so
we went through all 42 patches in detail. To answer your cover-letter
question directly: yes, I think there is a much simpler model that avoids
the RCU/kref/dev_lock tangle altogether.

Right now, the complexity comes from sharing a single mutable vkms_config
across two different lifetimes (ConfigFS until rmdir, vs. drm_device until
the last userspace fd closes) and storing per-device pointers (->plane,
->crtc, ->encoder, ->connector, config->dev) back inside vkms_config.
Because DRM callbacks read the live config, config->lock ended up inside
mode_config.mutex, which forced dev_lock, RCU for debugfs, three separate
krefs, unlinked, and rcu_barrier().

If we instead snapshot on enable and push runtime updates one way:

1. Under one ConfigFS mutex, vkms_create() copies what the running device
   needs (status, type, a drm_edid_alloc() copy, etc.) into drmm-managed
   DRM objects (vkms_connector, etc.). After creation, nothing on the DRM
   side points back into vkms_config, and temporary ->plane/->crtc/
   ->encoder pointers stay local to vkms_output_init().
2. Runtime-mutable attributes (status, edid, edid_enabled) update
   vkms_config under the ConfigFS mutex, then (if enabled) take
   dev->mode_config.mutex to copy the new value into vkms_connector, drop
   the locks, and trigger drm_kms_helper_hotplug_event(). detect() and
   get_modes() already run under mode_config.mutex, so they need no extra
   locking.
3. Dynamic connectors use DRM's own drm_connector_get()/put() for lifetime
   (no vkms_config_connector kref).
4. Teardown calls drm_dev_unplug() under the ConfigFS mutex and clears
   config->dev = NULL. Debugfs dumps the device-owned snapshot, never the
   live ConfigFS struct.

That leaves a single lock edge (configfs_mutex -> mode_config.mutex) that
is never reversed, and drops dev_lock, RCU lists, all three krefs,
unlinked, the encoder snapshot, and rcu_barrier().

For splitting the next revision, a 4-part split would make review much
faster:
  1. Core DRM helpers (patches 04-11, with the drm_client rotation fix
     and zpos comparator overflow fix).
  2. Snapshot-based ConfigFS locking and teardown (replacing 01-03,
     12-13).
  3. Static plane and connector ConfigFS attributes (patches 15-36).
  4. Dynamic connectors and MST PATH (patches 37, 39-42; see the race
     note on patch 38 about dropping live encoder attach/detach).

Note that v8 changes a couple of ConfigFS behaviors we will also need to
adapt userspace for (incremental "+XXXX"/"-*" writes to supported_formats
and requiring edid_enabled=1 before edid takes effect).

I gave Reviewed-by on the 6 patches that look ready now (05, 06, 07, 08,
11, 31) and left concrete comments on each remaining patch. One disclosure:
this review was done by static code inspection and checkpatch.pl without a
live kernel build or KUnit boot yet. Happy to test the split series on
Cuttlefish once the snapshot and colorspace/EDID fixes are in.

Thanks,
Mark
