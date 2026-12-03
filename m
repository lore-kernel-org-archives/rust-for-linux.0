Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309447;
	b=r97ZOM5v/r3j03QuTbn0w6sXqXi59qtxPkYB0caFVunyFQo5AI5HTu0U1Vfu9wrwDZZx
	 zd0KAvSm7P6xUaiwmHeorHGKk/4rmoWYy2cChv56Tuzn3yQ/5fml7x2pu3iWSHh0FZlnA
	 YGmPpHT8kdB3mkkAkyBW855jG7UxqS6c/OAhm9G1zsR7sBjzt6RwhqOmRDUGWmQQCR7si
	 SeAKk2TudwpwmnIXh2BBXrTmQCEi2QsjwYg5BZXqUYy7UNWFjuuFyLd96jbg2beqiVpoF
	 uAPgZlCe/nF1U2MGwrkc10Q5zad74RKkj4nU3cavRMDIpahf8l2F/ds7Aw98rVO2NyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309447;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
	b=ae8viZWqu0vWeTzVMPsIsALbPfxymX5kaf7/Wcx5wTLY2q3L+cjVUTboCXoOHNAzFmLa
	 EzlJuffjEYOt2rH676xQfdrzerkvo6J0ZcNAPnOQUQT8il2ljWF0KQ6y9s1zIUdVg09LE
	 I7BVhoX50h4FfxdMfYME8fbGmFXyCDC4o2HNQfBMmtRio8lMzmX73/K827FZU60Q35LK/
	 OJHAhCKz423engFXtDuyE9r11hZ4qeOExugLjw83cpN54KfmHMH+oGWsKy7Q0K4XmBqTT
	 cgnNKPSAa/jkWFEkANPSYtSFtwxwS4AKGGnXGK+Z2cl1OZwJCtKy5oHjefdtpj0UsbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yxg+z8fJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CF1606A6A3
	for <rust-for-linux@vger.kernel.org>; Thu,  3 Dec 2026 14:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CF1606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yxg+z8fJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796309445;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
	b=Yxg+z8fJqsLWstxEEosEUy8YyrmUVn5iO3QDNspTF+7okXIC0C3VMxgvxNgb6vQG2wWQYo
	5veL5bzTyYm8zZVqh4Om2VtXl8or6Bnrxzf3JX+/CaYpzjZFUyS9Kyw4qJaurhfZlhHf0G
	Rze7S/oJBYi6YYuBAh/E2kEN6EmJa0U=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-428-8tuKbq8ZMzCHhIVrLxaqGA-1; Thu, 3 Dec 2026 14:50:43 +0000
X-MC-Unique: 8tuKbq8ZMzCHhIVrLxaqGA-1
X-Mimecast-MFC-AGG-ID: 8tuKbq8ZMzCHhIVrLxaqGA_1796309442
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so119968715e9.0
        for <rust-for-linux@vger.kernel.org>; Thu, 03 Dec 2026 06:50:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309442; x=1796914242;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
        b=2M2fXltojAgmb/kdxb3+eXCBEgZijn3zC4Zn6fDYCxxT4zHuLpuQyUNjl6GGYhZry1
         sevbaETLu1Uq2/JkbWn2LoC5amE4/nzZEWQ/V/0xgrW/amCG4NffIhDSXvwu6531pTrL
         rzradarc/1FezVoPlVETqBlF6rcALbthvpnpY5wh4BgeigoKCjDBeQqzR60FjfSzXui/
         ET8nH15rIbIcuWqUnargtbyVfPZv0sS6GWLMXjW3U8ZLzCwmDnZDsGX20RyzUzPR4nqa
         zYotnS4KMMnFHrPvRbQJB9UkktedgfmkX7MhdUevSewvpwWAKVj1R7O+kdyYGENhQIzx
         SxEw==
X-Forwarded-Encrypted: i=1; AL+hErGuLDm3exo7BoPuqiapE/yuLprQU81N3AAY8cV/BDaOjo7bbIxzQfOzvkNzk1GYPXI5Ty0Sy+RCDbY37jUsLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ug8dkenYagDkFbd6dPSyjXnGqO9jX5fNitMu+stlWwuhoapd6
	ZLuYvEAeEC57OPI296EjPc4jOiyLDPfCnK2gz6Ipmck9tJObFRVLwQiRR521No5wBJSbFguwiTg
	5VxVRbgEtNDSEXGw8T5Y3W4+X5w6SQ4yfMsF9oZ69VMnMt6mTwaf6uDc3UZdIm4UQX2q1
X-Gm-Gg: AZFdTZfsW5XS9srzHrfif4TvsggWO0C6/2W2yQfxTxqFb62uW865PAaVD+JR9vbnizR
	2LTlWzT+RKSkVKb4mAUFkvYucwplOaYWj4OWTo+gfE0iEcqP28J/Otol6PiCvVyemE5yu1IVi2j
	N98OVmGTt+7xXT15ZH6GTXEruZApnVn4tiuw6hR2D4/NOfkzRakpzRhiFTdNeXfZQmH+ivYZNP8
	aI8vTNz05swtNKPhJL79B+ufV6Mp0q2Wkg2t4sb2CSh5odeqHZzpwBz0+OC/+2VTmuMiNhXlcDB
	1a8xkUtaHHT0aGiyc+TITEBM9vvWGlFQdGhYboOhoLdrg0iuN75M4HhVkN5W47o0gCKjKboTu8j
	yCg7CjCEkrU8I/lxDsHRTdROCZwh1099lKg+T0xjWi2F95zpzUSd9eIVyjfX51DxqXwJGpj0f9L
	AX8DVPNJ8+0wNUWRmmwSU=
X-Received: by 2002:a05:600c:4e87:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbe561de52mr32078675e9.23.1796309441854;
        Thu, 03 Dec 2026 06:50:41 -0800 (PST)
X-Received: by 2002:a05:600c:4e87:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bbe561de52mr32077965e9.23.1796309441159;
        Thu, 03 Dec 2026 06:50:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9? ([2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm743836585e9.0.2026.12.03.06.50.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:50:40 -0800 (PST)
Message-ID: <7b0e7343-67a6-49c6-9300-b1cc33851b83@redhat.com>
Date: Thu, 3 Dec 2026 15:50:36 +0100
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
Subject: Re: [PATCH 0/3] drm/panic: Speed up QR code encoding
To: peder.bergan@gmail.com, Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261126-perf-drm-panic-qr-v1-0-51856937dc4d@gmail.com>
From: Jocelyn Falempe <jfalempe@redhat.com>
In-Reply-To: <20261126-perf-drm-panic-qr-v1-0-51856937dc4d@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1h2i5KzyIyhYvDkWuv4pvkD2oXTXqWdTQKSv4VADIlI_1796309442
X-Mimecast-Originator: redhat.com
Content-Language: en-US, fr
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 17:53, Peder Bergan via B4 Relay wrote:
> The DRM panic helper encodes kernel log data into a QR code. Speed up
> encoding by searching alignment centers per axis, applying fixed mask 0
> during data placement, and simplifying exponent reduction in
> Reed-Solomon error correction.
> 
> I benchmarked the extracted encoder with Rust 1.100.0 on an x86-64
> Ryzen 7 9800X3D. Across 12 paired warm runs per workload, median
> version-40 encoding time fell from 1.778 ms to 0.277 ms with a
> 2,900-byte raw payload and from 1.782 ms to 0.284 ms with a URL and
> a 2,800-byte payload encoded in numeric mode. Both workloads produced
> identical QR images. The timings cover encoding only. Log collection,
> compression and framebuffer drawing were outside the benchmark.
> 
> In the differential checks, each patch preserved the returned width
> and all output bytes across 6,002 raw and URL test inputs. The mask
> traversal check covered all 40 QR versions, including the remainder
> modules.
> 
> I also ran the drm_panic_helper KUnit suite in x86-64 QEMU/KVM with
> the QR URL empty and with a URL configured. Both runs passed all 45
> checks, including 15 QR cases.

I pushed it to drm-misc-next.
Thanks for your contribution.

Best regards,

-- 

Jocelyn>
> ---
> OpenAI Codex assisted with coding and testing.
> 
> ---
> Peder Bergan (3):
>        drm/panic: Check QR alignment centers one axis at a time
>        drm/panic: Apply the QR mask while drawing data modules
>        drm/panic: Simplify QR error correction exponent reduction
> 
>   drivers/gpu/drm/drm_panic_helper_qr.rs | 59 +++++++++++++---------------------
>   1 file changed, 23 insertions(+), 36 deletions(-)
> ---
> base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
> change-id: 20261126-perf-drm-panic-qr-58b69ed0f455
> 
> Best regards,
> --
> Peder Bergan <peder.bergan@gmail.com>

