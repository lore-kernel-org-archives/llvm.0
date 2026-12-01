Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.110
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796088306;
	b=0v5dmJq15zAalFY5Jf5UPqikDTGo2YGt6jDivgXl46FolLtCF94KPwvWkmTZfzjV65KU
	 8XdBiOPvtzFm1hZQLg8Rs6aTMtEognQxRe2gB6BOK1vBI7lhOC2bDiow4qJlrKkipGUZl
	 LCFbtDgqVYpTC0ydZzqVFYnaC1Xzo8rfFnglM5qyD/3SIyxzFYQ/XBUf8mLc/usKHWtmh
	 urkIRcJraZWxz5IChKq2zK1kQeh+Wk556b6DqAvvVP80pff7688gpYZVJ4SDY9JHdtOA2
	 XK8TDrz5KUCpXG588j8hgiIJcpUGAlXtupsD/IXPn0SwM05qddF+lzusjMEHkG/08ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088306;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CficROsqRD5LtDSVpVxlc8qBpVxC85PFVbOuZnjmyD4=;
	b=QCEgIMPMMU3zbBDkqGAPCW8nt+BIvkb93Gojy72+rp0mSWv7r4G22DF3Mb+5Z6suWqmy
	 6Zpo/L6ILZp2f3t32WWJpCkxvekNcsSiiNPGPFZ3Bwet1oakB7bvmLcLf1/fG8psc3R0W
	 9t7ZzFd02UeL8a7V3txNfKzn58o6QgfGUkLyFOLEWMb/M7mSmTGUyyVUgQqUvXsQT4iYm
	 tIELu7pDSXzt21AbVv7PasisFB43Wb07d3VxGRjl2sCCJJOuGu4qSCzTwbuughRF1X084
	 lEymyBGIXaz68r7Sj0i8zmpEohAZFb6O8yU2PhOoSxvmfeNtAXPbqOYdJl0kJP7qf0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.110
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2110.outbound.protection.partner.outlook.cn [139.219.146.110])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA20606A31A
	for <llvm@lists.linux.dev>; Tue,  1 Dec 2026 01:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=b6YG9zEnyvGfawLqUEeje3qE7b5tFZSyBbw9Af/Q3aax9I3wai01ScYUOOuvmTZ3tTzL432omCCsNJMIa8bnCnPXGYUg0eHrQLAbzU5NWx46opd0PyosJkdA2cYo/ZJQ2YeexWdRBsUblf2naktM44c+filD4siHJd2Nk6suwteixAFLfWyr9BfB1ZJDojjr2gruETbDLlN3laEKQuhAXPUHw0OwJmg7MlBD9hkYyuSFT6Tm2YqNkbyw/iWZj3vnS6pl6UYxFWqa6teWavSlJDnVih9ZidkCaROYHwvqCvxpiUaXJ0GtJu4NxTC5/p+2U7agzWGPOR2HhEo9ml1A8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CficROsqRD5LtDSVpVxlc8qBpVxC85PFVbOuZnjmyD4=;
 b=J4/S/VsonTqMlR9fQVek1rJe+5V/nShc98qcg6OiAHv7o2b26LdCvQm95k+r6Abc+HWlwiFzHgWDAA1ffqzzLi/JdK1gGrwL5R6/JZ5Uuzrqzf1cVTdIY0DN6lmPnNVRVi8dTZJzDoRHoO2nI5D3R+uWbGfm1sm4VRsccWUKlcekbW/MExQAx5aR/ANe2SmqBq1PYCrnqFgj+FAc8e4Yye0kfTUCMNT/zLEf3GFG/zHiblAUhWOryYWuLp4N5t04uYGa2p/r5yN2LpfphTNiHVAToQayTx0M0U3TGh/XJs2YoTRCxHvUeqjspwQM7BzG/oh3MGmetL/FBIl0GInF1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::6) by ZQ4PR01MB1155.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:15::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Tue, 1 Dec
 2026 01:24:54 +0000
Received: from ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
 ([fe80::e7d4:256c:b066:850d]) by
 ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn ([fe80::e7d4:256c:b066:850d%6])
 with mapi id 15.21.0639.015; Tue, 1 Dec 2026 01:24:54 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
CC: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam
	<mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
	"linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
	"llvm@lists.linux.dev" <llvm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jack Zhu <jack.zhu@starfivetech.com>, Minda
 Chen <minda.chen@starfivetech.com>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggMDgvMTBdIHBoeTogc3RhcmZpdmU6IGpoNzExMC1k?=
 =?utf-8?B?cGh5LXJ4OiBTZXQgLm93bmVyID0gVEhJU19NT0RVTEU=?=
Thread-Topic: [PATCH 08/10] phy: starfive: jh7110-dphy-rx: Set .owner =
 THIS_MODULE
Thread-Index: AQHdgR3QZEQqolL6Y0KJ9v/CG/YLj7dHYnCQ
Date: Tue, 1 Dec 2026 01:24:54 +0000
Message-ID:
 <ZQ4PR01MB12028EEE473077B892563672F24D2@ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn>
References: <20261130225428.99361-1-irogers@google.com>
 <20261130225428.99361-9-irogers@google.com>
In-Reply-To: <20261130225428.99361-9-irogers@google.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: ZQ4PR01MB1202:EE_|ZQ4PR01MB1155:EE_
x-ms-office365-filtering-correlation-id: 52a58589-e923-42cb-42c9-08df4f49e74b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|261022075727099003|38070700021|10067099003|56012099006|261009223027099003|261021121427099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 NP4YP7NR5Ug49GN01ANV+AgTMWFEIYg2OG2IJ/8ZgxFJmDC/qBdcwcXVeosPhRzNErm9QXq0cDCvUPtkxDmLl30SDlBW6bwCWoqVPhiV7nl2BttMsj/vdDLA8mRkDpYbuxPE1m5axzUy9w0a6Fy5D2Zim7xk9gGqEJNTI+aaweHldjvQCC0O603Ytpqo2mYaNeRgqEgZYglYkeeM8b0m4SAldIDxUTIyDRc9wM5CIXqvOzXKm8XUXSIRbUqfZ7lBHcsKmXfyi18trALEEZwZ6KQn1oPX2hAy4PUGLMa1XsUWWGXfWKqtajI8w/IaNuXjPWBwlVB0Cp+vItHG/aTq5+k4tpCSnVWkbfoMmedooutC2pgo+VaSW1tidnxC+/sDZWvby+OcodKZDuQAv/WT1jrh8h4csMo3BVg+v4KM6gFIVkjrNaWZ6zeZefdXWZA2j0691HGK/wfW21t1y4aIlhA/q/qtoxq1kSrdYMwnjPrJe9pPNGS6ydbTxXqhUgIQw9bgkoY6Q/Nzpig8+t4G8bs+/EtVWv/pfRTHOV5aZJxT8Yz7ZQBbPmPDyVWBDa9F
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261022075727099003)(38070700021)(10067099003)(56012099006)(261009223027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MHZKVWtaa25CcUdtSS92WWcvdUZzbFNhTklUVXBleVVZQjRINnRPdkRkcmlZ?=
 =?utf-8?B?cjdYc2h1T1dXMzVqU3J6VFMyWXZaVUZnTFQ1UHVqSGd2U1FqUVNkTEtWSWJC?=
 =?utf-8?B?K1JJNnZtM2RaTWhxSkJsVXJKaTIzRTVtYTJMeDcwMGRMb1dJcEQrUmU3amNI?=
 =?utf-8?B?b0tzWmg2NmhFM0t1SzJxZmx0YUgrY2QyU05WQjJ4NDNkQk5ScDVLa3BRVGJY?=
 =?utf-8?B?eFZtN1dQbFBGWnZSVFdxZTIvb2NxdkxDL0pkRkVadWcxemNKRjI5eHpVSW93?=
 =?utf-8?B?Nm1KOFdPVkN0d3BXTU5pdkdNR0F1eUFKbEF2djVlM2p2T0lUN1EwMTRSekRD?=
 =?utf-8?B?N0x3U0pFTjJoZzVodUlkanIxL0t6dHVXU0Q4MFhKdW5ld2R1UUlJTHNOdEZh?=
 =?utf-8?B?cTl4RHRJSXcwMFgyMXRnZzIvTU5HVjNXU1BFbG5tUjlldmFhaTBmYnAwNHFX?=
 =?utf-8?B?eVVoUnZnSlV5NE9OMW0wd2ZmTmRjSStOTjNaOVNLQjRTcHFaZHFMaVJWbXRz?=
 =?utf-8?B?dEJsKzF1djl4SEk1TTlkaVJEaldNQkZwOWh5Ukt5SlkvUzNZQS96NTU3RUxa?=
 =?utf-8?B?bm9QdXdhc3V4anFLV3g2MXRHajF6RlBiYklQdUVwM1QyQTNpL2ZhNjhPbXMv?=
 =?utf-8?B?dmZrVklDYjBnSTlVVldXNEJYM0xPeEJieHVISmRXRDY5aGliMjlSQU4wVEgv?=
 =?utf-8?B?d3VVYWo2SVN1N2F4ckl6NzhPYWh6MlNzL1NCMTlUbExQQjFwNlMzMW4xTU5j?=
 =?utf-8?B?TERoeVBjNGV0SHozV2Z0ZjVJWDZoeXM4VDZPMm5YOUNXYWdmTzFPa2RiOXhj?=
 =?utf-8?B?TG9iemYxWWVrZ24vcHRkNFdGdlh5MVJ4TVFIc2NxRm5nRktScEUxd3N3NTlu?=
 =?utf-8?B?VDRFQ3RDQnlXUDNCOFFqYXk3R0FQY2Zrb1hqSUo4SzYyMDFTa1VlaU5NbTFZ?=
 =?utf-8?B?UkNqeTBWMWdUUEp0THJFSUxIVHZKRmxUcGlyUVZsWmErYi91TXEydnBBZ1Jo?=
 =?utf-8?B?TEJnVFJKS2FKc01menh2YWc0OC96ZGpjVkMrRXBpZ2FndmNHM05uK2ZYZGFO?=
 =?utf-8?B?SG5zbFhtNHdDc25sNkQ1bVV0TGlDTUdvTEI4b3lNMncrQnBLWnFlWWFhVG5l?=
 =?utf-8?B?Mmp5ekRjV2tXQ0tWMVhmSnBzRDFBZTBYOFFlZUUyWmF1ZmdKbTlUWGtRNFI2?=
 =?utf-8?B?WmdMWXJKQUdWdG1EZEI5TlJLam1yQmVOcXpOVFFLcFRwNmJsL1RiNFNOZWZ2?=
 =?utf-8?B?Mm9MVEgyTnBlVXNHcFIxUzFkR3pCWURvQWJhT1JETmtHcXA3c3hiTWJZRmhZ?=
 =?utf-8?B?T2kxRkhxZEg0bUdkN2kwR0tNdHVjaUwxZ0pweEQxMzZMMFpjUCtNN1d5Ni8v?=
 =?utf-8?B?MFVpdkpoaG5GS21JeDc3UThNR1o3bGlYWmUzaE9Za05uMWxORFJhTUJuWlpF?=
 =?utf-8?B?eHNxNXRGeXBZOG5rWWxLa291VFQ0SmJWeDNXblRBbjFEVXZ4RXJQUWl1Mmw4?=
 =?utf-8?B?TmZGM0FObVlUaFZkSllIck1rbVdnUndUblJqcVd3U1gxR1c0dyt6TEZ6KzlQ?=
 =?utf-8?B?NVZkYTVDRUxhTWt0bHVMOCtCVzRMTGVlc0VFblYvVlZrZnBOU05wVXFSNmVJ?=
 =?utf-8?B?d0FkOFI3d09mTitZK2t0T2ZGZU9Jc0dwMUpPYnFXeTcwREVKQWVzVGhqUmZk?=
 =?utf-8?B?VEdwckw4MXY1c3hWSFVpaEQ3WTdHUkhwMnJmRDFmV1EzQk5OSWtYR3paSGw0?=
 =?utf-8?B?VmU0b0FuT3R5ZTdtR2RaZzhrRFVKUm9vOEMzaDFTa2s0Y3VkYm8vblpiaEp0?=
 =?utf-8?B?UG1HT1N4NktxZFI4Z0k0TEVjU3Y3clB4WkVzZy9NWUpsRGtidk4zNFIxclZs?=
 =?utf-8?B?dzJjRlNPRHlMODJnV1BzeG5ybUJERkQxUWl4cSswaUhUb010eVcyOGFBSFg1?=
 =?utf-8?B?a01TWU1WYVFVUTl0a1pMdVI3OCt6Z1FERmxtUmtKekpPa2d5TGxGbE1yVDJm?=
 =?utf-8?B?NG9zUjRiVk1VY0dNamtMMVFKYkNzM1VtOGNrSVg4SDN3a051cVAwSVBMYllJ?=
 =?utf-8?B?RHllZ0czaWY3Mys3RVVmWmk3YmJJOExaZ2NCL1BONlFhQk5KMzRSaGhnQjlD?=
 =?utf-8?B?eXhSRHJSdXdMMzdLb0grdGtIWlRvaDk2dHpza1Zqb205dWFOZWpzeGVMSmsr?=
 =?utf-8?B?Wk52WndtYnRDcXg4MUVGTlJUcEVDSGtOOTdPQ0dHbDF6ZThuRHZNSWJYblU5?=
 =?utf-8?B?SGIzNmk3dWF4b3ErNFM2NTBkamw0L2NQZVp2VG8wVzhod21FTmlLZ0Y0SG9R?=
 =?utf-8?B?RVhmWjJlU2pZdktWK1l1YTVFYnRSbVpUeXRQL1ZCUkJpRElEVG8yN21vTzYr?=
 =?utf-8?Q?kej9K+2iktu06iII=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1202.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 52a58589-e923-42cb-42c9-08df4f49e74b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 01:24:54.0994
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rtC99RfDy1UNBctpZcGaU70n+Jb+u9f0Fsm9ANcTyz1LzZtNuHShenPTsUdeJz9FK7445Unp9C8cw/Nu6JGnD3xHgBco1S3fjHo6IaHLDLF9DCL7XsxI5wy4NGTC4106
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1155

SGksIGxhbg0KDQpUaGFua3MgZm9yIHRoZSBwYXRjaC4NCg0KPiBwaHlfZ2V0KCkgYW5kIG9mX3Bo
eV9nZXQoKSBjYWxsIHRyeV9tb2R1bGVfZ2V0KHBoeS0+b3BzLT5vd25lcikgdG8gcGluIHRoZQ0K
PiBQSFkgcHJvdmlkZXIgbW9kdWxlIHdoaWxlIHRoZSBQSFkgaXMgaW4gdXNlLCBhbmQgb2ZfcGh5
X3B1dCgpIGNhbGxzDQo+IG1vZHVsZV9wdXQocGh5LT5vcHMtPm93bmVyKS4gQmVjYXVzZSBwaHkt
Pm9wcyBpcyBjb25zdCBzdHJ1Y3QgcGh5X29wcyAqLA0KPiBwaHlfY3JlYXRlKCkgY2Fubm90IHBv
cHVsYXRlIG9wcy0+b3duZXIgYXQgcnVudGltZSwgYW5kDQo+IHRyeV9tb2R1bGVfZ2V0KE5VTEwp
IHJldHVybnMgdHJ1ZSB3aXRob3V0IGluY3JlbWVudGluZyB0aGUgbW9kdWxlDQo+IHJlZmVyZW5j
ZSBjb3VudC4NCj4gDQo+IFNldCAub3duZXIgPSBUSElTX01PRFVMRSBpbiBzdGZfZHBoeV9vcHMs
IGZvdW5kIHdpdGggQ2xhbmcncw0KPiByZXF1aXJlX2V4cGxpY2l0X2luaXRpYWxpemF0aW9uIGF0
dHJpYnV0ZS4NCj4gDQo+IEZpeGVzOiBmOGFhNjYwODQxYmMgKCJwaHk6IHN0YXJmaXZlOiBBZGQg
bWlwaSBkcGh5IHJ4IHN1cHBvcnQiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBJYW4gUm9nZXJzIDxpcm9n
ZXJzQGdvb2dsZS5jb20+DQoNClJldmlld2VkLWJ5OiBDaGFuZ2h1YW5nIExpYW5nIDxjaGFuZ2h1
YW5nLmxpYW5nQHN0YXJmaXZldGVjaC5jb20+DQoNCkJlc3QgUmVnYXJkcywNCkNoYW5naHVhbmcN
Cg==
