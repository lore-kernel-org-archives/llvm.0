Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347890;
	b=avNyOv1JOSJAo6Jp50pHVbN/1Qi9qceKeg+/WWq+1UyALzJmPlzViGfFbiTmoagJ0Kiz
	 xiPI0taTvM4UdbdD4+oDz0AnDjo7kLUJlrhCSbxtjt3VYYwBbZ08SOkJPsgCLnWMJcWjF
	 Kh2eRV4rgsQxa3YEhb3ND4TihrGbCwofLVpoMFi2o22cV6Zw6azRHhfDf3ZJ1aOsDB5/3
	 UbQfynrqLDMRh8GW+ouS3FRDOlDQaQIJ4r3iLYulPUuCTuPdapLseT1lV3Jsc9fJvVFHF
	 Cax4CnZk6r7stxvfV/pm7OUY6qEKb2P6ROreMY2PsG3wLf/YOOH/0VoNR/IjuP73qIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
	b=HmL1zqV4vsu8YR3LyWZZSNW7i8dJdF932LM9zVfui+LXV0o4Yn08At5rqjMrUlRulSPl
	 8Fv+zaFVgO8pLvkcfGeGTEgMo9A7pVVC2edujAmEeIngxEKzHmNFtg7nKbNmVQCB11jXs
	 XkrcaxI0ewslcrgrD16R6P6DaUi0pw4pi5q0LQIH52G0WHNYBqzn+bWT5jiCanGYG8tlW
	 h5B8YSJNrC6xc7p14DiesJqmXs411rsEtFgOtDW05Cde918S+5v3t/EoNYk0ZcsLL6AfB
	 3dWH/J57CVtIUd/HewQCxjjC0Hhn7JkTZ121mg1moJJnM+eRtDoU3Y2cBT2ysLPF/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ho5Jwl2u;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE16606A32C
	for <llvm@lists.linux.dev>; Fri,  4 Dec 2026 01:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE16606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ho5Jwl2u
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so581140c88.0
        for <llvm@lists.linux.dev>; Thu, 03 Dec 2026 17:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796347889; x=1796952689; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
        b=Ho5Jwl2ugfI4qBY2WjHOqp+1f/U28m2oRjf2AFg5trbEGlEaL3c1umMKJTPnYYASH0
         KliUQEmGDuXRaYbGwXVlX6r5yD8anDd22QjVk8R9uJosS6GRDBFR3FdOkxOnpncq5kcF
         AzyXnzWCSU52CUmhL1vrW/67I5p6wazPXHq3QnCeuXDRrPrCAmGai5AK16/+DgGG7vy6
         /nctwtEbwVwP9u+VJI9Gb/uSYrai+nf+Xt16n/SlM7UBwYcpqqFVn5W4J8fUrkSM8v0U
         Rdd7NbcRK0Gnd6XlcYWR2HLnrTIPfFOig99YtJxVe8+NRuuqT8dR1vHvTHl3ixVPoH0H
         nyXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347889; x=1796952689;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z8aYbXMvRi4uiPrl6KLvfVPaC6f7tqFLtURbZngmzRg=;
        b=0vlVdIzidOshcHlZYBMm1ls0MhOgNeFw0PfOVntqP8va+yjLO+B+sYaSEo9Ic9B6oB
         ctZT6Q4P2F8YntXs7jdTm4Sq06spW0qD8HWK1gG2auab6nGSIVWR0uplarD0tBGvLABY
         YOoUogmw9xpGUwZIZ9hotCpCrDw6p/cP+iHZ6c7XPnA+g4etXfSX+OmKF3TbX61Adaf1
         RR0/LkrEK3LXC6R47ZlYYGqcJws6Q9rBfzvn9/81thOQBa2M7lB774wnK1CfjrgYIbSs
         ckkw1PZ2Jo8pE5N6v8Err90DCkE2D6g0tSUIrGY7IUZIA0mzM/QDmSwP7fuH2AFU8hJT
         tdjA==
X-Forwarded-Encrypted: i=1; AL+hErFWs2SYkAl1h0A4O8OW0JIbs7yDeZdZk1WeXLb9hhT5707uqzg69jeuXlq51VprU4/FrfU3@lists.linux.dev
X-Gm-Message-State: APuU4Z+xNM7uYH08NVslPNp1kqPwx/emfgfrT6e6RvAmwAsMAZvO0u/V
	Hxkk4AmZrrBa8YdVtuHLAQ99dZW4VKLwc5s8WGylASlYBJSHoiqwxHmG6sxiJe0rMGse41BxbUX
	Lnw==
X-Received: from dldz1-n1.prod.google.com ([2002:a05:701b:4181:10b0:19b:2ad6:6374])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:171c:b0:144:fdf0:9d91
 with SMTP id a92af1059eb24-1b5d712e2fbmr436764c88.24.1796347888617; Thu, 03
 Dec 2026 17:31:28 -0800 (PST)
Date: Fri,  4 Dec 2026 01:31:26 +0000
In-Reply-To: <c2f060a9-d437-481e-b910-8f188a436359@kernel.org>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <c2f060a9-d437-481e-b910-8f188a436359@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204013127.888382-1-elkin@google.com>
Subject: Re: [PATCH] mm/migrate_device: use locked folio in migrate_device_{range,pfns}()
From: Elkin Cruz <elkin@google.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, linux-mm@kvack.org, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	irogers@google.com, stable@vger.kernel.org, Hui Su <sh_def@163.com>, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-11-26, David Hildenbrand (Arm) wrote:
> My memory came back, I asked for this exact change and we ended up with:
>
> https://lore.kernel.org/linux-mm/20260924041210.13d04b8be24495fc593665283d2e4453d449502f@163.com/
>
> Can you review that one? it does more refactoring, but I think it covers this
> change as well.

Hi David,

Yes, Hui Su's v4 looks cleaner to me and covers my change, so if you want
it to land, Hui's is nicer :). The only problem is that the patch is now a
bit outdated, it needs to be rebased.

Thanks,
Elkin

PS: I have to get better at keeping up with the email. Sorry for keeping
this in my inbox for two weeks :(
