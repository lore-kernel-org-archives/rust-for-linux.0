Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218774;
	b=D8OuVme3sa5rELMaAjY/O6HI44hqjK/cKRMnFmK+Gc7AHonMYQMl+hVOA2NwnQ0X/UCI
	 +0XbxTmWBZAo8NlPONB9CXSeRK5YuPaOiBHsTVBicwN8UfQV/OK/o9orKSUZnd4X6G7zW
	 ELlilA50pnJmfpqdFZGY+s4yUpw0hW4N0KhGb3DDMZZvJ7DrnCv/oI6UULgGRC6+AqxZy
	 1jIyWG4P/HvycEMzpvnCIQrOmRu+JPkbCBsXCxsrsg7Vu2v9JTj+BnzHlkOpn+/QJjHvV
	 F9rDUzuQRCtfCHr0wgIw3ru4hMJ8GZ52qSkTIoRRLPW+jumcQaWJMI/vxqcrZaQcZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
	b=Y357HrSbBc7+NxX4LS07sZG+NwyKv0Q8x+hWsHcxxG3uXrzBUkw5l37tT6jFdXOb0aW+
	 2+8m+93qa/mXAtI/lKDtBvEc2Go2hG3Lo5CRsoE8pIxyVlSvEV1ZfIiDDQc8ZNwW3/E0W
	 4EYo9TfCtWmIPrl+Owv8wk9gJoplIy/PHcHDOasStwruMoJ/sUIwToEpPxgBnyBc2wmuP
	 wVqRWTZbj9s14L3KNUIcSa3NaTJzk/I/KkfTqeM0WiJH7wkShfjxBiU1K3LbZCThV/s29
	 tBpBNmH3AQj+T9K/AF5SAHw+6uyUtVr0udHtb0m4E/fQJRnb1is7KOdTvQFu9WQ61Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX3o0XZ3;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4910606A31F
	for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 17:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4910606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX3o0XZ3
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso2443671b3a.2
        for <rust-for-linux@vger.kernel.org>; Fri, 25 Dec 2026 09:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218773; x=1798823573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
        b=ZX3o0XZ3rCH+xCdnwsHJ4SifaaIJtbvyccukGPl2LsTzb6chfrOsQUM+E75BlDF2Uu
         GO94X+U3tDpiVsmhlZYoANfD5sZjdDsFQuHSbPjc3bHiyXB1hTi8OyYFJ9Aux3nHaRho
         QjXBX2GIxRduj2WOlMAOrMOeyYhRV0m8y2OliRiWhnNQgpkct5V7Cj5IYondy1FziqjY
         Eso+9H3UXECAN+JEBuz0ZDE48PFWfZ9B80Eq0IMoFyF9zdYO0J4QHTah8j2tsrEO95gY
         FziaWiatafSnM5eXITJba1w15vGjgxouOwNURBNApkZKjGNSXsVXOAQ+9cCNVlwAt8Ru
         LFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218773; x=1798823573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL0dxf44Yi0g26H+mBjmGowN9GYeOi/DXf2cxSv5Sr0=;
        b=BrSoNMSCWeNPkX4PNka8nPuqPIihFJvkww27pyPBfV1vby2RK2oUkUg8rTsmT9NsnQ
         JVFSCuqkGiJ8T4f8gsH8KmDu6aJZNFrQrmRAi79vGwVkOYFfqsfO24sEUycgoKoDZ6/X
         yQiMj+j9535OViyNYBD/iN5bQJm+4+7sezZplg/K51eGBBBzwbzQyFLHjBxNFPv3VsW7
         nxHVuLeYXGjQhAHOo0/Iq8RHiUF3RhESAIF9xo4HVlNkdfkbGrmGgcXsjE8xZqF9Wyf4
         bYDGMSnUfP+1yCcsCqxgdA8zwxaV6BzAoio7O3sK8dvxpWEy/73IEMZjV2wBZljLIYcr
         xwag==
X-Gm-Message-State: AB4q+uFRcVMwftBkvMo9Lh7LSzDo0D2XWGvvaxY8z6M25QQ8nQCQ8Krb
	uIBuLkceB+rKyUjtLAOvfiGZn3mizGk7QaP3Rw/W2ijGlEd8PwLP5eoK
X-Gm-Gg: AZFdTZfseUY0xRPse1ZzdWLHTXc0jsU3n8zHBetDsbGQ0uwkh2am5NQn9W+xmO/AGIl
	bEUAZ/LqJgIUlp4r8LmKgpSf5054KxIA3ruFzttZrTrsATC4AxlfAjo21wwah6JS1SL7cf9rD4i
	3bJxPwn09pVN1XEaX9r8/ALO6PxHi27CPaBrnN+9VFpDFYWK9eKrCc0wuZ7jDqmz2Dxdf93+mVN
	XmsJoKMyrLJneyC5RJhVrbh5p6fNobO8EL2ThuPROZhzjt1Pr7YRMwaw8AmCAuUanQ8iQY9QqO8
	BOJZXuAJa5y6KwYQJjEF6ld2iQsUofmzuZRS0O3jlJvma1AThDyL21Zsah6NxmqUY0VlSGL3P4f
	0OBU9vboyJou8ypHqCdDdyPxBGxDUl18PkKARTAXznK1ey7qNoNsIs+k131WBADX/+TcjH/V+Eq
	jsumzUkcMU5UgTRkbTTrcFhl3/a5q/WNFRzUhab8Eue0OFYJrE2UBmeoLfxXCs7cDqmib0U0rT1
	00qCqBiXyLZY2C9/RGbGB5hGWOsCdmroI8LQcHrHMjoWJBAcxBwCA4isnjmNcG0KVl/vfqxft5y
	LYgWH/5BjedcZlGi342IAu/7Mi8h5adWvSmd3XsKg5eX+Mkvq6wTLV3ND/k=
X-Received: by 2002:a17:90b:5604:b0:3bc:bb7:43f with SMTP id 98e67ed59e1d1-3bc0bb70779mr5317753a91.25.1798218773026;
        Fri, 25 Dec 2026 09:12:53 -0800 (PST)
Received: from [127.0.1.1] ([2400:9fc0:2:2a2:1510:9536:41fd:7da6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm27902764a91.14.2026.12.25.09.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:12:52 -0800 (PST)
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
To: Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	boqun@kernel.org,
	gary@garyguo.net,
	bjorn3_gh@protonmail.com,
	lossin@kernel.org,
	a.hindborg@kernel.org,
	aliceryhl@google.com,
	tmgross@umich.edu,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	tamird@kernel.org,
	acourbot@nvidia.com,
	work@onurozkan.dev,
	lyude.paul@maintainer.cc,
	jonathan.corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] rust: quick-start: document MODVERSIONS interaction with CONFIG_RUST
Date: Fri, 25 Dec 2026 22:12:34 +0500
Message-ID: <20261225171234.91156-1-mubashirrindbaloch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

An existing .config with CONFIG_MODVERSIONS=y hides CONFIG_RUST unless
CONFIG_GENDWARFKSYMS=y is enabled, since CONFIG_RUST depends on
!MODVERSIONS || GENDWARFKSYMS. Document this in the quick start guide.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/482
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 Documentation/rust/quick-start.rst | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/rust/quick-start.rst b/Documentation/rust/quick-start.rst
index f79aa3c..35698c1 100644
--- a/Documentation/rust/quick-start.rst
+++ b/Documentation/rust/quick-start.rst
@@ -325,6 +325,9 @@ menu. The option is only shown if a suitable Rust toolchain is found (see
 above), as long as the other requirements are met. In turn, this will make
 visible the rest of options that depend on Rust.
 
+If an existing ``.config`` has ``CONFIG_MODVERSIONS=y``, ``CONFIG_RUST`` is
+hidden unless ``CONFIG_GENDWARFKSYMS=y`` is also enabled.
+
 Afterwards, go to::
 
 	Kernel hacking
-- 
2.98.0

