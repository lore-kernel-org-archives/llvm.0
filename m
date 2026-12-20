Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760855;
	b=VqcSRYelXnpaWd74oVB8PwQlgCy3MGRHthGbutZRO2yhT6tpEmQaT5Tg12zgvH9kq3w+
	 eWJPkXXYeR8zakqRu1oMIVPntO9oQY+Ji4JdbNEcYncjpevrdmUa6bcfi1pyY8mAf5mvM
	 oST3Su9Q/KyS/EqboRl5c7ae92+Ybub15cbXyidHcQuXthHdXbVUyToOgvndQVUMZL7sw
	 leut6B9RKNyarh22jhTKGPUEPmDUqh+nv48Tee3IeQIBxWdcxP6D1HvZy7vQs4U1d/kGG
	 G9bJ5R5s1COvuwjWdFNbfn7KXmWRiqkF/3n/CYKNTJn7ZOU131katc29AU/N/c9esZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760855;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=RQsBvSMMUaxucq6pIQbLRHL1qz+eLjkRzzMXuCMy8mw=;
	b=zac9UEHgi4nrFhPBflvJT0xTHUvMdN5seFjsm868naBxb62uqXm8JchahRiaq8c9B688
	 hlSYk69YzlVvupNuTmy0+6eVdMhoVl9CPadButfBLQ8W41gKHFhtUB/+D7AJ/cybSOrLn
	 tteG2lwV7feSEGQsdGKgMuFAw0dFmRe8e/7W6rpCzplNra/5bebdC8h/tFFm9Ajoch6GN
	 Lgie6jLgkiGjnvsMxeYukH0p+aFd8A3PpnWhWxIeoRxvdq/j6XbermsQFVvKWPjjUdQfJ
	 +wjswdTiQCqF6Kd2Q/VgzuqKh6dwg6YnuZwgeNdzAi95L0Wy73I7KpqMxYfJGQC9ysQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OTpdwpFv;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FD9606A338
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 10:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FD9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OTpdwpFv
X-UUID: 3a70027afc5c11f1b9cf3d4034dccee2-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=RQsBvSMMUaxucq6pIQbLRHL1qz+eLjkRzzMXuCMy8mw=;
	b=OTpdwpFvF4d9QM3sWAxLbJM8FZSAW5+nkbRbLR+KW15X9Galiu6texLDwnxSRDXjqQZe25Q4vkZtdsWz48QkR9LXzeP0WVb0ZXsKznEXdXJXnlp94MG7J+QJb6ff9Dd8wZANbx9chuuisBRye4xFRHZaS6H8nE5aQ4U+ZowlssA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2f6270a3-37ce-4db5-aa40-6b31e7288260,IP:0,U
	RL:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-30
X-CID-META: VersionHash:d36851b,CLOUDID:7ade9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3a70027afc5c11f1b9cf3d4034dccee2-20261220
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 226344376; Sun, 20 Dec 2026 18:00:47 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:46 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:44 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 08/34] media: mediatek: vcodec: validate HEVC SPS geometry
Date: Sun, 20 Dec 2026 18:00:02 +0800
Message-ID: <20261220100028.2627682-9-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

The HEVC decoder copies SPS dimensions into its firmware parameters
without checking them against the configured CAPTURE geometry. Zero or
oversized dimensions can therefore reach LAT buffer setup and firmware
submission with an incompatible CAPTURE layout.

Reject zero SPS widths and heights and dimensions exceeding picinfo.buf_w
or picinfo.buf_h immediately after obtaining the SPS control. Perform the
check before copying parameters or setting up the LAT buffers so failures
use the existing LAT-buffer return path without starting the firmware.

Preserve valid SPS parameters and existing CAPTURE addresses and offsets.

Fixes: 2674486aac7d ("media: mediatek: vcodec: support stateless hevc decoder")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c     | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c
index 015d9c080cec..7b302ef8ffbd 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_hevc_req_multi_if.c
@@ -607,6 +607,10 @@ static int vdec_hevc_slice_fill_decode_parameters(struct vdec_hevc_slice_inst *i
 	sps = vdec_hevc_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_HEVC_SPS);
 	if (IS_ERR(sps))
 		return PTR_ERR(sps);
+	if (!sps->pic_width_in_luma_samples || !sps->pic_height_in_luma_samples ||
+	    sps->pic_width_in_luma_samples > inst->ctx->picinfo.buf_w ||
+	    sps->pic_height_in_luma_samples > inst->ctx->picinfo.buf_h)
+		return -EINVAL;
 
 	pps = vdec_hevc_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_HEVC_PPS);
 	if (IS_ERR(pps))
