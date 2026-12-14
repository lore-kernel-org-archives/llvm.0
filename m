Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287088;
	b=nsf/jY7D9NUCGi8wowhtSKZ9BFlyjXvIBsjerkWfHB23j3L8ZtVygH2Ndfz8OeWi7lxn
	 nab9LU5cKfrk1dTaYAFIAUKRGjS6QCMs0Ffa/9tBm81gg2ncOTZH2u7qt8OAh7iRwjIRb
	 Ne8cMFEpkl6DVxsjMUwm5o6pasxglH8n2CQecRRLrDopz5sUCzLvBjPAhs+tPHqViWjx0
	 YMyDBByDJCxNYm68z3hu3T5jeoSVff3BlgbsmAUoN3Xwhxyq4DaWUD4HMjW3eFm+b6fNq
	 FDNmCD1ly3n6QQSe67Wx3+I0ovvvFWpgDjd3XPHeolhzclcgiwT6lrusDg8lB5qPDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
	b=208bRjeTXyA8TUOmRzNEZiLJmxJz1+YD1YIVD9RvjmTmWQHUne4vUC0eucXn9mDsrY7W
	 TaAHtqxTrbOL0oIiqGmfgBYGoac9LgqAmlwbsWCUXrINbAah/tsqEqVzkyR76Bo6p8sQv
	 jruh9u0bXitFjJCQV/bWxCjaCAnXcz8pi5Jv7JTTy8oCy8wE8YF7njxthcQBbJAMKNmMj
	 OuIUmaxsMU/oTL9+TkG8Kn/Z70MU9eVVIPB9zr4njtj39oDcJFJYWVia5tu8J4mkJ+zUi
	 OVVFYNFQ4KJbeq/sBEMkbOEiCKENeXkFZZB1rAEBqKcWTVNudT8ZFLd2X1MUIeqvjmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e28TqyDN;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593C2606A321
	for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 22:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=e28TqyDN
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso134002c88.0
        for <llvm@lists.linux.dev>; Mon, 14 Dec 2026 14:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287087; x=1797891887; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=e28TqyDNo1VrGFXj4vbk4GtkgvPe4tirulpwBg9jzBsYinzK+5azOWNI1Qn0v9m2rx
         GYqHKLBveg1maA3WiDVi3ya52ScQXvIB8E87SgAWLPBe4GuSZfZCl8P4gN0BAzmTivsT
         cSTcXM5CuoWpdqVF4pi/NMEa8c9EmEW7ZkvmkdlTCCEzvH0aaJD8EuOw8uwL4emhQnHt
         tkBU44Nj5yDJZQcfY6xtjBfPLy9WMLvhB5Zyf8dfTmrNn6sMF/Gtml/ogjKLAFNdwPVY
         OOQbc84VuRi3mDvgBLuyN5QYW/kaI1g5vK7h+KprIScpOa/AfgTMB/KAtCuiRrmYHdBi
         UHaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287087; x=1797891887;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=cScT7zJfWT00vAx9XJGgfsQ9oM0vbFP4qavJ88prRs0r12hGx0Uwkgg0ex0nUoXgt6
         qF7IFSXYckhgWgNFJ+4GXfW8t8YauFieT/QPkBVlIecqDkQbjISbSVpKBMoHvkE5FyHF
         Mf2A3799Q2kxUNbw7wA/FFKUf9UtvTwDERAVz3+cBQD6H1Crg7dv7bC40yR1k1eqERs+
         bFEgViPO2ua7X+SQzlP2urG3doeHu+4EWjGhglScOpfgsFcHPxuIX/IC9tUtd1z6Jjj1
         peQ7HC75vDuT82GWLHQDw3tBehZQSgPSo8ReVdpNv62E2MRjiXpOJCA7arcPTcgIyFI+
         uMGQ==
X-Forwarded-Encrypted: i=1; AL+hErHuKpB20F5VyFiYgQOlKRWtfACcWx32Esk0WfXJMtXvGqW6HeQTwQSDiHATUTnsSNL08fdy@lists.linux.dev
X-Gm-Message-State: APuU4Z9/hy836S1+Hai/sgV0RwtdItk+IaaoH40lFwOhq+S7AU8VwT0N
	9JQMaffAXiIkON8kC7o/iNmtbTcxK1F3C3ZbhCfDhQxkyv0T3sg6NVqLMR9SkbnvFj68lPUYQrf
	+Dw==
X-Received: from dlar27.prod.google.com ([2002:a05:701b:21db:b0:1b5:f910:ce1a])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc91:20b0:1b7:3ad5:7c45
 with SMTP id a92af1059eb24-1b783bf4fa2mr38330c88.15.1797287087181; Mon, 14
 Dec 2026 14:24:47 -0800 (PST)
Date: Mon, 14 Dec 2026 22:24:43 +0000
In-Reply-To: <2026121427-angelic-release-e0f8@gregkh>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <2026121427-angelic-release-e0f8@gregkh>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222443.2469120-1-elkin@google.com>
Subject: Re: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL hvc_task
From: Elkin Cruz <elkin@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-14, Greg Kroah-Hartman wrote:
> With the changes here, you have to find, and then test, this on real
> hardware before we can take it.
>
> thanks,
>
> greg k-h

Understood. I don't have access to real HVC hardware to test this on, so
please drop this patch.

Thanks,
Elkin
