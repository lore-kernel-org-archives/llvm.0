Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621325;
	b=BAtHT4zIDEo9RpaeZvbqInBi81KKZI2/eGRat7P42QSLhzW5kXRaRy0uMIC1712Gu6pv
	 pjBg/+6oqJYxel5y24Nn4cgnyW6Ydh9+B6EqNGMHcrNaHaTeh5BJ46rrlrKrXbeyvna6f
	 Te4yBXJo0G90S869J/0NRYhUF3I04OtlPJC0c/yAHAkOelivWCYvlRbZJE+I3iwOZp/vI
	 wqFdX4YG1/kCfuGVQTgl0rXJfAKQLS7oaxoWUqyTkqTxIfOJJ1UE7kJkegnv3oUdyAXWT
	 dUbWN+4x0cV7Ze9tWi2BdQrTGZ3H8Ipi8POmhMA8Oep3BhZOBnsnJ34l7zr8pFc3VxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
	b=gNG4pq0Ju9/Kk1ShmniZFL/m/dBNNT6Vx22lS1axmyuQQH9SixhWHL0IAGztWCq6A9qN
	 Wwe8afZlGcsIuaXV+RNZu7kLfy1dIDDDxFPHjfEB0ZZJKOUn3ZKlQDtVAYxS22x/8vtHN
	 TXXxWj7OWuLrJUzKAC/0m4HUoXo9Uuraq8oN5cef16XnT6covXZGVakqFNWpXLFNcIIG9
	 +zWcR1fA3jnwsgNklOM6A/KhM2McYWNaWErgqHHlwSvOloam7F8NYf0N47YvdJeyqBd8s
	 itZUXB64AXRzlWwt4sjj4y6pvHJG1+MPyUF9G7HwitGWSqMudumOsoz4kvAugO5Bo3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fI0+eicN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEF2606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEF2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fI0+eicN
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-930c0f9c1b1so305904685a.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621324; cv=none;
        d=google.com; s=arc-20260327;
        b=JDxjCcSL9SlLZ7z3UVW5vbCpQ2TnVvRyHACNEAE6itf++u1lE2gHSVbZ8ubQ1j0Fx5
         6JCTvNNxfgfMOWq9SRKNTxGuK4vWsToHlpmAQ4w+MhnKY0XrWS9vumYcnaNTrXwVDnav
         EgA1/WcnCo903j3TPRh1rgrK0sCoR8//lQ9t3pBGo1IjHQ0NGxfSbp7PMoilzFNyPZGe
         ky16Xa0D9BAiclBcbJYRyq3mXhJytKIQzh2JSwlWIKUXr7cR5LrLHbKmxrXrQIvJGEkP
         l5rxVBMiXUDdWaqNqh8J3IQ5neeGfWDFQnPqz3yeQr9D+lTjp0qvhnDQBMgSdn/LVowq
         6YRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        fh=bhTxH/UL4CTxvosLyGkTmAIqXWEtu1SuXMGl1JnGMRE=;
        b=IfK1AIR0Fnqeiq2xgjwkTpPf49CQcxyzj8nKq5EslMb/uRvXFzmZjuFwY5/B7fl7/W
         WXcAHgENf370JlWeUrZviJcXmFMFnIWHlVNJV4KwQOQiWa4AMdYRKcrfuTG71GWr/lRI
         fZnxRcxZ1ir9Gcp1RpNxbyTHkOo2ciTXFXtOzLckgTSKfj8XTiBzjyxsGornz6Ao8kFN
         H7UfBIb+1K1EbmlG06L/Z9TSllZAraBfpq0jEgycfCqMm+TIwxcg6X5fZpV/TNmDb8jj
         NbZZqWukdz7pV4eklhkkIbGmU2uKDWydRvcEAETD9YyBccK8+S37FHnopPPChSlaPGsA
         pGWA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621324; x=1798226124; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        b=fI0+eicNqNlQ2mVHTgmznMSYARBIvWeMHf2jdJDc6ZZbqHX8bNGfVUBeLNN3bkaoQZ
         VeNwqE8HxUVEwOJAKGsBu9kT+5+l8b+w0UCV+839oMWxIAvPnRbtfyEVNv9xs9lLBoT7
         tvW61tPshDN3KsHJ9fPc4prJADG14Xz0kTbtgXBEGcrBP1NsDFRDq5iZ04O+FPIHVfdu
         966y2P+7bmzFaz34iwUhBT6C1axZf8CB6gSgIMH+ouEm2j43nSqBy8gKo49itqcSurMP
         FtS70oT008LZvtBdsQabBnrIDvwcf6nmkMyfvA3j8sJTjlqrNZUq4cSZOJtL0eimVa+j
         cdDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621324; x=1798226124;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
        b=H2nTU2gGJ19UkUJErsI9ReAP5/O2uDHiMUucaWaKAJViFwiQ0rLAeUule05fmEJCS3
         XBUZJLgoz8/B3oH4oDnONZCgEjf7hQWygqyHjqsFJfk7h0chD8vNzF+zr0KCnNJFN1Me
         pkcm8WS3NVg6EL+0jVLrNoRxDyoxKS3AYiJHR8dPsb/EchGQ0FmYyllTbnjaWe24P90x
         oTHJrJNiLKiX9Udc3GWHdcamQVXpKO9lh4aVpn9BYY+1I+qR7f4Xz7G00+AWIK/gI66Z
         CRbMhrRmgN0rfvMV03A5Efg6miXHMzPpjAQC9CQHtSwDBiBHCW6BfphwxKHqlKVCU83K
         vKUg==
X-Forwarded-Encrypted: i=1; AL+hErGX+fyGoSfh1wXJ2kwmZgwAaIT9f9QazbydoSLjfRiXAru4aKv5kcDgUM03YI8pYqeETmvk@lists.linux.dev
X-Gm-Message-State: AB4q+uHsV8IwqgJSndDFE7kpjaQqiF9Xz2iEys6uMev5T4VAXpmEL2Xz
	N0BNYTVV9la23setYBxUaMs3nrpaC71LfES9J2tQYWSNoFzLVWaA8wSbGjDUh597ktskPUI5IiG
	cYR7eYv4ImRO25Gw24ryKuVEJ5w74bDnlpPFCD381
X-Gm-Gg: AZFdTZd8/vytjTJ66fh7hPP/2irV25Pzd1krzhpZaMc8fnGQSx/hR2v1vyEw646q6LW
	4PKJSwcFD1cNT/QNlHwWUrQOvGp9ijNiNRXv84Iqnwce3S4iGhENqgtA1LSTyJQS7UHJ000NXta
	dv0A78tp6/arNX7/F1fUACAPtFfK8rN4FdXmQwro/mjPG6CSmgxnGKqv/g+WnK/w8kcJeSaRqps
	rUCemaqubjYTr8nMuFXf/vIrqcccycH1z7oxL4WPVHT/hh2tAGnCNdGHBRop8n33ksfHE/EwEAw
	IPZctbf1Yo4o/82VHFIA0Xd8q8qdN/UWR6S9lNTyNrhgTLyKtyMOngikTOTOupOJqfn02HNyrB1
	8Y3OmaelwGnyq9rlAqWmTwAKWfkcGcmsuXGmORnaEpuDS4w+/yKCtaw3lYZ+mfBa0UjlmnJ3kdh
	SegPdp6Kk+RFOWa75nxNsb8pbQarWYhyLh
X-Received: by 2002:a05:620a:a8d5:20b0:94a:a844:6481 with SMTP id
 af79cd13be357-94f11d04effmr932818785a.26.1797621323023; Fri, 18 Dec 2026
 11:15:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:15:22 -0800
X-Gm-Features: Aa3M54oftJkTs53t1PSSRqK1dvXJ4k_wH4NuzqY_7-Z_vGzzyglNtnw_1W5RMDY
Message-ID: <CAC0gqY4UNqJGVV72pfDRLvBBMG0KmGGhpQter0KeB_aXdLWM9A@mail.gmail.com>
Subject: Re: [PATCH v8 03/42] drm/vkms: Protect configurations lists under RCU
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

On Fri, Dec 18, 2026 at 19:27:52 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> -		if (connector_cfg->connector == vkms_connector)
> -			status = vkms_config_connector_get_status(connector_cfg);
> +		if (connector_cfg->connector == vkms_connector) {
> +			scoped_guard(mutex, &vkmsdev->config->lock)
> +				status = vkms_config_connector_get_status(connector_cfg);
> +		}
>  	}

vkms_config_for_each_connector() is now list_for_each_entry_rcu(), so
walking it here without rcu_read_lock() or config->lock held will trigger
RCU list lockdep warnings across patches 03-27 until patch 28 removes this
loop. Also note that taking a mutex inside an RCU read-side section is not
allowed if we wrapped the loop in rcu_read_lock().

>  	vkms_destroy(default_config);
>  	vkms_config_destroy(default_config);
> +	rcu_barrier();
>  }

vkms_exit() still returns early on `if (!default_config) return;` above
this, so with create_default_dev=0 any queued call_rcu() callbacks from
ConfigFS (added in patches 15 and 35) can run after module unload.

Beyond that, RCU on the list heads only protects list membership, not the
strings and dynamically reallocated arrays added inside each item in
patches 15 and 23. Switching to the snapshot-at-enable model lets us drop
all of the RCU list handling and rcu_barrier() completely.

Thanks,
Mark
