Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510395;
	b=A0R30cyn4P0J6HAzE/Kf6XCWvij3DfAj1QchleWimvfiIlx9i+tBiZmYOPIGDvd3N8Hz
	 Q7rZU98r4NrN+hm6dtiYr+l5jWFUVDnarbIQ0hByuirAdvwQ7GdlUuWdAiVeUd6Nrys5X
	 4b2F72HHTj/DqoZNyZ21F6/7pejXE/E1ww30Yv9Q03fWcchO7zu/nm6rQX6oBaEy4cxNf
	 kL3yzjX9UjoMI74L3NFH0tnsnQBjd3nw3hriSQZ+UGYwITixWha0H47PzEy6zPHh+QynQ
	 +K5YD5HqDawyEsh42KDFLQg5RLR6XLAwaJoJ3pnyau7sRt+vD3JPFPX1m9bqg7kHl0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
	b=WYUxoE2P4jYwdr+jJCXHpBA3+SoWuuP1lG5psm4nfsWLw51Es7EyV8eAKeNdFcuik+Fk
	 7ceLZsSYFPeGQng7MFnptkbrSPQxZa9cZN5VWvTQnzPzgvjw+p30bHodx6/Zivu5Ifl95
	 KjkeMM18244esbVi2HpyEIKIp/YbmXWs23xv5bvg/90GqcmiMjAzmeQdQd7lCIyvETWEy
	 vuyObMpo+cvZsAWIU4Pn+3nhR1+vRbxtvsNrucj6kXkleBIzkf5RSBc25SKEd+vFVfmfU
	 tlTsUDzsY3mNEDzouKHSyigRXLS6BskinIZcAs0NjvTFyuTi4SxcNCREKmAioHnc2fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guYey5UY;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA180606A32D
	for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 12:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA180606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=guYey5UY
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso4738185e9.2
        for <rust-for-linux@vger.kernel.org>; Thu, 17 Dec 2026 04:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510393; x=1798115193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=guYey5UYkRlc+gbVpFQxXIYsnWoJEqCkcB5wq40w6uaB2ivviOHduswdeoolnRevLT
         3u8hdw68z6c5SsKc9sAmU1uQrcc547MvWZMHfAhYela3qDOjv1sq5tWQBqkbhjP6oQ4+
         dPUfBiEIydxtbuQuhezhvIXETsSrv5qgZDCtWI+ZNIDfxMYGn2EM1iwf+VqgF7tzghpu
         ILcM7pNHY20otLPl4FzDxAgzHinM1FHQCyebdH7iXbnkaltcJn4QFaekmlp3DtiX2YCX
         7i8l9NspcXJ13rrXnRo2/LNOXzSP+ii21h2oRSlXofrS1T09gsbcqSDNCI7TlaD2vqp0
         vjPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510393; x=1798115193;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/UKM9VwzFTjXoBLq2a8vSWUOGrVzo0mpSrz3Za8a65M=;
        b=Dxx6ofM+Ci2v6iTVCHoV3ABZRLGLjebDhA+OKSJOkV+s9lw76ZgC+lbUl4HjdVo9V0
         aII5toQmSmhwgN5nsmMWa9rUHHUNFR3hCHp0pCqyO3si8ivF5z29oMFLZG634H8qOy0n
         3Q3pX6fuWBWou6aKc272Kc3aaY/U3W3iOzXWhNvh3EEhUNQeKJIedrNoCxrsof2qNema
         zOswPdWTLvZTMZRAQRFGVI+2xc2A31UGQcoUIEzaeFxLqzKtiqWUTlpWMTuYZWKgyV8o
         B446OmsrjjMi9mG+5ys+5DWPIYGt6QHZcF0OruPRPgAR4zsn1rwMT0ssaBUYW+7bGelM
         bOVQ==
X-Forwarded-Encrypted: i=1; AL+hErHQjRaFh+dVnX+K7lcqUdjf8igChfwciUOvpAttlrAxVhHzRSUX2oDAViSxoROLFn/h28ndV2C3mG2Vx0+nHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTwfj7wMpEv9MuOV8rXf4qYqM4tyFcQYXkQfgAKdKnQfaCfywO
	xmd1PlDEfmcQl7PFpxb3v3OAgsH6rhgKF2OozyjHWqfzVm+fDJsrRCwK
X-Gm-Gg: AZFdTZdB0D8MYiW2Xtx7F10yybIf+DHO0BrIg7wPT4zxlrOutbmJhMp12rGcLzoofOB
	RE2S3nuL3dxisr3SlXdmvSEXFVT4HtIBHybdJKFfqyyS9WTOE+WWRYpq91IFWHNKgVqvG0hQTsT
	LQPR/K14UlLqTWksKb6ERG/jXGkUHIGVBO77O+uexD2bZ2H/qCayWXoIF1j0erZU1lND/vviLvx
	r/cvjPaC+p6CrJumbxMSX/y5NR9ATrla4CbtE8WWCgAhwqWVg3dkxbi/U0uw2gWEG4zEvqtNRLj
	SwmOzLYNYtyaxlSxdlVmGdzjgvCRCK1Jbs6bPIiBKtC5p2i5RIJ4c9US9Ej1sIKxIe3ZXRv8U95
	H0JDWjN64VQBRtl5MnrlvgBbkBhKIYr9w6IZ4z34Os8TBdAqjycSwxmrr+RqRRQ1ggNetSQ15dn
	ZjBTnVuI/++qabnff8PtU7oyneue3KsnbeAgdVdnVcoK/Yc/y1Xb6lLPw/bEMzDygVdf4EGwdO/
	wSMue7CcdjtwPyq0QDkPQD/9pDzcL8pKSQVPy56TA95244fCIkeBaQ0HdaVwlDQYjZ+/Rw/Dgol
	WqzYUAdEFRJWGfIwqJz7u/4fCUWh+r09V751IVCSFhDTr2MP00WIUg==
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bd9e116e16mr32399125e9.25.1797510392944;
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm12613559f8f.32.2026.12.17.04.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:26:32 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mario Limonciello <superm1@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Melissa Wen <melissa.srw@gmail.com>,
	Min Ma <mamin506@gmail.com>,
	Lizhi Hou <lizhi.hou@amd.com>,
	Oded Gabbay <ogabbay@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Ian Forbes <ian.forbes@broadcom.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev
Subject: Re: [PATCH v3 10/14] drm/vkms: report the device type
Date: Thu, 17 Dec 2026 13:26:14 +0100
Message-ID: <ayPU3gowgWOdwRrv@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org> <20261216-amd-staging-drm-next-v3-10-d86f404866f2@kernel.org>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 11:52:53PM -0600, Mario Limonciello wrote:
> Set the DRM device type via drm_dev_set_type() so that the generic
> dev_type sysfs attribute reports the device as virtual.
> 
> Signed-off-by: Mario Limonciello <superm1@kernel.org>
> ---
>  drivers/gpu/drm/vkms/vkms_drv.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
> index f851cef4ffa68..56984725a4e5f 100644
> --- a/drivers/gpu/drm/vkms/vkms_drv.c
> +++ b/drivers/gpu/drm/vkms/vkms_drv.c
> @@ -201,6 +201,8 @@ int vkms_create(struct vkms_config *config)
>  
>  	vkms_config_register_debugfs(vkms_device);
>  
> +	drm_dev_set_type(&vkms_device->drm, DRM_DEV_TYPE_VIRTUAL);
> +
>  	ret = drm_dev_register(&vkms_device->drm, 0);
>  	if (ret)
>  		goto out_devres;
> 
> -- 
> 2.53.0
> 

Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
