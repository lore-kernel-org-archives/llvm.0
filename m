Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982865;
	b=mNkzRvXFGrc8044qdiTYgJyuxD7W3bOtu00Aa5biFXpJTphcvl9azk27tKXOuXTZo7En
	 mPQARdL1BILwbTjMkPbq22/z8xFSHiW2lOaczOLCRoxQ5Q6KGmulrOJ7gHoxZfCP5xQSi
	 ufbLWxmEQ82IpuNpaqWFp/JABvt5Q+gkkoJAkG6WXTLpq7d/ewndMyF/jG6MWkPEUhh1P
	 wYoGDTkxVqoePGZEHMbhn8u8+TNGXT5IYgEuwkSD9YjidNibvNAyNTNd5JmEYq+pKTQ4a
	 4NEZmwf0egqgLYTYIgVNXkLYtLJ9isVdIwDcpQLJNIlrpwoLkTPcxYX8kay4iCSt7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982865;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
	b=S1IYzA4f5ssQ2RAURDQ7RF0qiLuzsYHZf/ToFcnvJSstkkLWLYpMNAHdoM8XahHT2apz
	 SLkABKz8PgsW7Ho6yJzO5q8ZEp20ZM+XSVYaXDrFU9LOwlN3Erj5af8hd5eCq/VrqnJUc
	 I8ylNsqJWQyTZRrC+zb9TmM1KRB/oV+o9ofyinF1T89OqoVXQlrqIR0CPq4IIc3oKg820
	 zy+3sWTtc/R+NzYfGEnQdSqPfbi7PlVi/0JYYnADmfX1W8ncIFZLuw5Mer240qWr5SPbz
	 XE7pGVHo1WLZmJOBqFkUe7YMFa/EH9zzUt0UAJ+ueYX2hnd0A/EDRVi3Y/FseA4r9rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FKW3GxCj;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996C8606A323
	for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 20:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 996C8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=FKW3GxCj
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-67db763cec7so9742754d50.1
        for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 12:07:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982864; x=1796587664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
        b=PrIkf7UwPjXbICVjM0e9Hh/6SuQj6XrMlmbtxkUFdIKdzN/azjSJeUcV3W0zrLEyCq
         kSK2H+mj/3GYx/z0yW+2UCLDGMLIuwiVUZwoBmXgm+hk26hy5kgOJJZwcVZ1BPg8wQbE
         gERB4yVXorCs+JqcORZWIEmoAmnbQ3dEFI0bsyyxy3RsHJuf+KZSekLfY2/ABNDlqT8Q
         JjqGRY+VwtkRy508kC83ADnM5LrpF8dHaaPO1Lc5LO8hhx76ksMxLKcZNF2nsXx4Fuoh
         yMv/OqLKRsVXFdrPkvsKJRZ+N+GNSQOiVesbcrDuFyiHbNrgyXvyQyBhCwcMa1Laivmq
         xHzA==
X-Forwarded-Encrypted: i=1; AL+hErG8JnWlFx6ZE8WrMeH5QZAn6uYWdCfLlsQeiRwj2J1aie8UUW8iJnrZ/8juP0xmwXIaOp3T@lists.linux.dev
X-Gm-Message-State: APuU4Z+Am/ZBYYUeX0BeRApGPfU2h8CdKlvGMPgeFKhhcN/cqNlqUU5a
	5JghHWEJLs21/eV1/B05RfVvNWI5nLlvQ7XcUJtgoDRyBrDl8QLuJaCaS//uWDF1JhzN4eZf/CO
	MOUeZ2fDJwqdtR4DuZT85lWDWfFmFIMq0IGk+qP/CCaX73kCYbxy1PAv/drHcooK8Y5WY3ZObI9
	rzoBiSIxTT3ngnn1hk4Qd/wOCWFNOYdCdc8Mx9St5Q533FeScW7Ih9e+raClCTZ71Bg3pOmqxVt
	lKODHLiYf/phZ8=
X-Gm-Gg: AZFdTZda6AIWEAQXFHJIGUPPjxZi5IafbIBrPP2Yacq3MM2uTUg3z0qV1vq0LTF75/N
	INAR3FqpPr0dOxMkxYkpwljIVNPe2Zuo09UKUF2AYlt1pYbbRImidtKOP4Fdyt2BGfaK1HXKlM1
	e0Ei7nwL88Bm+olWeA4H69VqhYDELzdcXpkbwXrSWD3WDuKf4NkJx+np1q1y75TUZCL3P7/HuGv
	9/u+YHamK8FObxEvVTpkKAgv/GS3wm2yp2UfFd3KVK+spI+eQBO2JNF589TF1oFtGv3jAMr6N0m
	hBSnqq/E8XLGPMaMUnzwosvCcR+dMZKH740xEEFfL88pKGriQmMqyO42lRLWMNcnXhllQiH6gLy
	Olz+BON+LWJWGEdmZWn0ejD2PNPdccveWA57n6LeScj1KrO3G96OgeUkgNONzwot0gHbsupfhHd
	2bkVzgQCy+lQ6tbge0uEpvJ414IZBqDZjjFCwD/lYmjw==
X-Received: by 2002:a05:690e:1383:b0:67c:b4e:315b with SMTP id 956f58d0204a3-67df44532e1mr13958588d50.56.1795982863479;
        Sun, 29 Nov 2026 12:07:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-67df339b1eesm222241d50.38.2026.11.29.12.07.42
        for <llvm@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:07:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so1455043185a.1
        for <llvm@lists.linux.dev>; Sun, 29 Nov 2026 12:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1795982862; x=1796587662; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xcAS6h5Tl6/bPcZSSIATc/1ITXeHulEurSlpw6h/SQA=;
        b=FKW3GxCj64Bl56w4VkWZk5GcxGvJjDKNj/vVP1vUeRq/liKbdjD8vPmngAJ8QmETpF
         rzOELARFq4kkBanJQAGa9nmwYkgpcw16ibLibR9YNk5wyx/+MfwX4z/hc2voMmGzwKRq
         jT72LHk19tM2tR+xYtE45JxfnuLSBWEQyGO68=
X-Forwarded-Encrypted: i=1; AL+hErGTKNZYmo28h88LfD7B7uxvU3ooWW7XPDjmQ1hTIhlUEDy7La/UzGkU43GXDEVLLT7kYY/7@lists.linux.dev
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id af79cd13be357-949ba823b7bmr5709347185a.3.1795982861908;
        Sun, 29 Nov 2026 12:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:949:a71b:ec68 with SMTP id af79cd13be357-949ba823b7bmr5709342985a.3.1795982861489;
        Sun, 29 Nov 2026 12:07:41 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921366d853esm268734026d6.27.2026.11.29.12.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:07:40 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	llvm@lists.linux.dev
Subject: Re: [PATCH wireless-next v2 0/7] wifi: brcmsmac: embed fixed-size allocations in brcms_c_info
Date: Sun, 29 Nov 2026 21:07:36 +0100
Message-ID: <20261129200736.327846-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124215040.1261999-1-rosenp@gmail.com>
References: <20261124215040.1261999-1-rosenp@gmail.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 24 Nov 2026 13:50:33 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Changes in v2:
> - Patch 6: remove the redundant core pointer and use corestate
>   directly (Arend).
> - Collect Arend's Acked-by on patches 1-7.
> - Link to v1: https://lore.kernel.org/linux-wireless/20261111042554.232998-1-rosenp@gmail.com/

All looks good to me. Thanks for the additional core cleanup in patch 6;
that addresses my only comment on v1. The Acked-by tags stand as before.

Regards,
Arend
