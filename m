Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146952;
	b=oGWVAgHTl+V3wJeIq4y6sZsidsu+L84IezYYFn/O7yF+XwMwzjcffyW/fzu3FwLg/3R9
	 1e4D5exHAGHTSh2kWY/sOozBL6MLAfpBzMjF2e4P0gcgEEAQ0plBA+pWC+I0/miL36Mme
	 9Au6KidYy02PSorve8acjAvOCdNTDZpkbxX/d4umy7srEmEdbkUS8bm97H+oy+Ghzsg1F
	 MVOJJ+Y/tyOYEM0ZLo74OBpuKG8rrPYL05Y+LrNVg/eYWTPbXlr0Q9s6IV+Lftbb1Qy+T
	 OANlzEx4poEQLjB4Df1wkU1Eiwx969K5GGA8rnpNuG6teXK+Kulfu098RwWARLnNH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
	b=YGtly9/fTQgMWn5AWnDvE0blRoIuUilUroOtf1H+ZGGUUHJx7/7pBOE5Zq3wHZYwUhiy
	 Ek0G7VRWuuHMLzjZZOgR621ynmx6l+19Qec8chczT6SOCX5OQHb3QEEQcKbtY4geNaDiJ
	 FgFEPXOI1GhBuhhvfIP71SYw05boMXmdzqlK8OtB0rpKRs3BCF9k7wv3L7Vp+CJT2FAAi
	 XjVlvFnPyj1bVkUsV5XfDnmRRV2Q7lM/+Qi0l+e1uA/vsp+LXxTPVsJmOpTkuMrZiIiVE
	 JjivgaxtAU2dDcFXBnsBZCaRjt8u2L0BQhUl9Ybb+MMCQQLEaysUbdT3/yJYEQR8hNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWDumhOP;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B786606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 17:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B786606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oWDumhOP
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so12368718eec.1
        for <llvm@lists.linux.dev>; Tue, 01 Dec 2026 09:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146952; x=1796751752; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
        b=oWDumhOPBKFrNVMSwYdpmJwz/vF6jM9+CQlAcoolVv2AcEu2/LLPdvpbM4PS9QXad/
         edRuxMjFcY1J+GQT1b6z0sYISWnSNoTp23SkQ5kRnBL2SllFzwRdFYG5iw+n0t0Lgc5w
         AsgHonG+WrpzYoALiYTe8/gfoCuI3iDVIx7k2K4c8iti3xPvITQ7aRh7PoncwK14Seay
         1W0gq+pUqKprOLmHk74XrT33UL3mc75Eneoa2r77lIMOE4m1wfdem9mfhz3Lda+uQY/b
         FErDrgdbs+8nB933B1dzPMVayNQq+TRQJB2zxxPRlSjxiSePhXIqdV7VTrA8OL/Cqc9z
         t6Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146952; x=1796751752;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ABMJK9yGucpmzJjbnLrU2tmLmsD8crf5MwIT6j+YNgg=;
        b=xvH87wVsEQUGMeJrF9dJV2hVkNvp5/0A1HXnh9iuD8fvUoz4mWnsa/XBxLktUkIlfa
         bzXtg+yztZbyt4P0ZR+rp/N09kTi365FzeOZz+nKOUR4ZHSn8sJzI796KHmhqxRTmQuX
         1EaU+Fsl7svqGc/jKT8pegMEdayFz7mLlK07k/dMfc8spB34dv8f/mAfSis3Bfs51hGI
         jDdnUUP1kN1OaOz+yCEtU9HjbM9YZZLKjVe4RUCIYaPjm0+4RR2PHLMPhk7L41T4PFEt
         uOHY56bKBnwAKy9LFDeZBWC4KpcawtSTxIEjG6z1I3OjT+JBft4awArEPsIEuA3WCGxW
         J/8Q==
X-Forwarded-Encrypted: i=1; AL+hErGhhXEwuPsUj15qtFgezEs87f5uphNyZ+GOSyV8/fT+fpfQR2IvvGbg+sR12EAIQfy3U5O8@lists.linux.dev
X-Gm-Message-State: APuU4Z+LgsFb2BbBrujE3+IPsORUpV0oNruSoTzNoNcVsbJqdZHNvO4x
	QhosUCjuLInGryTHeG8bXl7d+dG9+W5+j9pzmqTKuJf2OmBMuEfeG4L9sPiT5WhWZSoB04UDCy2
	gDDRBavRiWA==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6018:b0:381:9593:9984
 with SMTP id 5a478bee46e88-3857151d6abmr34216667eec.37.1796146951228; Tue, 01
 Dec 2026 09:42:31 -0800 (PST)
Date: Tue,  1 Dec 2026 09:42:06 -0800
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
Message-ID: <20261201174206.1431879-1-irogers@google.com>
Subject: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop dead
 eDP check
From: Ian Rogers <irogers@google.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Guodong Xu <guodong.xu@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
parameter check for !dp || !mode_pclk_khz || !dp->connector.

Today neither check can trigger because drm_mode_validate_basic()
rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
dp->connector are initialized before mode validation. Keep the guard in
the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
instead of -EINVAL, and drop the unreachable check from the static
msm_edp_bridge_mode_valid() callback.

Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
helped analyze the callers and prepare the patch and commit message.
Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
DP/eDP hardware is not available.

Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Return MODE_ERROR instead of MODE_BAD in msm_dp_display_mode_valid()
        to match the "invalid params" error (Guodong Xu).
      - Drop the dead if (!dp || !mode_pclk_khz || !dp->connector) check in
        the static msm_edp_bridge_mode_valid() callback and drop Fixes tags
        since the checks are currently unreachable (Guodong Xu).
    
    v1: https://lore.kernel.org/r/20261119171046.1536673-1-irogers@google.com

 drivers/gpu/drm/msm/dp/dp_display.c | 2 +-
 drivers/gpu/drm/msm/dp/dp_drm.c     | 5 -----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..e01a43b17ca3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -759,7 +759,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 
 	if (!dp || !mode_pclk_khz || !dp->connector) {
 		DRM_ERROR("invalid params\n");
-		return -EINVAL;
+		return MODE_ERROR;
 	}
 
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index c1e4147bfef1..c21e2bf4f22c 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -249,11 +249,6 @@ static enum drm_mode_status msm_edp_bridge_mode_valid(struct drm_bridge *bridge,
 
 	dp = to_dp_bridge(bridge)->msm_dp_display;
 
-	if (!dp || !mode_pclk_khz || !dp->connector) {
-		DRM_ERROR("invalid params\n");
-		return -EINVAL;
-	}
-
 	if (msm_dp_wide_bus_available(dp))
 		mode_pclk_khz /= 2;
 
-- 
2.56.1.839.g22a8290db9-goog

