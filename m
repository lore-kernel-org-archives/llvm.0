Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186849;
	b=PUiIaECL69M1YtyLFpXMScwil6+5stebc4XSK7k3hnGwEbCZfAAotDQ+j7wRL/zcYVmi
	 gTBIUrft/qnnt3TYDyWlYdwkHh5DqxlqOmnnxXTS9Xf27jOO4VirxCK71YwY3WVZUF37Q
	 wg3eCGpSO3OTM09c30zwiw8XAMPE8y978Em8HWlM46RY6bU93c4Qoqeph5wnLYtswmfrJ
	 7+ZNQr3nFUU+I9bR2ANReGU00c4gfDqy7XaNs2k6o31lGZOvZmvSD984sk/0uh1ztoS76
	 m6y7/lcIn0kFRY3s+5BPJ2zoVH9AK4Tz285r+lDv4L7HvJbV9Mju/Vt07RaOgupHXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
	b=U1aDBbNuPWEoWg2StaeZAXCImRuUCwHUUtBjTXB3dmClPnktqr2w0Db/Hy4k2bo8KL2i
	 +elFNZ4/ceNDanyuGnaPS5RUnjzAX2inzuWc743N26Feb2nVHsSx2euvP50mjT+YbG/4b
	 7c6JbhqxrirfrcXg286m3aaWRyDgWMOgW9wAnxosXeFcHrtF6Yae0qYqSyCaxU99yY8A+
	 qesAFaf5Btwj+q8RDET78caJ2SnIXbH1mi6XLRWiTfVzcmT5OFUruJgg2eMiSyszs1zC8
	 gIXYt0KXmYjcdXXKtQbp7XbfLWJ0MTZdiOIdoZi9YUOKh8WcCdE3+0FXPWj5cYmppDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mLaNJsRI;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72BE606A322
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 04:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jenhaochen.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mLaNJsRI
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so2255086a12.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 20:47:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796186848; x=1796791648; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
        b=mLaNJsRIJw4sz71jlG0IRoZQ+TByYLNFcwtnkw2fTAIWnyGG/Z1a3AvT/NgnXlBph1
         NWpQsAU1jwDg6awqLHqUO6te744lyKKlvQvyHIXl2B/zFOsOhY6fWOCYB3fQYHYCW+sY
         Pw+xkDaX2BmLnOh4y1Bog8XOwm/3doq1OArxO4O4s9BGjPcbDSath07Bmnzzar8sxlXy
         EQ65Ri6R0rvEBQeS7vpzZZ9o9pcmiPkXO9CMpjQ5fDXSEtA1MxlOJXUuhVNt2Dx6lohj
         GbKTVZ3fprQjpZpsU8k7p/zX3wnycnAuR4vVITBRfaMvcTGpzLJoD2pPVhijmxbPRLR1
         vCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186848; x=1796791648;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjzdWDOTPz/3PM8P15M+06u0utscNJ3eD/1A5lg2I2Q=;
        b=e2TGwVkRaYXPkwynjzE8F1gklQxgM5Q7dTha5nYMGFtZbZKkKvZ7AFd9yf5nfeaqQq
         g+7OXnRqaAzqAsZJseFoEcHqkavuqZczkWLtAYMXkSGcuh0OanJCJPPmJOgYYBdp5evf
         uvMfoNwDVJd2SK2kcB2hjoNTW2tmNms1VSGhlO4xdev3fRmidLgW53BQMWZQaU6f/8Se
         uzdfqJszEPpasshpH64D+MVeJ4XSm3hWBXN1suAHeGzzPJ5SKxskDMooqFW7oKM8N26P
         G/QXqK3nvgUOtadlsm14UW8AMm93IxFZCiFX2dUW/TokkXDgM7D8IB4GcohCjxozhAXr
         a9VQ==
X-Forwarded-Encrypted: i=1; AL+hErHaN0ham72jTaCrJZJxHEhYtpsofxbicRqyJRiKVwlLQWbDTvaU47d5XHt+Rg7W1MJq0mAR@lists.linux.dev
X-Gm-Message-State: APuU4Z9bDsheN3b4BFbpCfqUlUmapjfxDsBGQxXcROoq1O3oiRa8dRrw
	57SW5WszA2BTTX+W4K+NYFg0KgCt9L7KbHwQVtAQ7UXKpJGOPij5PtpwyZmrHHaa5t7vBnA+31L
	+3dB7+yDAt9MynKekE2/eoA==
X-Received: from pgdd5.prod.google.com ([2002:a63:1d05:0:b0:cdb:50d8:3e07])
 (user=jenhaochen job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3983:b0:3f8:9fb1:211d with SMTP id adf61e73a8af0-4014e6576d2mr40729389637.91.1796186847740;
 Tue, 01 Dec 2026 20:47:27 -0800 (PST)
Date: Wed,  2 Dec 2026 04:47:25 +0000
In-Reply-To: <aw5YY-eCSn94l3QW@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261030121700.260975-1-jenhaochen@google.com>
 <auwR7gnuLsF0lpmG@google.com> <20261105103947.7521-1-jenhaochen@google.com>
 <auxjJapQ4j8518aH@google.com> <20261106011233.3270937-1-jenhaochen@google.com>
 <aw5YY-eCSn94l3QW@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202044725.2609216-1-jenhaochen@google.com>
Subject: Re: [PATCH] mm/zsmalloc: inline obj_malloc() and obj_free()
From: Jenhao Chen <jenhaochen@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Minchan Kim <minchan@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, minchan@google.com, 
	liumartin@google.com, benwei@google.com
Content-Type: text/plain; charset="UTF-8"

On (26/12/01 14:18), Sergey Senozhatsky wrote:
> So I think we stabilized all the zsmalloc patches, should be in
> linux-next by now.

Thanks for the ping! I rebased onto next-20261201 and posted v2 as a
2-patch series here:

  https://lore.kernel.org/r/20261202043911.2556266-1-jenhaochen@google.com/

Best,
Jenhao
