Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442543;
	b=HMiPPZKscav2C41UdPwHBDjmfZqHxDCGY4XZ/O8H1H4lE2+y5Zp6REC7Q6r6an3VzKhg
	 8tRD+rY06KhbYIWbP+vVgwMnKV2X0itAsJncgzbMurJMv91bMh3JilzmV5b5jxt+eYAWs
	 wAmxdclkNhvy5kpZLDekJfOfdOJH6gf0MfrTMMiAFXzbw+hvRErloZDcdKav88TJjid4q
	 mpKGz7pnBUQVPxBw+WGafY3vXDjD/bxSa20s3DAD0i5E4SWJ5MAHvX5nGtMMQfDf9el2i
	 BLFAOwenTNAecplZv6aQXOvSQrjd/ku5n/kCbrLwMGk+gkxK/cElRUhv9sER9WLLCmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hzEB74shxHIFS4Ajnhmu1wSUVCeW8VjvaXruFd5Qf6A=;
	b=xzYOXgY/RBGCejKVvW06LDxge8vvwDbXuYAOB4hQz7PlJnl3AFYZO/Gw7sUw+ojSsVRW
	 IRslej+djFlFd9Nj2mQ6jBddW9dfS55NNg+B0C9YnVRDeCObpDCyf+vf+3JxouBYCPQR/
	 SEoFyJBex1kl8Xtl1c9ZtyXlHIJauWc7iAaSbSIqEo2KrZHj5KEFOZmLdZYMZg/yx5VUF
	 3mujlHAqTLC/JtmNIiIYtcJxtsjq69RaRE5vU1KtJX9Jmikam1tRMyl3bv0IHyQS83Pdq
	 4nd451OWvHTIbZFbrzjnfLhYET8gk0OvsETclW54KozQBwi1VgTU0gCb4i0PirMNLMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fEgyY8M3;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB85606A321
	for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 17:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB85606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fEgyY8M3
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a486ff73aso5347863eec.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 09:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797442542; x=1798047342; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzEB74shxHIFS4Ajnhmu1wSUVCeW8VjvaXruFd5Qf6A=;
        b=fEgyY8M3qIthzp63d5MB16oPcpIUb0FOMerC+lKSlYMfjk+uoHx7pWGrc3zSCLIhK+
         sXmQgsiawQNuIj919aGRY5u6OrwY0G4TVMFUgqKRLSEQr3MG0LjAfF5mwCkgCjt0PW7O
         R7ocJuOOY9uaFFVALpdkKn943msmzqnovoRz9J4VWc+RrlEkdO+E87nsV+dtTa+QSdJK
         JJV2rU0rl4onZcEos50CNIUVplKpujXuv9XYvmO6ypcZNtoR5OhHZ4D/A5ffpbr7iC3h
         tkZfcBflCv06H/eePz/EWsM5X5NbxfX5tOUYoBe9xulCpb5Qx5OZMhHRKi9spnJFm8Ib
         xuUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442542; x=1798047342;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzEB74shxHIFS4Ajnhmu1wSUVCeW8VjvaXruFd5Qf6A=;
        b=DeEFkkQ133jvIoxKlnC5GjIiR3A5kFgiNoPsfThSwfxXFCS96EEsF3SAKOIPPf2Hto
         1/CBguyH4DUJoVDSxlqF5YfTeIPLx++5D7+Ij1LNqty71urSTU9Rer3KS33dcdWrTpR0
         nmAt6cm9MXhKjOOTzIfkgLbRFP/DKgJdutw46etDjPRf5sTBKLrZeBPhW6fpkvwDwNOJ
         0Ig395OQtDmYgz2FZx8+X6BriGCLacLi+daU2PkD67PnPKui+94UNl1B7tlFIQJLz+1q
         1zCbehjv7zANxX1pACXB1ytaKNMia4JWTE057gNEk1KbisZrCzeQRDp3jSZcsRYhvuhD
         jVyw==
X-Forwarded-Encrypted: i=1; AL+hErHuEAuaZIR/AfMBS6Cn9MeENFvXcRqGyqOnsWZSw1u9imZ5Nn4jCd/jOIW7rXpVNrLOJ3wK@lists.linux.dev
X-Gm-Message-State: AB4q+uHEK9ouazRjQHLE8DH01J6Q5UVIDs0GvU5LE7kxAisKZQW22j0y
	fhBZKGGgFe+b6cx+6Q94DoAb1XsjOG0VA6DAyMYiNhrht7WZGtoe8QnT//aKdYLr92eQrIgMFMN
	wLQ==
X-Received: from dyaw20-n1.prod.google.com ([2002:a05:693c:4154:10b0:387:4aa3:f8f4])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7483:b0:38a:42e6:f9f
 with SMTP id 5a478bee46e88-38a577d2bc6mr3539760eec.25.1797442541627; Wed, 16
 Dec 2026 09:35:41 -0800 (PST)
Date: Wed, 16 Dec 2026 17:35:39 +0000
In-Reply-To: <f1b7eed8-025d-4885-bcc3-9b166c2f1313@amlogic.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <f1b7eed8-025d-4885-bcc3-9b166c2f1313@amlogic.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216173539.55450-1-elkin@google.com>
Subject: Re: [PATCH] media: amlogic: c3-mipi-csi2: clear csi->src_pad on error
 in enable_streams()
From: Elkin Cruz <elkin@google.com>
To: Keke Li <keke.li@amlogic.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-02, Keke Li wrote:
> Hi Elkin,
>
> Thanks for your patch.
>
> I think you are right.
>
> Can you help check other device nodes?
>
> Reviewed-by: Keke Li <keke.li@amlogic.com>

Hi Keke,

Sorry for the delayed reply! I checked the other device nodes under
drivers/media/platform/amlogic/c3/:

- c3-mipi-adap has the same issue in c3_mipi_adap_enable_streams()
  (adap->src_pad left holding ERR_PTR on media_pad_remote_pad_unique()
  failure).
- c3-isp-core has the same issue in c3_isp_core_enable_streams()
  (core->src_pad left holding ERR_PTR, and c3_isp_core_disable() is
  also skipped on that error path).
- The remaining nodes (c3-isp-resizer, c3-isp-dev, c3-isp-capture,
  c3-isp-params, c3-isp-stats) look clean.

I am sending a 3-patch v2 series covering all three drivers.

Thanks,
Elkin
