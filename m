Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727387;
	b=XH6yYR5DP7GNns7X1UtgHRXOzR6y1mfv/xx7KK1/O0GTeCniZGK3UonUFJwrT459up4L
	 inLKYE19NbwSd1xlyCGwMt3bowNVZZAPpDVTgXj/Gna5XO4PtttPbQ/FDIPOED9TjU+pd
	 kPpGdFbw1chlozSt5qL97bjtrRgWQIjt/5VcuqxY0Q46TQj9R8ONlxojFxoszUlzdGSzL
	 GEk6pxahZTtYEzDLludu8evw1pmVHMSswJq2z2vjErBpm1MUOCeYeBO6RtAhaOMYfi7Rp
	 hdTn2gqG3okpFupsZ5MOKBXYEvFYhfAXOEEC38OF9N2JIyR2ASivy4eYSfGt7y8Alig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
	b=13GSrjFWxnc3EAK2cLIbovgkDV5kW0YO9dg3f9BER8oFGJdhrakVxlGBu7gl3SBWexFX
	 wDoxN7udHffeqrUARLdqabD4BbGXi67FrI4CoNDNk1usMA0uczQ5nktw3Sk95ne72LFHe
	 +2BG55dnBjPS6zYe1zB3E6Y5+nOefIXHKEdW2XXSVHEOsFX2uTVrAtLxfegl/jot61rzd
	 jRIB5xu19nPpD9NKAh2Sh5woEil0+vNvhuVdlLPH+Mls2uFpbIotLnfuRfJNNy2BJVxGj
	 U26HcdIBK/ofjGexV0eqarOxh0k429NS/DboKhPERK9vjHUwq+IyFZ3OJRCPxS3WOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z/BaYWIt";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6726606A339
	for <rust-for-linux@vger.kernel.org>; Sun, 20 Dec 2026 00:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6726606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/BaYWIt
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2293213a12.3
        for <rust-for-linux@vger.kernel.org>; Sat, 19 Dec 2026 16:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797727386; x=1798332186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=Z/BaYWItF5R1O+qFgAdYJwXKGmfECW9UP1cq27Qpx0ZOMGLzftjkuOmFY2eRBGGvfv
         3g5Luq7o5aQ9HTNvJ6k66NMJ80/PL+vPiwce4XaOmBrxwNJq9gZKJa09DZVCk/xFtgxD
         TJvHvKuq8eI6p8YhLwC2xxJ4oUrkfP7Pw7R6kVwKz0Fq91JuUX1uq8edJPBcbQ2Rynew
         2WALs6PGgwCqkZBB7oGj54po0mAt1/lHd1/7MYx2MyIvcii1PanaUPu6xcnMKxlvAM2Y
         gML44P30WnudUQ6C7II7pi9etvd4hLbmP0lc1DSdbIIMBS4nn581RvHkdcVDSbMTu/DN
         ZhPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797727386; x=1798332186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a6hKRgarnJqSANGE9ZeZ9jzIKkUWiBLv/STB1eRbL98=;
        b=u/lDyZGNQ8EDBDAcr05mLOYfoH48dEqcFn5Dm2d9/6EER+fvokprl2sJUjdKKsQc4t
         qxqm2PjarkGgt1a0d9DDJWiEwx3H6yRLtvPXMI1XWxSc+k8gMIOOyCki5r1jf4At6gyk
         2AJGkShYsXvT66Zthe50EV1zFanViU3STjTFuKlvmz+PA0OUuV7J0rb9NciOjjqS0/Yk
         nheGFbsNozfyqWLSxAFLEiF6jKqIKC9JGztToJawD+Xduj385RJGpyhR48HvCDWM4bL1
         SHSSJECjshQPLwCZrepsMVm1kXIknmBe89uPTfQA23pxElv6NK3VhMFWDTzYlLuXElP1
         n9EQ==
X-Forwarded-Encrypted: i=1; AL+hErHmB+j+ZG0j/DZgQTy5SytzVCOkZ5PTEz/JF12J/d1FDzuYt44dzhDVbjKYFWF7ck0BsKYWmYsCnW1hSJ7iLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9TOfFwGUYmfZZrTJiPYaSu6fk/yLicYlK52rC995/p0Ta0LNJ
	TdReooxrcnoUtB/b7ecQtRqVnHp2ZOnzEkii/Wv5u65Tfd4WWTGOyFtv
X-Gm-Gg: AZFdTZfwHogPxsN0K87cFe//wEnb1jGX3E7VEvqgNyufz0fi5fogZgDGF01/5k2KRSI
	I2to+VehLpr4cp6WwVRf38EwJajHuT6omxfXWbJMJGVguwoe8Wqv2W9fp102VgUtJcRmF1THQu9
	+DzkT8WGNqiGxMs3ENx6T4LhtxFY660nIx4cbLdsM5cOrbOUW92oOLClEWNotVuLxDTNUo2ic/U
	8dnsF/jqu6DaRlO8+tXWRSwmu+hpNPiZP3oAG/GbzpSgIM7mozLNHGls0pcg4E1Kj4/2azlxxod
	eFOLBbyrlZ8s/7s2eW38zb66ujtXYQ7mZ6Wb9h2sDE5KVbXH7ThIEXTzkcmi4xJi250kdg1jCQa
	yP8gj/ntfyYJZ4Lnz2+ATiZqTwf6ymCspW9oZW+KwlvqIOhWGDy9FzbP71uInESgV96wj+vmP8p
	VSKVMzo70qdEyazNxFpNE8a+Jv7s825FZZCOvh2K5RiOoygMObQXMbhKaRrLG1Z7IpLKxlU25Bh
	QvzoRXwfItVWwAtj58YdxJjAYtUvssHd56tPnxS9prFVUrfU84Vo3gQr1akGNQtEXi5xxG5yIZN
	0iaILeatobCcQuaxDZVm3BvfXSh1MUu5VDfKAOxPGWp73wnr0HEeal7gdQSCB2ockpYwtmMF7DV
	KfN0lgExUmpluEK/fZHaWpVCrmx1rkbncEsdNHKfjluTM6yMH42RP/EupQMxK1XAd+9wF9NjKrn
	uXOqZbSUqeRoGN0lh5qr2E6Eg1Cu2ps9oM9BVrAtLYtACaf1XH4/bOWM+jI4RXubAF1HC/J/2dX
	Ky3CYq0GDc=
X-Received: by 2002:a05:6372:45b3:b0:3de:8ee8:8323 with SMTP id adf61e73a8af0-42cb679ab5amr2889888637.29.1797727385820;
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
Received: from localhost (c-76-105-152-216.hsd1.or.comcast.net. [76.105.152.216])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4264993fcsm529386a12.28.2026.12.19.16.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:43:05 -0800 (PST)
From: Bruce Robertson <brucer42@gmail.com>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Bruce Robertson <brucer42@gmail.com>
Subject: Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
Date: Sat, 19 Dec 2026 16:43:01 -0800
Message-ID: <20261220004301.57285-1-brucer42@gmail.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 23:55:06 +0700, Muchamad Coirul Anwar wrote:
> Implement fallible SMBus byte and word access for bound I2C clients
> using the generic I/O backend infrastructure.

Back in July I offered to rebase my SMB347 charger port [1] onto this
series and report back, since unlike the AS5600 it writes. Sorry for
the delay; here is the report.

I applied patches 1/4 and 2/4 of v8 on their base (v7.4-rc4,
b6a9fa34ce41) and moved the SMB347 driver from my own SMBus helpers
to smbus_io(). Built for x86_64 with gcc, then bound against i2c-stub
in a virtme-ng guest:

 - try_read8(): the three power-supply properties (status, online,
   charge type) read back the values seeded into the stub.

 - try_update(): the config-unlock path does a read-modify-write of
   command register A. With the register seeded to 0x02, it reads
   0x82 after probe: the allow-write bit is set and the neighbouring
   bit is preserved.

So the write side works for a second driver.

The driver also needs the new Sync impl for I2cClient<Bound>: it
keeps a &I2cClient<Bound> in its driver data for the property
callbacks, and with that impl removed the build fails with E0277,
since Data must be Send.

Not covered: word access, a real adapter, and error paths (i2c-stub
does not NACK).

For patches 1/4 and 2/4:

Tested-by: Bruce Robertson <brucer42@gmail.com>

Bruce

[1] https://lore.kernel.org/all/20260708214738.25008-1-brucer42@gmail.com/
