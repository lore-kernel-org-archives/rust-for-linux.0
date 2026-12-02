Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229120;
	b=Zqg35ybZhx51uWn6LPOSA/HoB3G3Z/w15Ij7uQ++xBiPtEIKigChJJqX+UgTjEMsAKlr
	 VB5gl/3pA+P4WViGDFCJxvQnpj1iNhjhup0Mz7rC5/1am9/zSXBtbkhleyH3D9wyYc2F1
	 +HkhJdradZR9hjO74HC46nSPuxE+sOFdwJSNIDAq0N1cNXDyogSBuj1YM6KRTVOfWnb3f
	 saAwztYSHoAP5YllQyAtCQUwuh+gn0H3tmb6S8nN/bq6jBeMJwqXKJrxyzH7ZhCjTpyZW
	 xsRjw5rx2jKzxMbZzvYIIxcwROhl7c8LVJhgKxfgH4DyZgDLJ7blCOM17yJAlfmfy1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
	b=G8I0EvqZTs5j7VBZc+oCrHu3U9vutfFoQtNwUA9WEkvil9sAoxDKtKEoDbFZHOsnHzAs
	 aAQ9JCN1J2x8enN/5s9XYUgYXl2ydnXbQAD07/sutI+WLLWa2Ujl9QfYJpPCm5BRzCZk8
	 M5IemDaTxjko0afBxlv23HS7khCB0Q8HY9sKTSTlM4QOUHOp75216k2ejylLM/F+oQ4ll
	 D00vRf5zQjef8b3IrwXnuIevDEaNGa0BZt6RR9kQ/oCXcHCTCH6HVSsGNn/r37axHH1vk
	 uOVhBAfGrImiPSdvjHk6zGR9XasB4p2jghx9wKfuFSBbnz/e60LCwTRbNAADwQfcBWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="n/JqT/yE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CE4606A323
	for <rust-for-linux@vger.kernel.org>; Wed,  2 Dec 2026 16:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74CE4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n/JqT/yE
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b33e2ffso41945e9.1
        for <rust-for-linux@vger.kernel.org>; Wed, 02 Dec 2026 08:32:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229119; cv=none;
        d=google.com; s=arc-20260327;
        b=OU8hgz15flaIHyzrs4kQHo24iJIMkYwgHOorcicmj6Pozla6ct2rItopJSz/3eRkCj
         9Y0tmgbIWG7P6Xj90jvCP0F+Kxjw77HXAr8j4RAo9puYWKBK80dAxKEWSSgO7I6cA2Zv
         e7MmyMeQgomfrHIKIUVqpHIM1weKwf99btF54A3A13G8hQNvofVn64Ud/p7SlrY8pPSX
         aC3HCdBIhdGqzQAIcOF1wtW0JqnHRslZn1hyDZ4+CBhQMD2B8dv1F7mDzwANVxmoQGAt
         iYwPqmpFr4V63bHhtWx3ifmaMIxDsBZY29ImMeuDlpk60lFlNjQxk+9kUFqo26pjDVv2
         gQ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
        fh=cVGjrC9IZCyPcrFJPYLTsS+nQWKkcaPlB4ZAkv7wpN0=;
        b=DNxT2iemdw+xLrpQV7RY0G10g1stuB/T9Ab8jdDrFSwZUJw4EFhfmEa5GGsyWCt46Y
         lF/GmgVHvK0b0v5owzi+Z+Fk3oM3zkpQxJ2SSvzckCzb09ap2WFfMLo8isYeRoZgotwZ
         LIXFXtEdGkJXdHSB1d62c10aPsZV+z0rKF8gAnsGglrBu3c6C2g77+CUst8rQueadfp5
         VXUk14HSmQN8HBNeskGgzEjWUY1TPzWiblt53y/bM7WNoKOkQFKDOKpaT1yDufWENBT5
         f0nCidRZQlPE+Ew/U4hoM/GfgRtQ+BiqLn0xMGAUxzaBP2sk5RNMN9riuWYjcfi0FU66
         slyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229119; x=1796833919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
        b=n/JqT/yEX62jcmmVcAMBDif6bjrHb8lnifcbobNHS8yWpbX1GPaUnc3ysPN/zkOuur
         ziaW1z0Kfv1CJYHZVT9eD0nRJuY4m9oUGJUrxcZL5NS6y+yDATp4/2zsGgS4ZWFk/x3Z
         UPgu+sdIkc/MBVv5v6cjxbmsi93uc9OIuRNcssb7byr5SmG1OzZQGhxxy2BBPXXhKDIV
         5cBiCLnJMh4QD4v394u5pO3xCqai0QJ2c/N3dRP9sh7t0rMw2CdGF4yd6bEXgc5sf2qv
         LOklSRh5ldc3slGvH/GxU1kgef3poDebZCm834Ond6oXhi1Gj5YDThiidxr7nNqgt4cZ
         ZY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229119; x=1796833919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6QLgklH1jg1hV73PN3m4BlF/Fr9rsK7U14CAWiseUw=;
        b=w6npGSie+n/EXPfI7O2WDWXgkQ84ukgr5qoIYjXd9K5ylYJ2HGTwliHtc/GtjDwVDZ
         YVbMRSUVl1ATqzY7JGR4+0td81ranZyXJlWyJXC6A/WdLoG32DpVyzG2mgrxZlUd1Qro
         yY6y01x/5A3yJ5f4Z8Tmc+Oq3EdHt/6DuqYKp5Nw75gNhaDLJfXOIJK8Uvv0jCOTP23v
         bzbeMASgSDjAzdQ2utzagFDzS5a/Xx4OijHhfX439vhvsuHK5TJjXsNV2wouhK52t6my
         QYEu6CaO/9iK+mLR72CJMGgNtVABWIoB7VHuY95xpV4C8sNifOiZgzzQTB4ktIFcLWUu
         FVkg==
X-Forwarded-Encrypted: i=1; AL+hErEZAu1hvAi3lVdjjJ7pOePQvch8NSRDcwn/qn8OSxPUGSCGVDUCMuQtzWPb8DMZPBke9qU2T+a6ss4s6uXmfw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ugTddGNmWREQVX4nvdEGgP8j7kppxbPRkQQYqCr1wZRnISoxb
	LNll9R67MDzF7uSxbrgUr+vYstAXHpIRWneqQK3sZP7di6bYxz3bVmLUMqnuKykWJPiLWAFh+G5
	bt8ss2qQSw/mDMgfQw/onoAw8gYnUcTS22h/9jfKt
X-Gm-Gg: AZFdTZdqQ5mbCSlHyV1GBLvVzMd9shQYEHWxiDbOlnLll0Zg6DWQ2Y5OYI1OeeeKk8x
	UZBhgLigfzeglLwWV7iYWqk8bvG2zokBYtlAFucJOzkCGabnGWo3DuzL7WFJXRP5175r1i4E4eS
	3X7TwR3VvmzEut4F9zg+u4/lUjIyT+da4b87J3YfNUiWVIuU/pk7jV4TIWWdtg5U5enFhKilEzV
	jmm9c8WVqo2FzBNMr050k/tjiczE69eXfZPwMFHjA1JYuGQvApb85bgpwI+TegoyiLi4CR16MRc
	rl7NVYJMkTb8p9gBw5KZHLw7l0g9XtdFX6R38GP3M3TV4E/t6SKE6NW9wxvvEYJxT8GF3cor0Qs
	4u6VPIbxZqANz+1Xigm5n5SajnakydSsDJA==
X-Received: by 2002:a05:600d:864d:20b0:4a1:e7fc:fed3 with SMTP id
 5b1f17b1804b1-4bbd7a9d021mr761265e9.13.1796229118455; Wed, 02 Dec 2026
 08:31:58 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-tyr-fw-parser-v1-0-8aab2a711f9b@collabora.com> <3A70BA02-A671-44DB-B5D3-0D67C88A7785@collabora.com>
In-Reply-To: <3A70BA02-A671-44DB-B5D3-0D67C88A7785@collabora.com>
From: Sami Tolvanen <samitolvanen@google.com>
Date: Wed, 2 Dec 2026 08:31:20 -0800
X-Gm-Features: Aa3M54p5JQ6_4w-xuBA7FgBmIhINuRHRTDbmeA9FVlMal3gQV6OJUkDV9uau_mM
Message-ID: <CABCJKucuV=eqW5ueqpGRNsUaoBnrfx01rWp-+BOP5Ua9uLtUJA@mail.gmail.com>
Subject: Re: [PATCH RESEND 0/3] drm/tyr: KUnit tests and fixes for the
 firmware parser
To: Daniel Almeida <daniel.almeida@collabora.com>
Cc: dakr@kernel.org, simona@ffwll.ch, airlied@gmail.com, aliceryhl@google.com, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 11:40=E2=80=AFAM Daniel Almeida
<daniel.almeida@collabora.com> wrote:
>
> Sami,
>
> Can I add your co-developed-by + sob for patches 2-3?
> They are basically your fixes + tests

Sure, feel free to add the tags.

Sami
