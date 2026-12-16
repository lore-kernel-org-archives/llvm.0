Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443640;
	b=u6c+4gSh4X2/xRHBChzG/sAa57VxxQHScCdEd2zSzhFQ2QRGQPGkXKRL6U9OlSGQ7brm
	 xa7L/U2twVLfmhX+sgVTYFfRDujJ2rX0qw1MsuwZH/gxzlSXxpA4+Tcy1HZy/RFlKklUb
	 wWyuBVABfR6puh+dRQDfwpZ9wVn/CG1oJbr0RtqLDhAVmzgWHlXG1OAku9KxcK6kJCXnP
	 2Qn+ZwRibBy/M6BnfAeVCqLz8xIuenk/ksO1E93gN3AJApI04PGFuOZ0QIgNBRPSBzu0d
	 CtDlBSYo9rnQ5y0GPThkowpIxk491MP+PFiNmOoMG8hNWK5weq26+4I/oqEpL+btQaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
	b=zYW8iut7OHgoMCWfWGsPkfa21yxB8P54csnyAgKRNRVBssCgrjzJ8uLyucCgXAWfEHWi
	 Iz2ScuxKDA/HCJJ1xKgx7xTqfDAbnHvYL/bk2FoG4oa1jshQmPxWMyA1evLDcxAcNwJCs
	 rY90CzZK1SV0A2yN0pNHLrKoWcWJKw7dYaJ+hjBMbM8lG1p7vbDi0jcRFo9bpqJFFxY3X
	 QT1ohfvPVU/OrLEUSBwAsgGq23Ic1YEdzGFDl/JbYcZGToJlwTJbhjbbgh0ufSGu3rcHx
	 qxJpv2YXcoxywqCoXqWopaEFu8/0xjr0sqqMD/NpwKmMlLmv2x/38WJ8rb9ySvyDpBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPgTjVcq;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CD0606A32C
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CD0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPgTjVcq
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2578088eec.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:53:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443639; x=1798048439; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=FPgTjVcq41vThkaRXTizOBLj3uhdc7parCUmpr/GVSaOo7aPCOKCm4by0TWLnE4d3w
         4QOFU5dONmRN+96Pit50xqfUNBO5mlJLZfFGRZJ7Skn8/12Ob68EdE8ffySvoDkg33Cd
         7f0q98s35+MWh1Rx/q5sjycM0gJbsi38dw1ywKyOWAd3cBwmJroSDPNuJFh05axBWs5o
         OpTaVPZwUZPrncsOxMCYGEaCyiwoboJKM5Y0aSyfr2H3nnQTc81EkDbzXr0z/1BmgwZr
         EXpb3BwZjml2ZaiE4YIE880FE1zU0qNAvOA52r2J7//q9UBezfULrBLp9SYmjq2e3ayG
         Tg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443639; x=1798048439;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8GdWY0m5hssNyfbMlqaUia66C/tS67JOsdflXz+Blg=;
        b=k+LrBbYLB9uEB2JFbPeyny0DeJvv+/JQpxI39XufWHJyVVbZUIelibHoQTt12p92e7
         VJbyHacv+CXtUAN7ICHzf7hhsqvU0ZwW7pDwX/9pU12Je40K6e+xdBoQdNZjicl/TDG8
         C0F2evFMFso1lk23+5j0MV3QIpz6oiG4X5MciaSihK/myIwPxDT/sKVOmp+p8ynD4sE1
         Ti7myLqftGU57aj2RzYWwvF8FNLhhds866Vj0ZtecwMr6oHN8aRVfAF7Ovy+sFeeMo8D
         ATOayTJhqBk+NPDJSAPDQ0oP4tuQu6HPEYg/jvhomO/skfPKyaMe7K9poixuuhlty742
         MOlQ==
X-Forwarded-Encrypted: i=1; AL+hErEVAc7SWsaQnkqLN6zhfHq23HmLR9dsyEqf8/gKmDk5BvwnyzLiS4EhbgS+kwyI0zqnn3HW@lists.linux.dev
X-Gm-Message-State: AB4q+uHuy2ri5nSooPS+EAqQaDul1s2HDic1RVkHNIaJZ06O9xduO9MI
	7FVj3DdOnQ3t9krdrTo6c8D5bKKoE0Z+bvR/6+u4rQhUSWtdzgtEDBclgzw61HKCS/RnTjB3PIU
	rRA==
X-Received: from dyfi11.prod.google.com ([2002:a05:7300:238b:b0:38a:1dc9:156b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2201:b0:38a:4b1b:1b3
 with SMTP id 5a478bee46e88-38a542fb013mr5353471eec.20.1797443638437; Wed, 16
 Dec 2026 09:53:58 -0800 (PST)
Date: Wed, 16 Dec 2026 17:53:56 +0000
In-Reply-To: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <179742626857.3133.14554490153873412559@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216175356.96733-1-elkin@google.com>
Subject: Re: [PATCH] can: virtio: clear vqs[] on error in virtio_can_find_vqs()
From: Elkin Cruz <elkin@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>, 
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>, Marc Kleine-Budde <mkl@pengutronix.de>, 
	Vincent Mailhol <mailhol@kernel.org>, virtualization@lists.linux.dev, 
	linux-can@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, kuba@kernel.org, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-16, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] This patch stops the crash but leaves the device un-reset on
>   unbind after a failed resume.

Good catch Sashiko+Claude.

Sending a v2.

Thanks,
Elkin

pw-bot: cr
