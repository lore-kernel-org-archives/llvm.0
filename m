Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621442;
	b=FHQOoy16TmQS6tgZ1X/Fkftpg/0w5wM80YNiK4UR2JFP8S34XAag7E31ufT2pBmBEOum
	 lbueO3iqUZvTE4iOhsA5L692yDEubSpmu7Xk//pjgofv69qXg12DalAeFh5H4g7LPsdiM
	 G8H0QhSsdliGUgPvKUTJmqNRB2XIc34GZ7e3pm+yVpDrE4y5EoYkgBcXiwXeGVC+FMJeY
	 vHN0GcNl7CH0diVl98DjbH8zAcYUpDyUTGz9b2iRt0GFUEovX3JO7M5lnyPTDHRzfs7LN
	 8sqhE6vBaLUwmsgho+O6rXrWCnhKnqyfv+7DJg9CDFpc7psaqdHFYJ8OLZPsDEIwumg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
	b=rTU4niQG7flb7TrYY3Sq8fVi9CbwHSIDK3f6VNjyIFNN5+pZA2PALmvuepTdWZp+Lro2
	 RDqAoFXRHw9/T8uoLJSllOipb/IFjiVsdq2mBtQkSv7IwC4zGQ7uprjExWp4AcZyzwkRP
	 XZ5OyRIpIZYb8TYv1bbGzUc9EpK/dd01Zf5hgDjTeKriPLJ9YNhG/KkgBSNXM0XMJvVlW
	 p/+gyBT+q8/+ZhQ41jMp01dx9KEhTLsZl04ZE7RI8r74LF5OzaQoj6bt/eEtt5T01ZZI1
	 YvDAgECz31slJeGd2v944uYocpr7cMSVR+n3qouhqTIc/4ubuj6czy5AVSeAbEjnnhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0k62L6B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BE3606A32D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BE3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M0k62L6B
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55f5dd35dd8so24191481cf.2
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621441; cv=none;
        d=google.com; s=arc-20260327;
        b=bpd71qujoyqPs5vqN2PNZjNR/bhYcItWOGDESNtEk5n4xY5pqCkDTVljD6HNOye5SN
         /ycMMr3Z1v9VWB0cvfjMRDxlrzQXxjFq+plKzamsAyAMZSJATJcC3hrzABtw8mK2Uk8v
         LlLP74EC761iGU+rzzRTmEtge0zgh07CqF7h/7t8N5q0a2Zi0wBBHEz595J0X4O1IGsS
         ZiEN56BlGAEr2jyae4ZJw3IomjY6UxEpsnC0mWTifzux4SsLMQVDowtDhC6ClGQ+H2jc
         u6BiQlMOljlo1VPxjoE/I/Z+pNPt259KDP018RhZOFTK8/B/wAa0YkcAKjWBUZ/h88n4
         k3zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        fh=mze2grPvHOrzEFR0XhyBC+efoKbmJC7Klg3JYSR2oCU=;
        b=qA7ON4nT4HOekR9SZ1N9WQ0tCYj8DXSuQwfcxgR/aMOXivyft+2jnOxtUHb7Rh7kuf
         /EynWr9mDAhSFICpl5NP5tJx/rRJ9YthLU8P/fALJUmaMc1h8IuVntBkJHrU+D+Qtrsf
         2TNTksuqu7rV09g/D1hl0ay19NmvXvq7Gv7v27CorPeXfLUPw516oJt/WJ4Vhkx69U1P
         xtOZ2+TN56ToplJhV28uWf++veovIXLUatiqWu0yOSjaB/PvwG25n4tpR7PQN/5Ierlk
         MHNINGy/UkON6gSvR/QD0ERbLvZaJuNEm5beDzAmWOw0YXojkBm5ddk2w3FFYjNPKIL9
         u38A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621441; x=1798226241; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        b=M0k62L6BJoPX2lgLv97X/JcoZBZ9Bn3asW3fDN2VlRThtxnD74jb0dKI1+CtebI7gD
         2LWRvzpMTnwnIpGg/5+GRJSQTO97rWAJ0reFjylFUS0JplI+Bq92heCF3dhN26gs0hJ0
         A8WP5kDkIV1AXb96MghxmRzaiObBsLG9WXXjUu/uKw8ysWUqvbFSof4F6jKQww93DU80
         mxYGD/3+XvTSOFfpPfl1llqJo5hxm9uHmsJGpWcKqTsuDJSWq9CDSeOIzCScdleGVPU9
         3Yp4H8RgtyyguA7Otex/k1CRO3iPT308xMJcCFGsCTzvZy1gEypxGOJTUmwzpDczefKU
         u8CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621441; x=1798226241;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2d5eSxbQTAr4+Ml4pqOk3dmqgPhDBk4xlV5+ZUmWa1U=;
        b=jWl9EBczIhTVGxLaZnIBRVY+DjX8K9hrO20p92sA2+iYXr9TPfFWvmYHBRSsmtiYT0
         N3OnI1AtoiDa64DAU1QIRrLiHEh1/peOSx1VfJUNUYu22Vuf97YwWYIRW6MY2ExjHXl9
         oKFRQTAMj4D5OoRLzkYkKfJRtxLy6/lBQgTtcl3yn/yvZ5knUwJ9GeVVMbHSViP0U0mu
         5s2FsE80yccFtGnprQ7877G5vzasiOdaRe1VLYh7UUdSrI79jQdl9lNR8+pxew5frVL6
         7VYtKeyy8w1psWMn5+6HDYmq0/nIShw7vw/ZqAefd5aP64HLlHniOLlgg80ezBVH9Tyv
         wE+g==
X-Forwarded-Encrypted: i=1; AL+hErFXeFbq0l9FQMe2kwe/BzVXY3mfA0EU4CHG8+EakvXM8cxtbQ+eE9MUj4HVCpcZyhJVs3lJ@lists.linux.dev
X-Gm-Message-State: AB4q+uFbfyh7CwK7xUjM2IadTRcouq/ARimjAIfxTtp+aN9QiOTa6WbJ
	eJP5TkFRHbGNtAWoKVlG1Eah5wMn5Hu6feoHyXu3HcmrwFcM8OwJwVO+mFy8MXIUk7JJGKwTouq
	rif7vnJpNF+5A5K6Ehkduvvoj2Kv0Q/z49zYjHcoF
X-Gm-Gg: AZFdTZeTfzovCIrly3dsPqgTNE4CYN21rzcoF86AOyNL59ZMUjS2s66c3jEy8f4Y2JS
	G9FspptWKtpjRIh4NQ8h61idWWCUrYEBOc3ltK6Y4e0DRgp1PNxaSfAAIQpAtbaxEkgq7KHpP8m
	LTmQCvE6RmLUAOm6p2+t6akLYNr32vexxJLWuEetuI6Zuon2CXwDw8eeWdjCYSfBny6SuVPhKsi
	BOO882lJKKOb1EUmPa4HfVAwJBgItHPqaQVS6fcdqdkFoLthVyRvAIKJTXrgU6CxiKDj10Vih/M
	o6vRArBNvnlQKXKGFtccz9bZC0sxjZuQ8mxiIQY9DxOinRL4QMAe889rU+S5YBpeA83NBgJjYnr
	dyKquPNrGKCb1T7Wiz9Q07GRVt9uCeWJNFAkUl3VrJ5YwObLZeJQxX1FyGyykvGQ8T3RDbNSbvh
	m+C4jSzTpD/A==
X-Received: by 2002:ac8:5f13:0:b0:55e:c53e:6b5f with SMTP id
 d75a77b69052e-5605d00bca7mr56817901cf.27.1797621439874; Fri, 18 Dec 2026
 11:17:19 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:19 -0800
In-Reply-To: <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-23-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:19 -0800
X-Gm-Features: Aa3M54oM9WVlF0Q2-69B76p_n-dQK-3kSkfnxhVEdy_LzbJCvablx1UWuCAPKJc
Message-ID: <CAC0gqY5w26d4-O52TYbWWagEW+hC0WaQSJ9k=ssbjTM4f8yPNg@mail.gmail.com>
Subject: Re: [PATCH v8 23/42] drm/vkms: Introduce config for plane format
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

On Fri, Dec 18, 2026 at 19:28:12 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +			show_formats(m, vkms_config_plane_get_supported_formats(plane_cfg),
> +				     vkms_config_plane_get_supported_formats_count(plane_cfg));
> ...
> +	u32 *new_ptr = krealloc_array(plane_cfg->supported_formats,
> +				      plane_cfg->supported_formats_count + 1,
> +				      sizeof(*plane_cfg->supported_formats), GFP_KERNEL);
> ...
> +void vkms_config_plane_remove_all_formats(struct vkms_config_plane *plane_cfg)
> +{
> +	plane_cfg->supported_formats_count = 0;
> +	kfree(plane_cfg->supported_formats);
> +	plane_cfg->supported_formats = NULL;
> +}

vkms_config_show() reads `supported_formats` and `supported_formats_count`
under RCU without taking config->lock, while add_format(),
add_all_formats(), and remove_all_formats() reallocate or kfree() the
array immediately under config->lock. A concurrent debugfs read can hit a
use-after-free or observe a mismatched pointer/count pair. (The snapshot
model removes this race altogether; if keeping RCU, this would need an
RCU-published immutable wrapper freed via kfree_rcu().)

Other items in this patch:
- vkms_formats[] in upstream linux-next no longer has DRM_FORMAT_RGB332 or
  DRM_FORMAT_BGR233, so the vkms_plane.c hunk fails to apply on rebase.
- In vkms_config_plane_remove_format(), adding `break;` after moving the
  last element into slot `i` avoids scanning the rest of the array.
- Please add KUnit coverage for add_format, remove_format,
  add_all_formats, remove_all_formats, duplicates, invalid fourccs, and
  empty-list validation.

Nits:
- Add `const` to vkms_config_plane_get_supported_formats_count().
- Change "too much formats" to "too many formats".
- Drop the stray "by VKMS" line in vkms_config_plane_add_all_formats()'s
  kerneldoc.

Thanks,
Mark
