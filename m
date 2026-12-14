Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287344;
	b=E3SDVG0xaTPrDRrdVjO4UuFZ969LbPFeMyc4MPGjtJtEX1StqfH8tU3fSuZ+ALN0brb/
	 T6qAcYXMqxlpbOXKC58xPzEiVQcgxsw1zJ2FH0D2iZ27717OalceKm1g4HYB/3mh+jbUq
	 G4S8s8ww3eePSkGHEUq2uSqCMTcqEjbZVARUXqC9eU+SC2jr+FxasOWFRiSdmMz97NR0s
	 qP+pzYuB+i4zSbMbTbY1aH7O0owN7PWzQ7f0fjkPSjiw/IESJYp1eA6AIYg+dxfjDpUXc
	 zRXpHrSEKuv14jHyPwb3BN8Jo+XbPYAOWsEYlZzMf+JRv0KATE3a4A4taUdLYyX+cpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
	b=C0IUxfOPDO5kk9kqMBvhCVBetcc+iFe7qhm6enMTMq8WJvNkO4Tjgy+ftEurctZKAIl+
	 Svf/aAsOeqUK93SiI9Je0qFg+Fazwl6n6w/tkrNOWrPTaV4N8c7hPOiuWDNmCzyqqQsnC
	 ZruwhfJiAlD21UofWkSXb+JfkdGWm5y38XGtLj2mijKLq+fqk5gGLZk0K/tnpdJ42Ltzy
	 9VJgFGWGjH3RZng7P55LIpdQpz1aryMcF2jueyfXyqcQjNOnHRYPrgLsJKoKx9teMlH3n
	 hz5YILu7WAepM15z+TfTMMPkO8O4FH9HZ4vzYlHtQCbXGh5m4/0tk8fPvgElOJF9lrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VYepecaj;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E5B606A31D
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VYepecaj
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8628955a085so6956a34.3
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287343; x=1797892143; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
        b=VYepecajIRxOqhlqVu0m8WIURNEdaj4Ha+ZNdAcTc5ezsJKvkJyrw3lIyAjnLOWbfv
         bj75AkIIMk4OeDfRhjiNcxjv6GsuA3qtRDhG9BlU1jVFzN44SbnstzM2yi08A2ZD3Uvt
         RaRPpDK1263oLIL1KijEKMJugMteGMrC21kv/uWgvA+kLT2S8Bd63HyvYFCXPVvBXecj
         St3/BDXN3CAZ7z74rxE9+8iTZufJxnPjuFSrqeMV/DkNb3rgnk5e7PooyIOhDmFfhDdF
         WffnCOvrWgcJ3Z3EwlRTY3ZbKeEqPIRmyITp03lntRX1iYErCHfXzV6XD76T9PiiQFqE
         EtKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287343; x=1797892143;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oylYQk4d8oPcZ/1ZWQR7gRL8ytD/j0I3u0nfsoPh/j0=;
        b=ptO+GVj5NloeGMazEQrE7XtWOgEktsmFPRzuAq1S213MLhtAwYRV/mrsIlsz8hmQVq
         Z+aG+gzONCSm0PzWy2/Ep2ODM4HspsochW0KORN8bdFWerEnbYlZzaSppbwGcXzNz6Hy
         ko4KRlNXl6YJPYsaFoOvThpzONIAT4wXdxlJuHIueqRGDnWZpMaP5om7ua2C83YqtBnA
         AhEo63Kg2repk6Rx8jzqVH9JbHeK92X29knDsZ9vhlPhznxygve9XBtMyAR8H/zfk0Ge
         GMdIDPpEMBsXs4s8eDPy1+VHs+lOV8ZyNGyxmQSxOSJe9OUEn7wCMD6vsg0eFkl1masM
         vr4w==
X-Forwarded-Encrypted: i=1; AL+hErH321HcBsllFcekmRzPDQ/+kgHyRnftKQCyzsb3Z7eKaKaY4TH+HKB8mCRbYKgH9LRG/B+x@lists.linux.dev
X-Gm-Message-State: APuU4Z9CZN08CygFqRnM7G8jLuu4IMQp3lyuN+pfvHkrCQmuEzryzUGs
	ez95Sl9K0LZGC9E3nXd8zFNzDjzkyaqMRp6r8a86lzxfIv0f18WZYW2Cy5KN20HknAok3cn3497
	s2g==
X-Received: from otjr2-n1.prod.google.com ([2002:a05:6830:a202:10b0:822:27c6:efa8])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:b14:b0:864:3d56:9f4c
 with SMTP id 46e09a7af769-8657412d140mr281823a34.1.1797287343120; Mon, 14 Dec
 2026 14:29:03 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:00 +0000
In-Reply-To: <20261125210038.1277960-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125210038.1277960-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222900.2478372-1-elkin@google.com>
Subject: Re: [PATCH wireless 0/3] wifi: mwifiex: fix UAF and ext scan TLV
 bounds checks
From: Elkin Cruz <elkin@google.com>
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>, Johannes Berg <johannes@sipsolutions.net>, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Brian, Francesco, Johannes,

Friendly ping on this 3-patch series from two weeks ago in case it
slipped off the radar. Please let me know if any changes or a rebase
are needed.

Thanks,
Elkin
