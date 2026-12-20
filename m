Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760846;
	b=jKzauVh6/cR3jbYNcryoso2AQS2AroloKORjtM4hThwn5iViKjVKs8oPbp4BxiBbBWYo
	 OL+UYAs7HOfAHXYNJvGnOrEZxhsVN+7ET37upi+ftxbtb9I6dqOXCm/3PPuEEagOdlAeq
	 j8DSjGhnT9ejWhkvamUOk4QZknOQ3a7i2X1z5w4M2TGTmN8Q+358FBi0SVpVxzrqCYGWr
	 rRX1Am6v+xOKi+g9MCCgys1ZhC11h1sSImdTb5/y5FFOcKNMjbRYqAzkuqqWq1Kejrwzv
	 diwt2N/SKBAYfGqP9z/xT1V4gam3t2D/vhhUUDa9qu1AWz9D5hXlsLRV/4SSkX/uYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760846;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=vaIgBFOUMGdGvqmep+rZ9/xoYXpRX24Chkvj/9g41Mc=;
	b=0bys1cSAvdZTV2vvnXCLpuGeSo/vU7wOxydAZ9ccD/YEduCv+jdUoh8Oqyzls6ra1KWj
	 dKaHJyMP/vfqidAjsrjgID/F2ct9Muau7yQNfqCO7Sdht+Z6rXNSzbsC9yh1TtSZyzaIe
	 R8OAJrCAzv14EMbvI3uAUNoHMVG+btUeQGlbH+dBDbpoTr5dZUNr3ChnuC7FZW5K0xFXU
	 vfDEpJH6M50eLGRyOV5xaackQKlxyDYbE8nDIt4e7toy33B/iJv6c4B6lOLZc7wWNGL6y
	 HgdMaJBtQ1FU3A/GUnRlD2QpFVzbuJBscxM0GjdOT5S4kzovVxmbS+JQ02quesve6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=ikaXOrHP;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5545606A689
	for <llvm@lists.linux.dev>; Sun, 20 Dec 2026 10:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5545606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=ikaXOrHP
X-UUID: 36606c88fc5c11f1a7aecdb2598be72c-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=vaIgBFOUMGdGvqmep+rZ9/xoYXpRX24Chkvj/9g41Mc=;
	b=ikaXOrHPuXUpYGI7OKmZou+GpsWaxxYUZcHNEosyCDmTf0jOgRAXRlGh32SMKQxNLEG6jdxdaZbpw/bV7UGTxCPMkVvDuJrHlFbQqQlMQS/f/jjmSMC1FTGuENMRkrqzlgmIl8aicc0LG+YqqSJ5EPX5Be3wNRpOO/x35rZv0yA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e2cdf2b2-9dd5-4c74-a565-ed0483a15364,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:23162b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 36606c88fc5c11f1a7aecdb2598be72c-20261220
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 491691947; Sun, 20 Dec 2026 18:00:40 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:39 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:37 +0800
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
Subject: [PATCH 04/34] media: mediatek: vcodec: validate CAPTURE plane capacities
Date: Sun, 20 Dec 2026 17:59:58 +0800
Message-ID: <20261220100028.2627682-5-kyrie.wu@mediatek.com>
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

The decoder builds CAPTURE descriptors from the current queue format
and sizeimage without checking the buffer's original plane count and
capacity again. Request control processing can update the CAPTURE layout
after buffer preparation, leaving those allocation-time checks stale.

Revalidate the plane count and the bytes available after each data
offset before constructing the descriptor. Reject an offset beyond the
plane length, then compare sizeimage against the remaining capacity by
subtraction to avoid overflowing an offset-plus-size calculation.

Leave the existing virtual addresses, DMA addresses and descriptor-size
assignments unchanged for valid buffers.

Fixes: 8cdc3794b2e3 ("media: mtk-vcodec: vdec: support stateless API")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/mtk_vcodec_dec_stateless.c        | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
index d893036fd974..da205fc8d338 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
@@ -276,6 +276,8 @@ static struct vdec_fb *vdec_get_cap_buffer(struct mtk_vcodec_dec_ctx *ctx)
 	struct vb2_v4l2_buffer *vb2_v4l2;
 	struct vb2_buffer *dst_buf;
 	struct vdec_fb *pfb;
+	struct mtk_q_data *q_data = &ctx->q_data[MTK_Q_DATA_DST];
+	unsigned int i;
 
 	vb2_v4l2 = v4l2_m2m_next_dst_buf(ctx->m2m_ctx);
 	if (!vb2_v4l2) {
@@ -284,6 +286,16 @@ static struct vdec_fb *vdec_get_cap_buffer(struct mtk_vcodec_dec_ctx *ctx)
 	}
 
 	dst_buf = &vb2_v4l2->vb2_buf;
+	if (dst_buf->num_planes != q_data->fmt->num_planes)
+		return NULL;
+	for (i = 0; i < dst_buf->num_planes; i++) {
+		if (dst_buf->planes[i].data_offset > vb2_plane_size(dst_buf, i) ||
+		    q_data->sizeimage[i] > vb2_plane_size(dst_buf, i) -
+					 dst_buf->planes[i].data_offset) {
+			mtk_v4l2_vdec_err(ctx, "CAPTURE plane %u is too small", i);
+			return NULL;
+		}
+	}
 	framebuf = container_of(vb2_v4l2, struct mtk_video_dec_buf, m2m_buf.vb);
 
 	pfb = &framebuf->frame_buffer;
