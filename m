Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241663;
	b=5Mt7zYkQkZVMWpbjZQYo8F/9gRaz/9k6/H69ivwWXL52ppdaOZn/GMHKNCV0F9FB7XZz
	 EFhw7JA2C31YjMzsfE/mylIV7xvo1Uz9udEeKXpFXc5Q4l5pb8WBAnJVm8o6rTVtPAu0X
	 k7mqN9VrVPgrD7/ibfmIYyBN1qJU1x/T22uiOxej/OZj/KIGLYLdopv2A3ORkw+qNtIcg
	 /yCvSlaSwsshxaY2/V+OhS+vuY+6O+1/56MqEAM7R6BO4t98CLaY1/5Oua9kh2pdkaHbL
	 y8M/hHp43qzYvFMzshMCSE37T+MZZIgwpgm0Nj02bQD3DSTgZ9RkXH4ADSNr1dpIB3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
	b=zlM4PNNwx2ldwuNam15lvpmyYcirpx8sOrxDqllVEFBx/x1/uk8bmyfoqRJvS1AbN4mh
	 mPT1ViQ2wW9igmEcG/WP4klrbA2DBo6kA+htey1BRO5eWAsraPvGeITrptdHd+RnH7yMW
	 Dgc6ZD4p+aHqK8d2OCZVC5CFuygPPj9tM2SVq7idm0d8AlSzLO7ZKF+jwIrB5w6H8X9I4
	 8hI7Mg/3Hs1QjsXcd3Ri+zbjP7ZczSz88Zd8vRYOSbv1VqP8pQNkX+/9wIYPn3mH0dZ9j
	 WmkaF6tIefqlTzo8Hnlao9VOgRPKZo/QYNyJmrB5VUQ8iOn2dZEG088feFNPKNRuJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="IjLD/t0Q";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C946606A322
	for <llvm@lists.linux.dev>; Wed,  2 Dec 2026 20:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C946606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IjLD/t0Q
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b597143a81so3900822c88.1
        for <llvm@lists.linux.dev>; Wed, 02 Dec 2026 12:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796241662; x=1796846462; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
        b=IjLD/t0QSCIv4FgeuQZ2Aoco67kusEE6DydF+eG9niglFhuCW+iucLFgv8lLfG8S25
         xkLNoSH/3ACb5Wm5VBN3CN03fWtSIJfgAAoRYiiXrGvtHAmZ4d10vjtJaeX7708BtqBr
         /3VPN6PptBbfLO/moTRj0i8MgyXuKejAntdTXc8mAnhBbpuMeolN/CnKU6eZbDUTpYUF
         5nOiCOORUGdAP0JDEi2PP6GQeBPVk//6Y2my1tHuHgilPYPSnF1/TpjbRyoOL5YoqbIv
         JILyUin1eZUVmunLvOEAvpT9Ao1N3dp6BdWS4seXeNwkas5Jm+uClgOgrkbNiMl9Ty0t
         XqGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796241662; x=1796846462;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YiRvF1s0GCc1BgrAYAx8Qf65ajxChE7F/tmt/tg0EcA=;
        b=VqxbL1VBh2Ls4QskiZcwNu6sRcnheqZojQ3YF8iDpst3QvdxTEaci9hSIdM9wtHvMh
         SNRFq2E1D2uLbyZnhruV2aUDt3R8GgLsmEbnVZNGOU4faak3Mhu9JLxys9+Z2iZMsfy+
         xpI9mh9DYiFhshiSJxYPgm9tVr7U8fYyVbMhTYGmsRsu5LdfWfzU1X2YpV1LBoghw1m/
         tMdyQKbppqX9DtndUf0Xi5knvUvpwiPGHuR7XzdQeohGgMFQe7dta/dmJI8xTA96JSfI
         hTltgpUVkEcXpEFpDXKppCbxeVu1TVOqmRk4OPgQrWEAIFeujDfHSruEroGMM7xeWHQw
         7pJg==
X-Forwarded-Encrypted: i=1; AL+hErGoS5r135OzOb8aLRxb/a8pf7gu9pUGpJcHsy/mXPFV6c6Kb8MyYR245Vv7tD1S0V9S75z3@lists.linux.dev
X-Gm-Message-State: APuU4Z95tBWZU95xqQ7UWraFWHyx0/edZVo8OBuBMwLvHi4tKaanDxcI
	03J2gSoE+CslAiAqMNW/HRw7uo/VSAHwxRL+86AhU0jgIT2GZIlwSRzdxsByhDhCOxc5eo3i2Cf
	k7g==
X-Received: from dlbpt5.prod.google.com ([2002:a05:7022:e805:b0:1b5:9bda:4c97])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f8c:b0:1b3:a89c:c456
 with SMTP id a92af1059eb24-1b55689eab5mr51516173c88.6.1796241661968; Wed, 02
 Dec 2026 12:01:01 -0800 (PST)
Date: Wed,  2 Dec 2026 20:00:56 +0000
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202200056.3555477-1-elkin@google.com>
Subject: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
From: Elkin Cruz <elkin@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

insert_pmd() and insert_pud() currently check only that addr lies within
[vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
mapping fits below vma->vm_end.

All current in-tree callers already validate VMA end alignment/bounds,
so no existing user triggers this. Harden both helpers defensively by
requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().

Signed-off-by: Elkin Cruz <elkin@google.com>
---

Changes in v2:
- Simplify checks to addr + HPAGE_{PMD,PUD}_SIZE > vma->vm_end
  (per David Hildenbrand).

v1: https://lore.kernel.org/r/20261125221911.1425213-1-elkin@google.com

This came up from a new Clang static analysis check for kernel bug
classes. The fix is entirely a hardenning change :).

Thanks,
Elkin

 mm/huge_memory.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index e167c9ea4609..bea537e9c7c3 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1630,7 +1630,7 @@ static vm_fault_t insert_pmd(struct vm_area_struct *vma, unsigned long addr,
 	spinlock_t *ptl;
 	pmd_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PMD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	if (arch_needs_pgtable_deposit()) {
@@ -1771,7 +1771,7 @@ static vm_fault_t insert_pud(struct vm_area_struct *vma, unsigned long addr,
 	spinlock_t *ptl;
 	pud_t entry;
 
-	if (addr < vma->vm_start || addr >= vma->vm_end)
+	if (addr < vma->vm_start || addr + HPAGE_PUD_SIZE > vma->vm_end)
 		return VM_FAULT_SIGBUS;
 
 	ptl = pud_lock(mm, pud);
-- 
2.56.1.911.g883d8bcb20-goog

