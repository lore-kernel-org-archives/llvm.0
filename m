Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145959;
	b=i0j7WeuiAq4Z+k7zeWpQFk9hQ7QWpDr0uPo7WphCcNMN0mblE0kc4hHRI/n4z7UsMG0v
	 U2fwpzER1uc+NmgSa3BpKRxQJ2pgNVE1cYYxCL6gm4anjHJmF15y5jYslrcNaEQuIR4vJ
	 F996719WRqFUxIyAkmq0uj8OU8MNBAlHM38bXCGBCCYOqw+sKkF0/DergbVeDY7oFmoW/
	 9tNYHWnXjpEUnrYDqz+dP+AppSDudZhw9wfEUD5wTky5YwefW5gcQWyrKF4C/knCaTqcG
	 rqGZUmPU4aoXMb8nnAU28FkrOxysJYueUjBCotyI1oAVGhd4mBQFZQa/g7QvNTHT/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
	b=mXy5zZkw7GvGyCxqrv6ft728CZH7AtzKzXI+Beo74wW3LKUTJDAYjlrPmH/Vz1iK0J/B
	 IoHb5QbW64aZh/ZS4iyrZxqx7EVcZXgIlCDskRxeWsg1Rn803malAHKvBhVbvlObrEVDi
	 qL+64ub5RyaAtUQnfwSnwzQTsGCfxIcPM0jPlZttOLDz3YWVQqR+2nYghbxpAgWzSkdRn
	 gZ5sIvm46D8UhIhuyJeST2YEif2xoFjBs4vpXGUtwaLPe1HqZcai+LdXDE9K65zF3wcrA
	 SF7aqduCOuFt7CC/NgKroI9OZVRw9JYxAKmrup34DHvEeFHE2RHS/a3jfon8WDgBOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lzzQ278y;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD6D606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lzzQ278y
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so11384460eec.0
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796145958; x=1796750758; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
        b=lzzQ278yhTtGAmuy8su/XVNPCGBG5/SbLCx/XrUUwnqje3+Kyxd2wL9tICDG726CuE
         flqwut/tjFsD+8prWbP483A4slyx9yEPxPByvqrWo5X6zb7nXGTU98KLzuKZmBh3RAKZ
         vnkqoupzZTPOc97+aJPm0x0c1dJTLXyRUOrtavSarZERAhtGLq91IDUANf6EOukIJrYz
         J065SXtOdPpPldklh4aNBjGyupjLQ8W06k3IQTmotquNCY3nr8rUHXk6kkD8v4cskZLj
         Onj1GEkk4TkCc+0vM3Kdd/sCTkrIJfFAcmt5e/Kmr0JJ+yP/Mm7Tcq55RNF1RMSlFw2q
         ZB8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145958; x=1796750758;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmnWQmIKESe8xqo7Xd3UBvhTFs/9DXqlK5wKWfp/eeQ=;
        b=mTKtUQX5qtVp5TYwMjrjmuofKj31uiaZOUkXcq7eH9rgchwOumhq5A6DhdGydXm5Ff
         GJLM45PTA3AnmlPRR/rlIWF3B56vosUO59kWYJFsjs1n053cB9YG2uAVwolSzcH0sVpf
         +IAJ5Hms0IaWzG3YonHCZb0xv7z0PSsI2NuHBng5umF5anPlOwDD5bcR4zgTNXHZcExO
         sHFv0Vd9eEnrU6JFMA8MgB2og6Zyrt9zQ+o6+OyFN3DleGDt880MWOZJIlV6YviSvFyZ
         NS2W3kXF5j97AbJRaMxz2rSaYQYD7tRQ4wncFWFbLiGxhW1b/F7S6xKLYPlH5yW7dsWe
         2DmA==
X-Forwarded-Encrypted: i=1; AL+hErG2PZA0w9iRqkC/dFlrzeI3vhmVKZBJIUtUT59rt1z+PBjXGQLBahA+mBdwx4ss/CKD+/KR@lists.linux.dev
X-Gm-Message-State: APuU4Z/ZZ9Ne9zLXLi/POtKFHJLYz4ggjtzT4EsT6kvc69+sBZT0b0LO
	NNvgl3vyts8oemHemeCFakbPkQWOpW0xkhsYIpGTho4yvp58liT2Vlf2LDbK4TLmdOPrWzuSc3U
	M/pIvJD60CA==
X-Received: from dybqf1.prod.google.com ([2002:a05:7301:6481:b0:387:14f8:97d1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:1a85:b0:36a:79cd:12df
 with SMTP id 5a478bee46e88-3856fe5ae43mr36830205eec.9.1796145957841; Tue, 01
 Dec 2026 09:25:57 -0800 (PST)
Date: Tue,  1 Dec 2026 09:25:54 -0800
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201172554.1402224-1-irogers@google.com>
Subject: [PATCH v2] vfio/cdx: Fix missing detach_ioas op
From: Ian Rogers <irogers@google.com>
To: Alex Williamson <alex@shazbot.org>, Nipun Gupta <nipun.gupta@amd.com>, 
	Nikhil Agarwal <nikhil.agarwal@amd.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, Yi Liu <yi.l.liu@intel.com>, 
	Nathan Chancellor <nathan@kernel.org>, kvm@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

vfio_cdx_ops sets bind_iommufd, unbind_iommufd, and attach_ioas to the
vfio_iommufd_physical_* helpers, but omits detach_ioas. When
CONFIG_IOMMUFD is enabled, __vfio_register_dev() checks
!device->ops->detach_ioas and fails registration with WARN_ON() and
-EINVAL during vfio_cdx_probe() -> vfio_register_group_dev().

Commit 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical
VFIO devices") added detach_ioas across the other physical VFIO drivers
while omitting vfio_cdx_ops.

Add the missing vfio_iommufd_physical_detach_ioas callback, found with
Clang's require_explicit_initialization attribute.

Fixes: 9048c7341c4d ("vfio-iommufd: Add detach_ioas support for physical VFIO devices")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v2:
- Fix the Fixes tag to 9048c7341c4d ("vfio-iommufd: Add detach_ioas
  support for physical VFIO devices") and update the failure description
  to reflect __vfio_register_dev() failing probe with WARN_ON() and
  -EINVAL under CONFIG_IOMMUFD=y (spotted by Sashiko).
- Link to v1: https://lore.kernel.org/r/20261130225358.97751-1-irogers@google.com

Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/vfio/cdx/main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/vfio/cdx/main.c b/drivers/vfio/cdx/main.c
index 28dc8c825600..8aca3538293d 100644
--- a/drivers/vfio/cdx/main.c
+++ b/drivers/vfio/cdx/main.c
@@ -308,6 +308,7 @@ static const struct vfio_device_ops vfio_cdx_ops = {
 	.bind_iommufd	= vfio_iommufd_physical_bind,
 	.unbind_iommufd	= vfio_iommufd_physical_unbind,
 	.attach_ioas	= vfio_iommufd_physical_attach_ioas,
+	.detach_ioas	= vfio_iommufd_physical_detach_ioas,
 };
 
 static int vfio_cdx_probe(struct cdx_device *cdx_dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

