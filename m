Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493982;
	b=vI20jVZ+KNTqwLYDAVrDCkxLvrjMk8neZAQVZlPfkvXogT0pXu6XfWfd6Esq5/ZK9VKM
	 K5SKH4ZlJXpOF4DRxkcV56t/8g7w4JcI+tdAfthGLPvS07I30Z1jdS6u02Msnpxw9Y1Ug
	 kTZ6wfGBPM031sBfBzxzSxEQ3zHROBLM6vl9cMJrkowYhPFQ1hr+HtbHkNBg1byutxzBo
	 vGAzPzbAhQd6IblByDnd2xowWopifIi8f/w5CRBScOK7gYEZaX4SVJNK7N8pHBJV8O5VZ
	 0mJfdNDgSKKCIciwpjTnGGhYl+RgTILv3r5NVxL8bLi9grf2IEuwhOkQ+uAzU26+Viw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
	b=SX2yoQzwUoPi0alwgB45eGueqiTjjl6Y958XICCFD5GBS3A1kkqUHZ8eN04PQJ3uHgHo
	 qfVvb/iOnM1n6AhV7avCuuIzePXAEBJJhvLrlWmpPHd7ZUZuQDnBS9/NEiJTRX5osUoTi
	 C9UrNwF4wZ7Q3JyJHWVXr06tV/SUlq5BQyLEF4MqFHFWfbILknoV7nYntI8IIYauyZyfQ
	 vjl12YxYrn/LTuJyGjAqF/3Gen1epu1H7cysQo3HdLxmXOFT2dhxNbFnfZeYBuWmMTt38
	 E4rqMU8w47pgWaSA+eus/lmlpluoHMDy3ZJll85qUy6maBaODB62Vi3+b+MURIxQqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjUfFuhY;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1A4606A681
	for <llvm@lists.linux.dev>; Thu, 17 Dec 2026 07:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1A4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjUfFuhY
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so300906a91.0
        for <llvm@lists.linux.dev>; Wed, 16 Dec 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493980; x=1798098780; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
        b=MjUfFuhYLTtTi9AUrAtdPdSBv4+Fyyi52ALnwpnPiQTo7bfyOTobZTAdm+non+AbKX
         8cUOWzMYHS+xuHXnif8skyUcJd8w5jQyzzuXyVrO2zy+Pxbhc56eypXLJlqSVI3qvimc
         QKiIzCQTbpA9UoN4ILHPtVmsAh0D9/Pe+73b4jOQAbIwHSWv9PflGF3q9MfDOG1x8FXl
         pE/h/I2HzW42TR6va1DOCbm7khyeR3Sj+6vfdCRFELZmqJgxscVVrnYKdHRMtTQ5A7HQ
         9xRCdyG+KXTP4aoLc4OJniEVkK+r5q2m3cNfBuKeOb6J4jjezUr67D+qgkpNy3cvwhGb
         iWFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493980; x=1798098780;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mh9rfuQ9Gs0oV4ZolG04xELsyblZw/TDzKjM9SZInrM=;
        b=1vJdpc9YT5wzetZCiQW9WvykoR7UYYC037d4vsuu+UBau054NutBvsTuSk1vX/6U9v
         DfIuDqYEFbUmzbFcK30bnBPtJ6eWoTJnSONjynfvuNQd4a8rxBFRlyKdhaM6+hAWN3tK
         Jms44sNt5wZzqipjzUi6VGQweZb/ZeV/v3PPobHu9FY9holrXrr70samCbnLJwpzj4A/
         OshYBA7M3P0FhzleO4TKRZfa9iwpK1UV/e7Plu1QQ+appd0xnSeYfolJJUEXGEmncW67
         iqlQCfB6gQce9Nx7RrMR/iV4GM72QQ7N8MxBdtpNhaWWrXJFToRmgqEVVEQURuXkUF2m
         PKKg==
X-Forwarded-Encrypted: i=1; AL+hErGZf8KGV/S1yl/JUpsyFJaJuqkI1dY/wGKH8ZWx8aSQZ2cqZKQRRq2VNjvnnOJ9/Mk8SuvC@lists.linux.dev
X-Gm-Message-State: AB4q+uHM7TzzqgE29oF63qA7uQsqwj4feusd/69JvIgWtYQO8vCqu5AY
	1TbSSEg2gGFLGwfldGn2K6iGlK8BCiOMnnZhLwJG3U9wal22rYGebOkH
X-Gm-Gg: AZFdTZeMoNkMV+ELTLzgAqctOJC7/TsJY+R+J8F+7FdZnu60JHwfCseJvPbuUPsdKbe
	vsfzHh25gCHjdLnBC8l4abI4/w0+309GL4uVHU6YjUsuYYzvtQQlRzgud+4yRoWLsJySeiT+9T8
	Y8l48iaTMwEyYWCT3wc4BEh3oyyy/NuPd62iWJ6BWsIcm/Ful13+xRlIpVzEsM9IlE7pc4RgIhd
	JD16qgtn57VkjPbi69vXUKCJhsK1KchaclvKmFD0IbKV3GAbsveYQCd0cyAPV46b4I+FTCOHdCV
	LvlqIhiZcEqcRQP1LCwYbBDW7+g6NjlY2wQE5Zu8h3pSMAVgJDB0RHwsunK0u9mfAOulC96YONL
	suAdNbTUHo47DUr/Bv96Kfg9sfcR1iW0fMak+OfDR0u8Adg6JjJiEH6uZE/hhZOuFEZqZVVKHMx
	agEfYkUt53ObDvnFcIiUJuca0OZkqPLwLw0eYLWUHG38wvbv34lAqLPJ01jrz81xjViB+aZ3Czd
	8dpiUm01ahul6zhZESTikMatn1cWmrEGY3jUcF8sunD+Xp3zhH4WowVVSZMlPwyS2aDdROAL6pd
	3LfjKsp3RhNQkdDFQwliFAJVcsEujhsBAyJEv2Ql3yEpdCAxAFpyM28mA7W2BuLwXygqSa9Qi/E
	QT1ybX1mS/KtT3cbJ9mJr/D9Q2Nr67HQWcmc1NhyRMSTPfNY=
X-Received: by 2002:a17:90b:42:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3b96f55c7c8mr795932a91.8.1797493979960;
        Wed, 16 Dec 2026 23:52:59 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm7461518b3a.2.2026.12.16.23.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:52:59 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	dri-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 0/2] drm/tyr: retain AS resources on activation failure and handle timeouts
Date: Thu, 17 Dec 2026 15:52:30 +0800
Message-ID: <20261217-batch4-work-v1-0-43f61b22479e@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-84233378d89f
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Keep address-space slot data alive when activation fails after hardware
may have observed the page-table address. Then remember timed-out AS
commands so repeated waits can fail promptly while the slot remains
active, and allow later commands once STATUS reports idle.

Patch 2 checks readiness before parameter-register writes and rechecks
STATUS at the polling deadline. The activation-failure and timeout
changes were previously posted independently in the linked submissions.

The series applies to v7.4-rc5. Each intermediate commit was build-tested
on x86_64 with COMPILE_TEST, LLVM=1 and CLIPPY=1 for rust/kernel.o and
drivers/gpu/drm/tyr/tyr.o. The final exported patch emails pass
git am --whitespace=error on a clean base.

Link: https://lore.kernel.org/all/20261207-emailbox-review-0005-v1-1-e19c1da33991@gmail.com/
Link: https://lore.kernel.org/all/20261208-emailbox-review-0008-v2-1-98644ebc1852@gmail.com/

---
Shengqiang Zeng (2):
      drm/tyr: retain slot data when activation fails
      drm/tyr: stop polling AS slots after a command timeout

 drivers/gpu/drm/tyr/mmu/address_space.rs | 53 ++++++++++++++++++++++++++------
 drivers/gpu/drm/tyr/slot.rs              | 27 +++++++++++++---
 2 files changed, 65 insertions(+), 15 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-84233378d89f

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

