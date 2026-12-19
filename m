Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655660;
	b=HiBhHuMnuvjMxoBUfdvI2vaV/hd8MOrOVa2toha+iGZryVAQC1QQNzDDtpwZXK9Ex5oA
	 OLcg2ldInDJW21UWxuWsEhk+o+ADFKQ80TzRVPDM+MUGlrtvpQObu5m5PvV6EAWUzJfUM
	 qKP0EMHikyrJXTgzJEpUjAol7zsCCBomPUSdvuoYvgcYaMNkMFyuMSS+8oATY1xq9k7W0
	 BNALYAzwinjHT32QLu/UCW1wPYx/BC/s6ZL5DmjSVPtH5i68llQXvtN8VGK4qfOpbTKEx
	 M6gTLBqmnf/3JD2SvMgYYKgZfI5qJT2z5k0JCp1vJHNYdbSC0epYaAKcTyvEXnSiHCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
	b=xodQv2rgM0IqwUzOvAuvbsR/3AVS9d73YPhvAFLg1Qfim/ABGAgR3EPO41HX2jLwzK/x
	 WvCuAVLPY5zrj0hNrTaWicH1kGDqAHjl1OOER+Hhj5nR5MPAAuUvuYZtpPpiGLqOhgLxn
	 pfddeIw6Slcyj63Tyed4LTbJSdjEqdYUGV7ZrmNy5nh38P/d324ATyxbm4BFS0uSxJBsE
	 6LncpMzFS55UaL0zEc6yZNJZzWWGOJYmQxFOcu/4UBX/c/GB4wLzawdy4wXx3QRj+v6k1
	 iK4yzNi47zx75u/fPgq/EalmrC+Y0Mc9Cdc57UDD4nt0CvArDV8L6LvXNm5AvNnAtTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmr2+Wl4;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AA7606A332
	for <llvm@lists.linux.dev>; Sat, 19 Dec 2026 04:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1AA7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmr2+Wl4
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so1669030f8f.0
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 20:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655658; x=1798260458; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
        b=pmr2+Wl4ZOkplb/ejlH3G8gWoSyHNTzoNa3k0Qn/7JqrTp1yOqMhIlpCo2Y09A/XAE
         /jO08d94pdu2nPo106KT6eToakUMHecCQgp1qGK1SVFX4NXWwD5qilLh9Rs07m1s3bWk
         Dt9ftm2r0k0Xgp6vkP1K9Q6f0Gp0pbFG8KeBN7nXtMYcKuGatpWuguqsNcRgZhFOgPP6
         2hQBbLzhtecQ/4lZFYWWLB50s0rOHqEs0O8bSfILywtdlFpIRbWsjFRsX4jLYB3F+H10
         Qub2w3EmBAhv6b6NwLuDKd2VUPnDKfxtfV3AvI825OVp1tn9tZMS4SrSsMNscQ59oZSy
         A1EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655658; x=1798260458;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
        b=f/Pv9lVv1rG5eocZQrLSkMdjGKfGoFjX3owqmlkwzbio2dMFtIm4KKE3uz/VdnO4Wg
         4Akmol1piAKMzDrCLym6gW4W0I6thhMbF17oU4xMGLf60/OuehH7tTO0WEhJOSjxx3KE
         0HZiubNYeI1YSNuwOHtFaf/14kVuXbvASKjvyinUh8xk4wFRjFjXIZeG8SLFDHjbxiE6
         wpYHS778HCBeAoKkLEjbrghrD0rQAftdJ2xhJUYoy8bdx7zaip3ySpBPFLKh0MX+t9Mh
         wlC579zQdhFGnlUtrBxPYNKSXJ63AFK9v5ZtOxTcRJxllfjfkMTKMwAHlDsgzM9yK/2u
         A29A==
X-Forwarded-Encrypted: i=1; AL+hErF+oFg8iitc4VUI6WjWOjI/hx/KslvxXxI/gBOVyyW18qRHUn1YYiBUlecoacLlcnR7+Ps9@lists.linux.dev
X-Gm-Message-State: AB4q+uGMkiD2CEMwzoz+Mgo7rAOiIcV+RcyUHODQUIKW2dh2l70jcaw6
	J8b6zXKPhkpGo41fSxPvVMBYsWt0+c1WYCA0owS5g3baDHj1N1bV/y0T
X-Gm-Gg: AZFdTZegUYAzhhGCr5ZVY04QJmuQWzbnMLczavx1k+WWwymXBpIWlobkoPmGHtWKxEi
	aojjfW0JUQJV9CiQoQ+VdE7TWvX0v9BRE6S2ywGQ4pCZKvAZ2MzOVFITeVYO+/2b1vAISK71pEL
	jpLrL7nvodUqmgcGAyWcW/KKNP0pMo1fy+h9kPYeIDiy7AA8fyUzXxZArmcE3/Rr/Cn6zkvTYHW
	cpE6ABows9Tkp+bVwUWgfiOWGZDBjnVHASM32JXhD8Ekp2fivQWgjGxWELngNy3jL6GLF9XLOx5
	WNcj6dmYjwNJTCmNE/PtywR0kcjZ7hTXU1AaKeZyjzohboveQ32wFCgQHBcj8wih7ZqqZeNurxk
	K6/6HNaxfcWUQJG72xiEK+dh3uCevpfwPoN787PaOjRGvazh2YeTmMEUMGHIvPljAzxlv1oqDCS
	a2eKTH7ngcTMkVxiRIuKsMMy9XOPq34wb816KjcOMfMMGNnHO3C1PwhCMxBysSlv0zQgW+ITjSc
	KUXDqI45Q/eC1PIT9nquHvHBGMn/BSA+zznjCUR5mRRxG/BXQn3ygKTTKvCgMj0hwWMKs6Q1MT8
	+Jh2k5yei9HEo2kAC7P7TKCeJ+PtWCGpWuwpSZomgal9mj9GCxee
X-Received: by 2002:a5d:5f42:0:b0:4eb:ef33:8ff3 with SMTP id ffacd0b85a97d-4eee1322fdamr848705f8f.16.1797655657765;
        Fri, 18 Dec 2026 20:47:37 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee4ceb9f6sm1238612f8f.59.2026.12.18.20.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:47:37 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mark Yacoub <markyacoub@google.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Simona Vetter <simona.vetter@ffwll.ch>,
	llvm@lists.linux.dev,
	=?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple configFS attributes
Date: Sat, 19 Dec 2026 05:47:21 +0100
Message-ID: <ayYItNsuTvvbVrTa@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Mark, Louis,

On Fri, Dec 18, 2026 at 11:14:50AM -0800, Mark Yacoub wrote:
> Hi Louis,
> 
> On Fri, Dec 18, 2026 at 19:27:49 +0100 Louis Chauvet
> <louis.chauvet@bootlin.com> wrote:
> > This iteration adds a series of configfs fixes. Two or three weeks of
> > locking, RCU, mutex and refcounting work later, I am no longer sure the
> > current approach is the simplest one and I am questioning my sanity.
> >
> > Can someone take a look and tell me if there could be an easier solution?
> 
> We rely heavily on VKMS ConfigFS for Android Cuttlefish display testing, so
> we went through all 42 patches in detail. To answer your cover-letter
> question directly: yes, I think there is a much simpler model that avoids
> the RCU/kref/dev_lock tangle altogether.
> 

I agree with this diagnosis. ConfigFS and drm_device hold independent lifetimes over one shared vkms_config: ConfigFS can delete or modify entries while the device runs, and the DRM side keeps pointers into memory owned by the other lifetime. RCU, kref and dev_lock are consequences of this missing ownership rule, not independent requirements.

> Right now, the complexity comes from sharing a single mutable vkms_config
> across two different lifetimes (ConfigFS until rmdir, vs. drm_device until
> the last userspace fd closes) and storing per-device pointers (->plane,
> ->crtc, ->encoder, ->connector, config->dev) back inside vkms_config.
> Because DRM callbacks read the live config, config->lock ended up inside
> mode_config.mutex, which forced dev_lock, RCU for debugfs, three separate
> krefs, unlinked, and rcu_barrier().
> 
> If we instead snapshot on enable and push runtime updates one way:
> 
> 1. Under one ConfigFS mutex, vkms_create() copies what the running device
>    needs (status, type, a drm_edid_alloc() copy, etc.) into drmm-managed
>    DRM objects (vkms_connector, etc.). After creation, nothing on the DRM
>    side points back into vkms_config, and temporary ->plane/->crtc/
>    ->encoder pointers stay local to vkms_output_init().
> 2. Runtime-mutable attributes (status, edid, edid_enabled) update
>    vkms_config under the ConfigFS mutex, then (if enabled) take
>    dev->mode_config.mutex to copy the new value into vkms_connector, drop
>    the locks, and trigger drm_kms_helper_hotplug_event(). detect() and
>    get_modes() already run under mode_config.mutex, so they need no extra
>    locking.
> 3. Dynamic connectors use DRM's own drm_connector_get()/put() for lifetime
>    (no vkms_config_connector kref).
> 4. Teardown calls drm_dev_unplug() under the ConfigFS mutex and clears
>    config->dev = NULL. Debugfs dumps the device-owned snapshot, never the
>    live ConfigFS struct.
> 
> That leaves a single lock edge (configfs_mutex -> mode_config.mutex) that
> is never reversed, and drops dev_lock, RCU lists, all three krefs,
> unlinked, the encoder snapshot, and rcu_barrier().
>

The snapshot model does not separate the two lifetimes: it keeps two mutable copies of the same state, vkms_config and the DRM objects, synchronized through a write-through path that takes the ConfigFS mutex, then mode_config.mutex, copies the value and triggers hotplug. The DRM back-pointers into vkms_config are gone, but config->dev still points from ConfigFS into the device, rmdir still overlaps an open fd, and the cross-layer lock order remains. This significantly increases the complexity of VKMS.

I'd like us to start by laying the foundation for VKMS: separate the ConfigFS lifetime from the drm_device lifetime. The device owns its runtime state, ConfigFS only builds the configuration, and ownership is handed over once at the enable boundary.

> For splitting the next revision, a 4-part split would make review much
> faster:
>   1. Core DRM helpers (patches 04-11, with the drm_client rotation fix
>      and zpos comparator overflow fix).
>   2. Snapshot-based ConfigFS locking and teardown (replacing 01-03,
>      12-13).
>   3. Static plane and connector ConfigFS attributes (patches 15-36).
>   4. Dynamic connectors and MST PATH (patches 37, 39-42; see the race
>      note on patch 38 about dropping live encoder attach/detach).
> 
> Note that v8 changes a couple of ConfigFS behaviors we will also need to
> adapt userspace for (incremental "+XXXX"/"-*" writes to supported_formats
> and requiring edid_enabled=1 before edid takes effect).
> 
> I gave Reviewed-by on the 6 patches that look ready now (05, 06, 07, 08,
> 11, 31) and left concrete comments on each remaining patch. One disclosure:
> this review was done by static code inspection and checkpatch.pl without a
> live kernel build or KUnit boot yet. Happy to test the split series on
> Cuttlefish once the snapshot and colorspace/EDID fixes are in.
> 
> Thanks,
> Mark

Thanks,
Oarora
