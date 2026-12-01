Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112226;
	b=lErLnFFnIzF2sexuHtZ/81Ue4OH90WzKqOKhNu6Pk2zk6VIaf/HNL6wLDJ5kgQojf3R4
	 dWrmlZu3yIgm107oTA+Sk233iGoCCwaS0DItas1GMvYMQhA+VgX8B+L/6VxESumEkdcQl
	 I43fKjBx/ajghEX2J6MntQ1GrqD4rGvaqT7t72Pl0YfvsPtyY5pUhrKQf63Yh/3XNyNng
	 U63czrBtT6z8O1kHbG5d5k6OtG62F9Dylyt6QAzEPWSsOZieiNTO8zjjkBNUvSVDf7wXW
	 pVcgmD6FKRN8wTgYpcxkaknK9Fl0VTfQim35RMpPp1fZUBpIT+/ydf+1V3lLmpv7mXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
	b=5AHFRY8XFRIhM9KWGyYjp6eYNjAKVZW9VXq1JZLsYEE3rA/MhfsHGJ5ym4UfmHUjJOWd
	 z1RZnQCivG9aFdVW5fDnbO2UjEUumTmMK6TZoVycGcqp56dG6dWKwF0KUYWo5+XymdDmT
	 TCW7EOo6XAqIZetr9Zz6xETB040A0didpGkY9DQ27sMiaut4Iw6Ty5MMA9GT4jCxWFBWR
	 LeAwcP13jdN3yO7YW9YO+HG7ODiQXj9gpiW4eD+ZFg9aeCGlFpYhkMotfMG1SeCTlxd37
	 s3xHfFunpYxD03rcbbbr9JZGIC05QdR4It7ND+OXYkkXsW1VNpLXhDx1LaYmxB+MmFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyUo5hzp;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7600606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 08:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7600606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyUo5hzp
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1414517266b.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796112224; x=1796717024; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
        b=JyUo5hzpM4tDGWrmlYBqB89uKfoOB+26X5gHbLHZhWAEGac67ISQqBq6ep+9dGSEHH
         PnOj6brsFWgkEKSAn8dHUiJ8WxRGrSAjNRgPOkjboThOEmvjxRtvJvfG6b9BzVRVlKAP
         6z3bG673SN2icIGnw7uuKF3klD8M4QiKDDtgpKRRswa6/dWSur023WMeR01FCuK71B2r
         J2dITZsasAf2q6RUB5hBV5wVpN4K1LwYnrIQhF4Cr4yEbs9qu8KTzuzz2LBdz6x/78x4
         IFdQLcOWDABqSiBrdS/gqcV/zdTXzaDQkX8IzHeF1D7r1J/kz8+Z2lsFPwcRdlXuSWt+
         0PdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796112224; x=1796717024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTPgVGbyo65+k6QhiJRqwcHoQS2PVit2yLd9+GxEbEY=;
        b=ivOjN8mqpK5mGUiVN2ltehIJkXwkSf2BmzxbLIQrgUUdnnbrnlai7GKCraUDBpaTBr
         rGzzm+nt7VKGWWUWUrRazNmfH1tTVQnjR7iGzNFUOyN++8oDbRGruzE1llt8aQEhRECA
         QhTJE2pKKPYxFBBeKVyOeAyTtT7P1TLCvpzLm0UVMk2AFtzSKOQg/FC2aBILoa4qgspI
         X6eTK5RhKfE060CvTceU2s9ETWC7urSqmGd24SKUOTmH0YImRg9d94E8o2eNr5qLBWHw
         y7fjODt+OUY6xC6kYyu6ImxLPdLnqpnZandLtP1tnVBrPf0Ff34DCSQygUnz4cfpiWvW
         CQww==
X-Forwarded-Encrypted: i=1; AL+hErE6LgQuWxdB9iS5xm3O4XCH9j3XtEF0fqXoiDXCpMjfW6h42iJ4eXNL7jN7gPJjVO8V72Is@lists.linux.dev
X-Gm-Message-State: APuU4Z/s0A8mhMggE07DfltchKSN52VrjYdmShmMG1auMgPxaWPrKWlE
	KwgX+C2rFBnZeGfgj3NubNZ6lAqj8W35PZ/a6doO2Turlclydvw3d/Jl
X-Gm-Gg: AZFdTZf4SpYYbdVcHr2r/x/l+mlE0vu8TITNXdSzJJvKGyPRcAPEJHppW9x+U7Cqy9D
	aV9PxhV4VQpHl97Cz87tfdOw2JWNviOhftq5RYtOTT2ylumb4cQS5kj01x++LrkNYcFgeW9Xq5n
	ysEIwk6tQA3UsoaI4rmSrjKfhEn3xtHKO9bDZhWrG86V7jyW95ecLQkTDeu3xZqeUJMwRuo6Re2
	c0irMMWYqHilSpDlfG7oRPpTC2wL5phxGuTb5VXiUg8dG8nTy+HKVq+dDDS5n8Lmj9TljpGKGW8
	IYkCgqjj16l2gGPZcuU5Wt+c2dblMPOSF/feHIVloS4EQsFkAq3OG2oBiCgStRRy2xB5DA4GxkD
	jUrXILAQlfHJTCCj6MXAz62YmRG76xw+e6fRvk54I0COh5gGZKIcSmPhu/u0bEzbwENXPRBnB8F
	VirnsaV2sK2idw13SyoqQF+mGykRmFFVfPnkomfUvXVAFxcbNtqt+uXlYkIOpJjhDSd4dazHAXI
	ikihq5OBvhrMtjtgEt4nm5JYREtY6rrDD1g/Worrdd7HMnQ05HS1bi80/SEbW6EC+ofHq8ZQ5Tn
	GmYTwSwvErBTwMMUPIbHfHPu39ocIBKoyT5y
X-Received: by 2002:a17:907:9283:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c51b3bf1f93mr1531402266b.39.1796112224076;
        Tue, 01 Dec 2026 00:03:44 -0800 (PST)
Received: from [10.38.18.54] ([213.255.186.37])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae688f8sm1264613166b.25.2026.12.01.00.03.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:03:43 -0800 (PST)
Message-ID: <91a23265-b2ae-4ed0-9593-d31d19a62b72@gmail.com>
Date: Tue, 1 Dec 2026 10:03:42 +0200
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in
 watchdog_ops
To: Ian Rogers <irogers@google.com>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
 Lee Jones <lee@kernel.org>
References: <20261130225410.98349-1-irogers@google.com>
 <20261130225410.98349-3-irogers@google.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261130225410.98349-3-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 00:54, Ian Rogers wrote:
> watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
> watchdog driver module from being unloaded while /dev/watchdog is open,
> and watchdog_release() calls module_put(wdd->ops->owner). Because
> try_module_get(NULL) succeeds without incrementing any module reference
> count, omitting .owner = THIS_MODULE allows the module to be unloaded
> while the watchdog character device is open.
> 
> Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>

Thanks a lot!

This made me wonder, would it be possible to do some macro-magic so the 
.owner was automatically set upon driver registration to wdg-core, when 
driver is built as a module?

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
