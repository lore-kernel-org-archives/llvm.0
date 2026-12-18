Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621402;
	b=aWVQGTupJZwGJHIPm3YQsjRWSuYHuMHJYJ9z+xiTv1pjm9pXilXACEuGNSwyPsjJg8rd
	 96nEi6ZPY/U9lW9JgX/bDxqUdULNoGBp/p8nO8qLAK52V8L3RWyNZum4Ppy24fO4Ydj+p
	 grijG5JFB2g1TvJp0QfJc7asBzq4ZcavN61IKbp5mXj1aazEjoVOyyJ1Hb8yecJKQ8qdF
	 L/yANK3sEM5bKhqmR41LnDHHPcKgLv3V0CV2MzqEwO/KOzyu904EMVpEH4wqVcBxVgUaM
	 wijIAGUwNP7t/zSBQulSQMHr0eYFQO4E07s8DCwEASFHI4z78C2XZdZ336bAOiCKoog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
	b=zU1BpYmc3sm6dx7AcejehEJhzoWrGzBvCS3WiGNbJ62Mbq4/vCGnQN6Ld9f0xL1AthFe
	 nYJ8+NOYOR0qYMMIjrO5r6Zsv5P9515Yhvnd73M04hTmmhKEdQYKBLyQNCxMbs3gnX6Lv
	 Ly6EcjZegoryqQHH4JFtzgKDgN6LFT8mT668H9PXch7wOZW5R5WcwScW21AiZqo/ldhcW
	 0iXXkUDiC/UcWLXmR2o3CwQ5DzIMren/hytaXKsvfCd77K/kHckfY+14gL6mEjCqaQoC5
	 HVuuS3b/OqSSrH6eIcx/vLc/yILgeumHwh9mu22Qf10tEWD6KsEtoIuJ9OyYsfNCYow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DZ6VqOJP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ACC606A32F
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23ACC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DZ6VqOJP
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5366ae57896so19105951cf.3
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621401; cv=none;
        d=google.com; s=arc-20260327;
        b=gvndMWw/WIg77qR4hgpkzoEUAXS+34754A6WTdiKNLtT4NByNOn2Jr9hlg0zkt7I/C
         Wb+UOextkmECDI4InuBEvbrMf9pC7KP6C5k9RxBcMd+a5KNf4R26uMO5iI/6fTWZTUFK
         DD10pkVkJyRQbWV++P2nR+oeNLR7Bu9dXOhKxZQeuxeIbfpdwRmGUXh+owK72ReR3XCk
         VZXMYbK3lloILaJZ2A4t7QW/iuqru1zL1/L/+O9SzGaktZygGabZCHH4+exZJSSPHpgA
         yKxR7xUy8MHZxQ7xtM0W4uFC1hBPEEeRAL6AjL/5GDpFpYiZIikVB9vyFEqi527CtoY4
         9fkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        fh=Io/6NAW0TTdI69lD0l+RFoBU7ecU4FzZwAP3L2nOYNo=;
        b=LzaaMsSmBCCRD8ko/VjftklvvmGFxCPBUbCrnUB6qCPS24ssreN2/fCCJdxPfZBnlY
         G+6UNxk7QthXtZJkPimCP7Z6bZiz2d5u4kS9873letED7VfQEH567vmL2Sqr3IaN1cHq
         dacShJvOYnF3nPuogYQyjEBboCSNuDNWb7h9uZG/uH6fRmhi9lO/dKjzJ7E2/vhv3+y+
         ZSTlHuFqviXPNvblxpSOMhAPOLDLVQlwADR4IfVubEpEqzmqnxVklxj8EqJC42RW0LKi
         DZ5iHu+1aPTiQDf1FGUmXHNzijuW8BHotOhq3RrO6V/hm2XTcCcGX64mP6bP0Ewy3R67
         EvPQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621401; x=1798226201; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        b=DZ6VqOJPiucnCO7xF8LJTrIPUo7DLq+RSWQxHZuRzWRQ95PGjJWaUFjtkJMJO/xr1I
         Rx9aTb8fjpIPKswJrHAHLf1hwF7JQFFnYfchIeFgYsN7Nwb9zjJKA5eF23zuZJWIr8kG
         YSvSm9Zwry/UEhrS1jT0x+foAJpoqqD3n6hJCMT4fYed2Y3Y5Px7Wf2+QKsWoM0rU9dz
         MwMFE8S+nyMpnuZE9RRg+PYj5IwXNQF3NZjyf2IStZz9PMZW4YlRpXHw/W5LibYG4hE5
         jHry2UwKH1rwEzay5yIwwXESLn1Si6d5ND3b1YYeKttX7MxffVfyYw5gXaxl1gamDVDp
         Vidg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621401; x=1798226201;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
        b=G3tvrWJML9+aHeVWuWhdGmuMtenYiH5SSzchW8K7oU/TmadTOgmM42JdCqwX+4G+Gm
         FDhX90Scuzr7qyKxSvvXqjp2w89kxWNvIuYyRNdCkQXs/BNu5NziqjE5dY5/wIsiMnfY
         a82OU6J0pgjqXJQY+aNc6bexZ5P9SbXg/pYZncqAHUM1wbcbjoX6+aAJDvrdnJBx/UPL
         kFCHIP54R7rlFjgcgC7+zrgkwxIorJAEpH2rM3OGzVQj4Kl/rtd2xRCjVh8IyLetIkbt
         RD2kICQuNem6gx1bD8qERdeag+8mqbF8H/e8ZanX7BW7GSsHymCOPIW8Ok95t7Plb9dM
         JunA==
X-Forwarded-Encrypted: i=1; AL+hErECY5RdLHK6QhKKhvhKqgLUJxmltCgjDrLkK/OVdUImTSjXpfNL58bEr6QDOSQmK5BycvCy@lists.linux.dev
X-Gm-Message-State: AB4q+uHdzQ7LyiWvZ2t5W45xZT4UwsPF3U9GfTpuI22qJD+V/YwqqQUl
	2519fc+QJfBh8e299VFp8xT/XWrCTeDAMQoBCN1JGUXtAjQr6B10FFY/EbtUKzg2+JlVCDrvmp2
	yv5fMjOEu23u+BTmZJvPfvTCyMcAKZgkZ+b2DGn3L
X-Gm-Gg: AZFdTZdBYxCQwOucA55teBKXKgYeH7WokzW0+0I2xLFnRH8diL5j+2Ul9VBITMTXZ6C
	QXLJh81qPWKI9HWdoLFi6EVm0p7Kp6K5lWh/y3RcarX5p+G3X0Pbwr0qkuvkFqYasl9Yos1i0AH
	BnQnceCTIGjls5+nDgH7XQ9mwvekwIQFr5VKhF2QM/p3c5TVj2nLR4Uzx2iy5hcHhK4EBY4gvjJ
	SjbQCFZ/LzmMqBHKbYVAiGOlOt7zygB0u6+55vBrCaL6fILC4JK/cRuait8iq0BlCQcoU6S6fQa
	efyJMyi0Cc8+xgVcKD/8V8VQl1IEmcFHDRn4rTZiTHFeIiEIF0YJ2Zl5SNWJyM/mVXKdx9oHqZe
	JUGtiZPHSkGkdfRO79jDGkb6j+I43p7+B75Tqk7hry++N4ZHai7QT7BGc7fgJR+TOnidpik5gq8
	ZZiJJfRBLUM9I=
X-Received: by 2002:a05:622a:409:b0:560:48fb:8aa with SMTP id
 d75a77b69052e-56050a11ecemr116414731cf.23.1797621400165; Fri, 18 Dec 2026
 11:16:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:38 -0800
In-Reply-To: <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:37 -0800
X-Gm-Features: Aa3M54okMmnvOtS13-XMb_ZxiFDccPNIKJNasa8eJiB_HpduJlzySFqvFTQ4ez8
Message-ID: <CAC0gqY44dN1NmTBKPKsejR6ZHc-zCjUFQ5thYUVOMZ_-qyxZDA@mail.gmail.com>
Subject: Re: [PATCH v8 16/42] drm/vkms: Use plane folder name as plane name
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

On Fri, Dec 18, 2026 at 19:28:05 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +		ret = vkms_config_plane_set_name(plane->config, name, strlen(name));

Under the snapshot design this looks clean. If vkms_config_show() keeps
reading config->planes under RCU without config->lock, note that
vkms_config_create_plane() already appends plane_cfg via
list_add_tail_rcu() before vkms_config_plane_set_name() runs here, which
exposes the name update race noted on patch 15.

Happy to add Reviewed-by once that lifetime model is settled.

Thanks,
Mark
