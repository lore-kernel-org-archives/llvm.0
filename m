Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703361;
	b=cSOQ6bh7zaKHkbb4NPAtDDiLO4Odq++ehRTht4g2BTXCyBQebczxvCe7QqHeo8pVUn2Z
	 5ioKn0rDhmuQsokmwNN0r7hEo7WiSZ86y53C/LXTJ5yYh0W22ciWYiybyRBz7DZyflC+L
	 NPBfYgtKzy/nvpNzFPYCS4ax1gI40muFDlPwa8KtPEIZ4ndmLyFKNYqCtx8h92OaARMEh
	 r3pWS/KkULmI25PHd2CzzKwVR22s9J7OWQNY0FBlR1/FjlWSqYyAx46Q2flirfLBFvVTZ
	 D18VGZ1Mm/DMIRSmaMjt7gYyWWjq4yicWRA726qv3riN/fbBT8M9P1Hp456gB6tYhVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5EP3d/DaX3tLvDVrxVgDLUfW5+dza9oclJuGblob0gE=;
	b=vKeLcQFn8ilpbKZYejnKnMnMeCFPzbDjF7MgD8odZDAJCI5F65Vcnvh3wpf7gAdMWWbe
	 3GyH2EMsQgNrmUD9geayyrqAptX07U0cln1k+jwAVf5dwLyLT7EmosGeRgsfhCYveBqg4
	 QG2479pTn1iktQmQDPk0cCwzKGR+SOovWeAUr/9wqRJ5pGtDyGZI2eYLOlgrPFSA2yTD1
	 T5Xhc755iHopcuGv/OIyMYz90HKNqJmv6pVpP3PG4wKPgNpLwe+Izsgn9V5oog83QGlwv
	 Iw1GXVrHitqqeWekKUbltG0DcYHhFkIkHn3IiK0uedZTq3D67JthpSsQLbAWQNfkCWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uqx4MkEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52D2606A31F;
	Thu, 31 Dec 2026 07:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uqx4MkEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D79381F000DA;
	Thu, 31 Dec 2026 07:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798703361;
	bh=5EP3d/DaX3tLvDVrxVgDLUfW5+dza9oclJuGblob0gE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=uqx4MkEpYRXRTXO9ymHzLapmuM//dm4OuWoeRF+myoBxN+JvCAvm6Llu7wuyN55LZ
	 b7jvql7hGzJ+u/FBLWZeXkhOsApnccvNXLolOnB00Vi78+Snkosh96PDpUT+aE4ekG
	 fligjerOmQxQtOuzHz+OzfAzn3Fx4O9AJQLWmAbY=
Date: Thu, 31 Dec 2026 08:48:02 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Matthias Kaehlcke <mka@chromium.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, linux-usb@vger.kernel.org,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: misc: onboard_usb_dev: Avoid duplicated
 onboard_dev_match array
Message-ID: <2026123150-suffocate-ignition-e14d@gregkh>
References: <20261230185032.700903-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: llvm@lists.linux.dev
List-Id: <llvm.lists.linux.dev>
List-Post: <mailto:llvm@lists.linux.dev>
List-Help: <mailto:llvm+help@lists.linux.dev>
List-Subscribe: <mailto:llvm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:llvm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:llvm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230185032.700903-2-krzysztof.kozlowski@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 07:50:33PM +0100, Krzysztof Kozlowski wrote:
> The array 'onboard_dev_match' of 'struct of_device_id' is defined in a
> header included by two different units: onboard_usb_dev.c and
> onboard_usb_dev_pdevs.c, which means data is duplicated both on disk and
> memory.  The onboard_usb_dev.c needs compatibles and their match data,
> but onboard_usb_dev_pdevs.c uses only the compatibles, thus the match
> data is wasted memory.
> 
> Avoid duplication of match data by:
> 1. Moving the match data ('struct onboard_dev_pdata') and
>    'onboard_dev_match' array ('struct of_device_id') onboard_usb_dev.c.
> 
> 2. Defining in the shared header a helper macro ONBOARD_DEV_LIST() which
>    will construct the contents of 'of_device_id' array with all the
>    compatibles.
> 
> 3. Keeping only array of compatibles, so only strings, in the
>    onboard_usb_dev_pdevs.c using that macro.
> 
> Usage of macro allows to keep the actual compatible only in one place
> (the header), although it means that the header references match data
> from the onboard_usb_dev.c.
> 
> Entire exercise reduce the sizes (built with LLVM, arm64):
>  - onboard_usb_dev.o: no change
>  - onboard_usb_dev_pdevs.o (which goes to usbcore): 24.5 -> 11.3 kB
>    (where .rodata: 17101 -> 3168 bytes; .data 3008 -> 3712 bytes)
> 
> The replacement of_match_node()->of_device_compatible_match() in
> onboard_usb_dev_pdevs.c is almost complementary: both iterate under
> raw_spin_lock and the first calls __of_device_is_compatible() anyway.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> ---
> 
> Both checkpatch warnings are expected:
> 1. "ERROR: Macros with complex values should be enclosed in parentheses"
>    Macro should not be called in complex cases, because it is supposed
>    to be part of array definition. do-while won't work, either.
> 
> 2. "WARNING: Argument '_data' is not used in function-like macro"
>    Argument must be provided because macro takes two, although only
>    first driver uses it.
> ---
>  drivers/usb/misc/onboard_usb_dev.c       | 171 ++++++++++++++
>  drivers/usb/misc/onboard_usb_dev.h       | 272 +++++------------------
>  drivers/usb/misc/onboard_usb_dev_pdevs.c |   9 +-
>  3 files changed, 235 insertions(+), 217 deletions(-)
> 
> diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
> index c39b9c7de78d..1f92ff90a4ea 100644
> --- a/drivers/usb/misc/onboard_usb_dev.c
> +++ b/drivers/usb/misc/onboard_usb_dev.c
> @@ -30,6 +30,170 @@
>  
>  #include "onboard_usb_dev.h"
>  
> +#define MAX_SUPPLIES 6
> +
> +struct onboard_dev_pdata {
> +	unsigned long reset_us;		/* reset pulse width in us */
> +	unsigned long power_on_delay_us; /* power on delay in us */
> +	unsigned int num_supplies;	/* number of supplies */
> +	const char * const supply_names[MAX_SUPPLIES];
> +	bool is_hub;
> +};
> +
> +static const struct onboard_dev_pdata microchip_usb424_data = {
> +	.reset_us = 1,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata microchip_usb2514_data = {
> +	.reset_us = 1,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd", "vdda" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata microchip_usb4604_data = {
> +	.reset_us = 3000,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata microchip_usb5744_data = {
> +	.reset_us = 0,
> +	.power_on_delay_us = 10000,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd", "vdd2" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata parade_ps5511_data = {
> +	.reset_us = 500,
> +	.num_supplies = 2,
> +	.supply_names = { "vddd11", "vdd33"},
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata realtek_rts5411_data = {
> +	.reset_us = 0,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata realtek_rtl8188etv_data = {
> +	.reset_us = 0,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = false,
> +};
> +
> +static const struct onboard_dev_pdata asix_ax88179_data = {
> +	.reset_us = 1000,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = false,
> +};
> +
> +static const struct onboard_dev_pdata prolific_pl2775_data = {
> +	.reset_us = 1000,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = false,
> +};
> +
> +static const struct onboard_dev_pdata ti_tusb8020b_data = {
> +	.reset_us = 3000,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata usbest_hidtouch_data = {
> +	.reset_us = 1000,
> +	.power_on_delay_us = 100000,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = false,
> +};
> +
> +static const struct onboard_dev_pdata bison_intcamera_data = {
> +	.reset_us = 1000,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = false,
> +};
> +
> +static const struct onboard_dev_pdata corechips_sl6341_data = {
> +	.reset_us = 10000,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd1v1", "vdd3v3" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata cypress_hx3_data = {
> +	.reset_us = 10000,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd", "vdd2" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata genesys_gl850g_data = {
> +	.reset_us = 3,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata genesys_gl852g_data = {
> +	.reset_us = 50,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata genesys_gl3590_data = {
> +	.reset_us = 50,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd", "vdd12" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata usb_a_conn_data = {
> +	.num_supplies = 1,
> +	.supply_names = { "vbus" },
> +};
> +
> +static const struct onboard_dev_pdata vialab_vl817_data = {
> +	.reset_us = 10,
> +	.num_supplies = 1,
> +	.supply_names = { "vdd" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata wch_ch334_data = {
> +	.reset_us = 14000,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd33", "v5" },
> +	.is_hub = true,
> +};
> +
> +static const struct onboard_dev_pdata xmos_xvf3500_data = {
> +	.reset_us = 1,
> +	.num_supplies = 2,
> +	.supply_names = { "vdd", "vddio" },
> +	.is_hub = false,
> +};
> +
> +static const struct onboard_dev_pdata rockchip_rk1808_data = {
> +	.reset_us = 25000,
> +	.num_supplies = 6,
> +	.supply_names = { "vdd", "vddlog", "vddcpu", "vdd0v8", "vcc1v8", "vccio" },
> +	.is_hub = false,
> +};
> +
>  /* USB5744 register offset and mask */
>  #define USB5744_CMD_ATTACH			0xAA
>  #define USB5744_CMD_ATTACH_LSB			0x56
> @@ -557,6 +721,13 @@ static void onboard_dev_remove(struct platform_device *pdev)
>  	onboard_dev_power_off(onboard_dev);
>  }
>  
> +#define ONBOARD_DEV_OF_MATCH(_compat, _data)	\
> +	{ .compatible = _compat, .data = &_data, },
> +
> +static const struct of_device_id onboard_dev_match[] = {
> +	ONBOARD_DEV_LIST(ONBOARD_DEV_OF_MATCH)
> +	{}
> +};
>  MODULE_DEVICE_TABLE(of, onboard_dev_match);
>  
>  static const struct dev_pm_ops __maybe_unused onboard_dev_pm_ops = {
> diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
> index ab99bf28649e..797213fa1ab0 100644
> --- a/drivers/usb/misc/onboard_usb_dev.h
> +++ b/drivers/usb/misc/onboard_usb_dev.h
> @@ -6,221 +6,61 @@
>  #ifndef _USB_MISC_ONBOARD_USB_DEV_H
>  #define _USB_MISC_ONBOARD_USB_DEV_H
>  
> -#define MAX_SUPPLIES 6
> -
> -struct onboard_dev_pdata {
> -	unsigned long reset_us;		/* reset pulse width in us */
> -	unsigned long power_on_delay_us; /* power on delay in us */
> -	unsigned int num_supplies;	/* number of supplies */
> -	const char * const supply_names[MAX_SUPPLIES];
> -	bool is_hub;
> -};
> -
> -static const struct onboard_dev_pdata microchip_usb424_data = {
> -	.reset_us = 1,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata microchip_usb2514_data = {
> -	.reset_us = 1,
> -	.num_supplies = 2,
> -	.supply_names = { "vdd", "vdda" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata microchip_usb4604_data = {
> -	.reset_us = 3000,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata microchip_usb5744_data = {
> -	.reset_us = 0,
> -	.power_on_delay_us = 10000,
> -	.num_supplies = 2,
> -	.supply_names = { "vdd", "vdd2" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata parade_ps5511_data = {
> -	.reset_us = 500,
> -	.num_supplies = 2,
> -	.supply_names = { "vddd11", "vdd33"},
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata realtek_rts5411_data = {
> -	.reset_us = 0,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata realtek_rtl8188etv_data = {
> -	.reset_us = 0,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = false,
> -};
> -
> -static const struct onboard_dev_pdata asix_ax88179_data = {
> -	.reset_us = 1000,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = false,
> -};
> -
> -static const struct onboard_dev_pdata prolific_pl2775_data = {
> -	.reset_us = 1000,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = false,
> -};
> -
> -static const struct onboard_dev_pdata ti_tusb8020b_data = {
> -	.reset_us = 3000,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata usbest_hidtouch_data = {
> -	.reset_us = 1000,
> -	.power_on_delay_us = 100000,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = false,
> -};
> -
> -static const struct onboard_dev_pdata bison_intcamera_data = {
> -	.reset_us = 1000,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = false,
> -};
> -
> -static const struct onboard_dev_pdata corechips_sl6341_data = {
> -	.reset_us = 10000,
> -	.num_supplies = 2,
> -	.supply_names = { "vdd1v1", "vdd3v3" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata cypress_hx3_data = {
> -	.reset_us = 10000,
> -	.num_supplies = 2,
> -	.supply_names = { "vdd", "vdd2" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata genesys_gl850g_data = {
> -	.reset_us = 3,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata genesys_gl852g_data = {
> -	.reset_us = 50,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata genesys_gl3590_data = {
> -	.reset_us = 50,
> -	.num_supplies = 2,
> -	.supply_names = { "vdd", "vdd12" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata usb_a_conn_data = {
> -	.num_supplies = 1,
> -	.supply_names = { "vbus" },
> -};
> -
> -static const struct onboard_dev_pdata vialab_vl817_data = {
> -	.reset_us = 10,
> -	.num_supplies = 1,
> -	.supply_names = { "vdd" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata wch_ch334_data = {
> -	.reset_us = 14000,
> -	.num_supplies = 2,
> -	.supply_names = { "vdd33", "v5" },
> -	.is_hub = true,
> -};
> -
> -static const struct onboard_dev_pdata xmos_xvf3500_data = {
> -	.reset_us = 1,
> -	.num_supplies = 2,
> -	.supply_names = { "vdd", "vddio" },
> -	.is_hub = false,
> -};
> -
> -static const struct onboard_dev_pdata rockchip_rk1808_data = {
> -	.reset_us = 25000,
> -	.num_supplies = 6,
> -	.supply_names = { "vdd", "vddlog", "vddcpu", "vdd0v8", "vcc1v8", "vccio" },
> -	.is_hub = false,
> -};
> -
> -static const struct of_device_id onboard_dev_match[] = {
> -	{ .compatible = "usb-a-connector", .data = &usb_a_conn_data, },
> -	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
> -	{ .compatible = "usb424,2422", .data = &microchip_usb424_data, },
> -	{ .compatible = "usb424,2514", .data = &microchip_usb2514_data, },
> -	{ .compatible = "usb424,2517", .data = &microchip_usb424_data, },
> -	{ .compatible = "usb424,2744", .data = &microchip_usb5744_data, },
> -	{ .compatible = "usb424,4604", .data = &microchip_usb4604_data, },
> -	{ .compatible = "usb424,5744", .data = &microchip_usb5744_data, },
> -	{ .compatible = "usb451,8025", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8027", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8040", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8041", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8042", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8043", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8140", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8142", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8440", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb451,8442", .data = &ti_tusb8020b_data, },
> -	{ .compatible = "usb457,817", .data = &usbest_hidtouch_data, },
> -	{ .compatible = "usb4b4,6504", .data = &cypress_hx3_data, },
> -	{ .compatible = "usb4b4,6506", .data = &cypress_hx3_data, },
> -	{ .compatible = "usb4b4,6570", .data = &microchip_usb424_data, },
> -	{ .compatible = "usb4f2,b354", .data = &bison_intcamera_data, },
> -	{ .compatible = "usb5e3,608", .data = &genesys_gl850g_data, },
> -	{ .compatible = "usb5e3,610", .data = &genesys_gl852g_data, },
> -	{ .compatible = "usb5e3,620", .data = &genesys_gl852g_data, },
> -	{ .compatible = "usb5e3,625", .data = &genesys_gl3590_data, },
> -	{ .compatible = "usb5e3,626", .data = &genesys_gl852g_data, },
> -	{ .compatible = "usb5e3,629", .data = &genesys_gl852g_data, },
> -	{ .compatible = "usb5e3,630", .data = &genesys_gl852g_data, },
> -	{ .compatible = "usb67b,2775", .data = &prolific_pl2775_data, },
> -	{ .compatible = "usbb95,1790", .data = &asix_ax88179_data, },
> -	{ .compatible = "usbbda,179", .data = &realtek_rtl8188etv_data, },
> -	{ .compatible = "usbbda,411", .data = &realtek_rts5411_data, },
> -	{ .compatible = "usbbda,5411", .data = &realtek_rts5411_data, },
> -	{ .compatible = "usbbda,414", .data = &realtek_rts5411_data, },
> -	{ .compatible = "usbbda,5414", .data = &realtek_rts5411_data, },
> -	{ .compatible = "usb1a40,0101", .data = &vialab_vl817_data, },
> -	{ .compatible = "usb1a86,8091", .data = &wch_ch334_data, },
> -	{ .compatible = "usb1da0,5511", .data = &parade_ps5511_data, },
> -	{ .compatible = "usb1da0,55a1", .data = &parade_ps5511_data, },
> -	{ .compatible = "usb2109,817", .data = &vialab_vl817_data, },
> -	{ .compatible = "usb2109,2817", .data = &vialab_vl817_data, },
> -	{ .compatible = "usb20b1,0013", .data = &xmos_xvf3500_data, },
> -	{ .compatible = "usb2207,1808", .data = &rockchip_rk1808_data, },
> -	{ .compatible = "usb2207,180a", .data = &rockchip_rk1808_data, },
> -	{ .compatible = "usb3431,6241", .data = &corechips_sl6341_data, },
> -	{ .compatible = "usb3431,6341", .data = &corechips_sl6341_data, },
> -	{ .compatible = "usb5986,1198", .data = &bison_intcamera_data, },
> -	{}
> -};
> +/*
> + * List of supported onboard USB devices: compatible and its
> + * struct onboard_dev_pdata. The driver uses both, while the platform device
> + * creation code in USB core needs only the compatibles, so let each user
> + * expand the list as needed instead of duplicating all the data.
> + */
> +#define ONBOARD_DEV_LIST(entry)						\
> +	entry("usb-a-connector", usb_a_conn_data)			\
> +	entry("usb424,2412", microchip_usb424_data)			\
> +	entry("usb424,2422", microchip_usb424_data)			\
> +	entry("usb424,2514", microchip_usb2514_data)			\
> +	entry("usb424,2517", microchip_usb424_data)			\
> +	entry("usb424,2744", microchip_usb5744_data)			\
> +	entry("usb424,4604", microchip_usb4604_data)			\
> +	entry("usb424,5744", microchip_usb5744_data)			\
> +	entry("usb451,8025", ti_tusb8020b_data)				\
> +	entry("usb451,8027", ti_tusb8020b_data)				\
> +	entry("usb451,8040", ti_tusb8020b_data)				\
> +	entry("usb451,8041", ti_tusb8020b_data)				\
> +	entry("usb451,8042", ti_tusb8020b_data)				\
> +	entry("usb451,8043", ti_tusb8020b_data)				\
> +	entry("usb451,8140", ti_tusb8020b_data)				\
> +	entry("usb451,8142", ti_tusb8020b_data)				\
> +	entry("usb451,8440", ti_tusb8020b_data)				\
> +	entry("usb451,8442", ti_tusb8020b_data)				\
> +	entry("usb457,817", usbest_hidtouch_data)			\
> +	entry("usb4b4,6504", cypress_hx3_data)				\
> +	entry("usb4b4,6506", cypress_hx3_data)				\
> +	entry("usb4b4,6570", microchip_usb424_data)			\
> +	entry("usb4f2,b354", bison_intcamera_data)			\
> +	entry("usb5e3,608", genesys_gl850g_data)			\
> +	entry("usb5e3,610", genesys_gl852g_data)			\
> +	entry("usb5e3,620", genesys_gl852g_data)			\
> +	entry("usb5e3,625", genesys_gl3590_data)			\
> +	entry("usb5e3,626", genesys_gl852g_data)			\
> +	entry("usb5e3,629", genesys_gl852g_data)			\
> +	entry("usb5e3,630", genesys_gl852g_data)			\
> +	entry("usb67b,2775", prolific_pl2775_data)			\
> +	entry("usbb95,1790", asix_ax88179_data)				\
> +	entry("usbbda,179", realtek_rtl8188etv_data)			\
> +	entry("usbbda,411", realtek_rts5411_data)			\
> +	entry("usbbda,5411", realtek_rts5411_data)			\
> +	entry("usbbda,414", realtek_rts5411_data)			\
> +	entry("usbbda,5414", realtek_rts5411_data)			\
> +	entry("usb1a40,0101", vialab_vl817_data)			\
> +	entry("usb1a86,8091", wch_ch334_data)				\
> +	entry("usb1da0,5511", parade_ps5511_data)			\
> +	entry("usb1da0,55a1", parade_ps5511_data)			\
> +	entry("usb2109,817", vialab_vl817_data)				\
> +	entry("usb2109,2817", vialab_vl817_data)			\
> +	entry("usb20b1,0013", xmos_xvf3500_data)			\
> +	entry("usb2207,1808", rockchip_rk1808_data)			\
> +	entry("usb2207,180a", rockchip_rk1808_data)			\
> +	entry("usb3431,6241", corechips_sl6341_data)			\
> +	entry("usb3431,6341", corechips_sl6341_data)			\
> +	entry("usb5986,1198", bison_intcamera_data)
>  
>  #endif /* _USB_MISC_ONBOARD_USB_DEV_H */
> diff --git a/drivers/usb/misc/onboard_usb_dev_pdevs.c b/drivers/usb/misc/onboard_usb_dev_pdevs.c
> index cdb6949e18ec..543528a11bdb 100644
> --- a/drivers/usb/misc/onboard_usb_dev_pdevs.c
> +++ b/drivers/usb/misc/onboard_usb_dev_pdevs.c
> @@ -24,9 +24,16 @@ struct pdev_list_entry {
>  	struct list_head node;
>  };
>  
> +#define ONBOARD_DEV_COMPATIBLE(_compat, _data)	_compat,
> +
> +static const char * const onboard_dev_compatibles[] = {
> +	ONBOARD_DEV_LIST(ONBOARD_DEV_COMPATIBLE)
> +	NULL
> +};
> +
>  static bool of_is_onboard_usb_dev(struct device_node *np)
>  {
> -	return !!of_match_node(onboard_dev_match, np);
> +	return of_device_compatible_match(np, onboard_dev_compatibles);
>  }
>  
>  /**
> -- 
> 2.53.0
> 
> 

Does not apply, what branch did you make this against?
