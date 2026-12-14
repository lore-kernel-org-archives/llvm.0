Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287301;
	b=1Kex/IYYe7PEg56gFIvAWGFU/ks5FQ8jJFqESTVbPYLK6+Fhv4qcQNhgr6FY1iIRwW35
	 nL/JPeNgFJK/bVVHPaG20ApWiHk+CH7qMR2jQnVYgvKksVFqKPDPBDsQvbUcHttdNeuG7
	 YhcMAmbaAJe8b0u4Y1QTSXpHdFB2BU7TikXnWwSlyd5QxY8M0TXNJ312dKQRB7rMkceQc
	 BdhnPb8t/HnZWXwtc1MuMq2PDBcA+b0PYZpq+HfIEzIf0sQk0wCDKgE70Ieu0gSvNTLRR
	 uj5pmxYQuwHolhUFC5hk8mYPvhne3WVOS0djIf6lhx7EFZZAgrmu6Pl570F1spriFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
	b=fPloCRL1g808K6+0nR2BXX8HjjJIgKhUGmchNgy+Wdnn5kHB4ZIiImqocD065CDV+MJq
	 bMXcrkbCCLXAKkngPjHz887hdM9VfQDF9ONUfwZ6fqVIZaj5YH4fFcFr2aQU6TMjG9Bxo
	 UckW4VmjEAqRObGR4zl4fmOTBKS5XV7AEWhVh9YhOjHOMz9r96E+9E2JPOVDgtA+/5vVN
	 5n5CQcrVTm0A4eEtnuKCKwalSGb5Ne4NmRwxeMpd3kbIwpWrjeFhymRXKmQC+1tPyDj61
	 G5JVS2UTqQ1xqaTb+agUm+IePrElLaiR8EfS9wkkwWqpybJxq++e7SaGutINT6tl38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Aa9ET2vW;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C24606A31F
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0C24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Aa9ET2vW
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-574f8578e48so103962b6e.2
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287299; x=1797892099; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=Aa9ET2vWH8VSwt7aLJkwQTyM3kYZ9DblQvgkvdg7fepraYFzghSMEmcPsOv/bWZc8e
         j7vL7h00j0YrIEWgn1wg/HzF1YVLlAVIuOtaEBIbN0h9sJOY8FH67UTss/X78P2mQQSO
         Evt6a0E+BKDy38XWhDJrgso0Vst8iNUacpaPFQlw27fy+l1hFEaV9d8Ef3ToHCL/XVkA
         Q8G4RTlo2BW2nJAJ0jW57rvdlHsqvMqcRszq7gwCNisJ788W9EckFeuhV8NvIZEOQ98+
         Qb437PGfIe3BC8RxOsP8o1cJLqFitGy9FUOilzsfB6uabiII/AcZFPoLJY50Ddo7lxUu
         1YWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287299; x=1797892099;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKQFOaCZ2I7o5wQ/IcWASBIlg5Bc1cNjYY9zJmTAJ2M=;
        b=meAt7EbTsO+Kn6OnNq57tRFCim6M5Epxtjh8IbFBkvOmJFfCU1wiuz4yLpfdoadSIG
         UVwQIjhRijgsZj8D85Y3oUw7Na9qiSrGt288SBS5FH0Cwj2FWMi5q2hXNYnYHfzNuup5
         L2bX0UWC89sbgk8W5/ewqHIBKMma3nw7vB/Ww+8xak6aLP8PfW5+dqCu3fGlxm4QuZQ5
         aeVszstay1aOVmWpQLvEn/CQc1Zkf8uQD19Y2gJ/Zpj5/j6/41vIcLMsIgYdUzJwItDD
         ujhGxNgPTlczpHC9g6RiWPQZdFHxXKJaQTPKYwQSemeMGnj8KxZVtRZ0boNiYq3kLByG
         /rRg==
X-Forwarded-Encrypted: i=1; AL+hErHdqSMfULgzGgrxCNxfEKCY5Y9oVvyXd3OIiXc7WALmExNxNgVujYoxvZxGzqs96WFDQUFI@lists.linux.dev
X-Gm-Message-State: APuU4Z+7ySTJmjEjiWUHTVwPS/ktq+CLFhq4TAHuGEEmDv/9DyEVQWC7
	qAQ8nzSK6WUD6JIQ1UGlNJXNCw20Cc9pAWj28K4TIYiir0moui9uSjXybTqgJho0YIL9NrcGR9X
	+dQ==
X-Received: from oicuj13-n2.prod.google.com ([2002:a05:6809:22cd:20b0:521:880:fa1e])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:3c7:10b0:57e:81c5:b01d
 with SMTP id 5614622812f47-57fed857f5dmr5679761b6e.9.1797287299333; Mon, 14
 Dec 2026 14:28:19 -0800 (PST)
Date: Mon, 14 Dec 2026 22:28:17 +0000
In-Reply-To: <20261125221635.1419707-1-elkin@google.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261125221635.1419707-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222817.2476004-1-elkin@google.com>
Subject: Re: [PATCH wireless] rfkill: initialize work items before publishing
 rfkill device
From: Elkin Cruz <elkin@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Johannes,

Friendly ping on this patch from two weeks ago in case it slipped off
the radar. Please let me know if any changes or a rebase are needed.

Thanks,
Elkin
