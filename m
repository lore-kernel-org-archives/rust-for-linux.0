Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618601;
	b=d5Y6HhzFgEro46cbMNFh5xT1P62/T16dRVQmLJXIHlV4m9AwOralf3YhJ4jPnvLuwQQD
	 oDofPmjHEzNyYpGzXLZ610Q/v6St6kBpZX4dw+JifQIYNECH8+yt+L/y0TD2TaU7t4OCN
	 iuvniY5XFjLUAewxMk9O83yabX5jB15IGZf3UFqAkUGoDttwIdX+wHjPXEhz19DQBZr5u
	 fExqpS7UmBgbGJKJTFEWwyflqA3P3ib4qCp7vUHbYVHBLqEexpdVOza+aPxM+kGD3cC1U
	 nI0aiShiR7nnNLWJaSpLG60a1oDgr16NMYlvEKH6+manwAMNB0u1y5UaI9QbMyyT7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618601;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Tvv/N/8W0MViiYYEIvEipbmNx0+OWlJi4BVqC2azU+Q=;
	b=PpFu4TxhWw6x1RdXT4EeAYzccKrmP5iqvb2HEUSL/8Kk4C0CRtjUOZxOjKHDEqnIGob5
	 9g5ugNkEp209oGOYj806emGEkNi4Mn/Ks0bp5CbkwmKOfl3SKMG5oK/TL4E1mEz/UIYIw
	 /gGaoLau6MiDALDl4aFlIld63VIHbYH3bjXElwuX3ekkX5dJnTJN9DKZPW5/wSvxf1xLQ
	 eTYH39TYydhF5+ksjCASn/2hqeHG9HPtB9WY9scDuiWVKBwCG/J/NhHzx6GEP57r5vK8l
	 MUkEQSXVmb31LOG8JStYFWX4ZB9G5GaBkxLl/ero1NKIiO+RHlXjv7w9pXeWGAAIWWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ngCTsa4w;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF305606A331
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 18:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF305606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ngCTsa4w
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 949CC1A1B3B
	for <rust-for-linux@vger.kernel.org>; Fri, 18 Dec 2026 18:29:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 68F656044E;
	Fri, 18 Dec 2026 18:29:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6DF8E103C1AD8;
	Fri, 18 Dec 2026 19:29:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618593; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Tvv/N/8W0MViiYYEIvEipbmNx0+OWlJi4BVqC2azU+Q=;
	b=ngCTsa4w1wZ2E72MY1sFm77oykeDbXUkT7xyTFx1v9O8dSh1Ap+p7X+Vjb684F2N2+1yiv
	pXqSiKGr7l8HJfXjpUSgm3DqQ23wBWNF/GYBzbPhYa+3pytCbQ3dOytTMlsLDf7DWOW7r8
	yFTzxsYXQJUl8/6+cm17xMgYsH6AH6Jvbn9KnRdWh8gFcOo2f0O260SOzvhTJInEVbACdW
	hBd4WcrNRfYaJwjnMQ5nNHzOdohQJ64ZSCXDiisjlIaTSpwv5oRTGX0EyXW3ilfnRWcvD7
	wVC+oUKBOwR2MyYSuto506GxglnUjoCf3g3gdFXitTJs51UDUoiTz3Me2lSzSA==
Message-ID: <705da83d-8b9b-473f-8583-e27397ee13b8@bootlin.com>
Date: Fri, 18 Dec 2026 19:29:34 +0100
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/14] drm/vkms: report the device type
To: Mario Limonciello <superm1@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 Zack Rusin <zack.rusin@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, David Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu
 <olvaffe@gmail.com>, Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>,
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Lijo Lazar <lijo.lazar@amd.com>, Ian Forbes <ian.forbes@broadcom.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



Le 17/12/2026 à 06:52, Mario Limonciello a écrit :
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute reports the device as virtual.
> 
> Signed-off-by: Mario Limonciello <superm1@kernel.org>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>

> ---
>   drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ffa68..56984725a4e5f 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
>   
>   	vkms_config_register_debugfs(vkms_device);
>   
> +	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
> +
>   	ret = drm_dev_register(&vkms_device->drm, 0);
>   	if (ret)
>   		goto out_devres;
> 

