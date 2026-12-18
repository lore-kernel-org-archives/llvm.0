Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621377;
	b=kRh6XCpmXodFDcVE7lKC33Eetc+id8Rn3Zj5VYBHNHlhkkRKVRixI2VLmHTRCOOyO/4+
	 r3L4YWPIiQEWjVaCevnOoOSH6u0j7H+Q97iC2F3FloroWVh+L+lMO5WJ/SPYnxlIAAnC/
	 6GZdKWdY3/7vsWWtOnrzn6Rv4oS/cqiAx4kdfE5VbLvUVyjNwyvodGdlrm7v8m0f6u+HL
	 VeQ5Yg8KOgJpCCT52R67vgE0ksBY7WWK3nHNmKd0eaB9R6n/yoWxXuHEzn5rgFymyXc09
	 uXhY7MM5k+YE7pSfEyXvuMJaa7L32s4cQfwIvBePaFGvjzIXkNL6uukf2+j6+I30sAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
	b=DfaJjUKlIM3ZPpM+Dikp9v9L5LpuK3LkpWfzoJg2qH1UfADfjtl98ei3snDXDhLtEsE+
	 NwYCEqq4Uc9NTSZ9Fhu62qAtfdhfquepW9sLvSW05yVdDcnFuJcccDPD6WxtkTkUC+O3I
	 QrH3tCBJJ+1dWuJhlNWioBpVqYtY6COSJTyaVeAjiuocSdf+l1wPVMUFnWygbAp7wNW0F
	 Uz8ydCbyNwlban0ksPHJYyiYB0iRSv3SQlCB7CUWU018/ZUf8zjn0Khy70l2cs6YS2D0d
	 x067hqzIjYglPY5hGFY7B6qbSeI7iLAWubVHs+lXi3v3M7iHfFiQDzjfEQzpuElZ/GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JqFQY8Gm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370C0606A69D
	for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 19:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370C0606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JqFQY8Gm
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9497a167a6aso113808885a.1
        for <llvm@lists.linux.dev>; Fri, 18 Dec 2026 11:16:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621376; cv=none;
        d=google.com; s=arc-20260327;
        b=khIHuTSiIX4zslv4SgqS/mJGPa2WzaMd1f295IwMUdePYt5sXPzpzi5shcuAna3gme
         CuMza0QV02Gm9fTNMjSufaBW7Ww8tQwQV3hRjnWe3VoWYvuy9L+W0TRIYBjii9qdYJOX
         H48yHP86tVquB1EEBAfDEpDAKpanWQLFjJjbeLSM690ac0H8SKENXATu0b+4H/hHVyk7
         qoaULtPuQTtLfpb+uImFfMJa8c6CoWaXsszK96apjANwJUn164zpeB6l/fZfrHD/JRfw
         21q61JXcNEpMlZVv/WqgWcC1G2q4dsXylyPRK/TBg8Q7857bgfAPgHmv7neiUbF0/hqR
         Ozqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        fh=f1LXOhxkqyPkZgjJxiVOnd5EFjBWvsQGgChlf3ey3So=;
        b=avy/WGw3R850zxCjrx/jTSD2DLd0jGxLLuqjgi6RQQMJL6FLfXAs39TIibVhgjfxcm
         IGV6gertOfuMUC/EkGvw6lRZButdPmXR/z5bLr38lYEhDbXTH+sW4dm1yOrCWJ3ID6cZ
         bH6koTGH4UckF0b5lKzjgUdwIlBJPBJ95yF8zWkH8wAn6hSBQSFoDIKSAy/5w+kUEpGe
         CZKOZPOHKfP5TyF7IbZDx1ElnPJmqIwCnkarmtXo4DyCtOtyUbszJedfhM9sbchSqLFX
         yd7E+84qw0HzyLmj2oislrnjpgis+VDdykHFL9C/ALanfPvRLLbFG7oHFPgsDp0kZW1V
         nLlA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621376; x=1798226176; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        b=JqFQY8GmU5OUlx2h+aDCBmNPqCueY0Qy3oZMzuuiHf9vJsU+BOW7LbsIMaK9dz3V1C
         GqP2SlJ+fWuW6qjXjHHv6ZB4HL6xqtHfXVpj9kYf7mziwXa7P+S4KkTsUoFYSx75RnwJ
         k0EiI5BzgPdA96a6KYydsFfkWyGvXYHwc3YR6/0erg24+qrogml8KyT7gT8opKnBSWtS
         fQ4+kNGho6bLHwuTy51nVfJ+RFU4X0PJlSuIw2aU1lGJYrzkWPPtPZuhyNCzapXD1Bej
         Z9xpHB2fCN5+2RkVz0BfXG4P6+YkvhjUlgLuo52ubLL6exwCkUOIuDJTK6cETt6S3c+e
         0bsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621376; x=1798226176;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RIqUNvienG13EUdGwrAI9YCgYoXo9Ycn6iLYqlyR73E=;
        b=ZxUvB7wVruT5jJ3UY6PsCSF0ji42TdmWl2XYRI2383NE8xek2tV8bbJNa7aCN2fd03
         MSZHqn0UrYq9sLaQIWHcG96wm3dSEiCyu+h7WnpyGTcRx8amMjP2vqL2f66kPO6owpbR
         A4FHRAiT5emxfRL6sADZLlVUoIqjSDi4cqnC7KwHmnHhqQc5qJPD0ztuPcqnUQl6zPzR
         CBiPiddPG/aobu3NeDMAGK/nR9iEoIjssjflH7yl9I/m7BrAUqazsB5KHyTCXIbCCU8M
         t7jrjFn1G86iJVWAaiIMgUySe/wvrFRwSRliYlShR4aPgKbvaIAJvSvVXgEETX4qq825
         SpUg==
X-Forwarded-Encrypted: i=1; AL+hErGPXyIT9P8Vs/wznfrww2lx2dUIQOW1AF5hD2nDeCpttVTmJa9e8cAD3IM32LNApYXoOySc@lists.linux.dev
X-Gm-Message-State: AB4q+uFj9jRy+xz5VSiEXAlKKtz6xgPNaCt0eD1OEwMAb2xKb//j+C4r
	6CTPdALdfXxJihibWIlgfSH9Jabil1mumFs/B9h1iq+oyB1boGVrdscIM21ZfvXvX1lZ5n/3y4x
	87021P/+byaswIECX9k8T6QlXl0qRmmseekZuh5GQ
X-Gm-Gg: AZFdTZemX81/oih0rTxeuHl8p17aHOyZajPYD4dReoasbdCKpub2o2xm/Urk9RHtYHW
	P15VSPZDZJFKZAmXNDi7KcZneuoYgM6oLbR8YpkRNhpv5SJiBSH+wfWGdBGBI1pJMQSbgfNVxgC
	djl8c/+1p0QsN6UeQ5nVPwMb2AcnXoxIMjgf+cBs/NDYJM6eZLDjL7BV93RLAeO31/dh9RU7QtB
	mZr77DHppJTuhejhJPs3Y9Qxl7tp4IvcA1T60nlzzeg8zMKMScseAQmsweHgW1jbQndWeUapM4m
	u18nLRZhWKgjGi7nvyqMrNkBtg9ncbrPjNbdhRnGpHSzK60a7PieSlJeUTL8VYXn6Hyfo6gTZZ2
	d3j2ASXf5/zQHAvuBWtN+PII/s7ZSd8EzHIQjf0+Ti35dUvh2T2WQCY7LrCux/JGksf6UPGo5+X
	OknKQ2zyoRrQ==
X-Received: by 2002:a05:620a:a0cb:20b0:94e:2bab:2ef4 with SMTP id
 af79cd13be357-9515a54e281mr133483585a.17.1797621375784; Fri, 18 Dec 2026
 11:16:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:15 -0800
In-Reply-To: <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-10-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:16:15 -0800
X-Gm-Features: Aa3M54q45anR-xFXRk8PF0UQg5zVhJngx3jdSOTNW2tAs9ELM4pE4glEEHH2IMg
Message-ID: <CAC0gqY7P4-n07C00NJ4V3xV2gm9svq_yJBKmtik0_0FHnBKjQQ@mail.gmail.com>
Subject: Re: [PATCH v8 10/42] list: Pass const pointer to list_count_node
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

On Fri, Dec 18, 2026 at 19:27:59 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> Subject: [PATCH v8 10/42] list: Pass const pointer to list_count_node

`list_count_nodes()` already takes `const struct list_head *head` in
linux-next, so this patch can likely be dropped when rebasing.

Nit: if you still need it on an older base, `list_count_node` in the
subject is missing an `s`.

Thanks,
Mark
