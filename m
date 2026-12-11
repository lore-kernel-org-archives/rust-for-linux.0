Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980695;
	b=E5A0M3ihFAOnZ+RKIoLgfbEVBISAvi1PSBietQD+++JtP6wq+6LSYmgb5biDElU3xhH2
	 rMAdinc+GNs0MBcKC3c2vOmONv/0zsjjma+wHCPOgGheNEgab6SS8svbnb1nyTTDWnntD
	 5yYoE6KgfIIJkPAwwmprPv3CkhiynC3Q+GHA0pCp+76FIZf9r1Zqk3e+zyZKbNqq15zFn
	 HhKXx709FcPNhvd/gFQE53+YmGz2T8a5f41AdDR603Va4fxPVEekWgG2qGGxWQzKhMABr
	 mk1XQLOs1ZhRiiNbiEHWVRJmlg3Yd0ygT/64PVbBoy3Ce5GgBNd6cZZGkxy4x2gOoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XfoHUNY8pt1nLnx7lHfgAnDRePYrXm9KCX2OgfQOjDQ=;
	b=FaTtDB9hjBRTJdnuiDRARK+ZgllbstxrNjH6TOocnC3N8yvviq8NPiWjCgUehPhjEuTr
	 IaPjDQMvTIJxE41/gVhWKocYf5Omdj7UoffoTJ2Aq6zHccGlJ0/iDTL5f0oipdBOI5ooR
	 T2iV9EC0EQCn879GShPWX7bMA6K19GxaoXgLYjdi3bfqeTegoaSuPVUvdv7AKkX1pPBTf
	 /iSjMF/UvoXckRDsPYTL3Zjz+juCTIpyl+A3ycLfkOHHaIre5psEgIgBQjoGmPWa1s0Po
	 bLarP0vUcChrKT24erHRKsy9QcRTFK1uGnxkjju6qIjPB+sPmKYdPQKJIo126QIQjzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gW+ZvFMt;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE09606A688
	for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 09:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE09606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gW+ZvFMt
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc283439f9so5615365e9.3
        for <rust-for-linux@vger.kernel.org>; Fri, 11 Dec 2026 01:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796980694; x=1797585494; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XfoHUNY8pt1nLnx7lHfgAnDRePYrXm9KCX2OgfQOjDQ=;
        b=gW+ZvFMtz3PTOa+HMC7lzvk7uXHCh0fXQmlEQfKWZPsQbg/32elJl6pt0PhGJK7Yv3
         hFfZyWuvm7k0FA5nUbWZRPZaDvGgzyvSAH2Ye7VU45rs2pJpPYtrGvRoQPOz/u3XVbVj
         Vvm/aLCgurkb0eGBDKV482BQ1Z/jaRu8irUhmSCKGQCUyT2CwD5VSp0CyffMZ779noZy
         OkdGK6Y7YeiWZDy8qAIS00GtIdvhQhYsaqtxgE2x+Zg0KfrEV+6Yc5TrPEYbKRKQygCD
         ln0hGGTt0eAeUWOncUO+xCTYANbbkSNMTYuHwLxjiGj4R78/U8jw64gU5huPre2esEEa
         ZgBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980694; x=1797585494;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfoHUNY8pt1nLnx7lHfgAnDRePYrXm9KCX2OgfQOjDQ=;
        b=xWUfxqhk1rlqH07dAAcdFvL5O/bI2ygt7dkMGfMWsBaabVfWidUSI5UG1+Y1LzirOH
         kqRnSDT+pzzPR4MsdLCxITHmBy/U+YwW90T7bflJSLAWx46POPpB/CMIme+zWLqeJ1Jc
         5vZNttqp+MKu/VZEkCBacl9f94P3bMi9gBy57Y4L8TQXKiIan727s+PK0R+fUHms1lGr
         i2utg5vNcjfokXIaILsF2Ev6Xbg0U2IZEAi4Kq0oXwGh6YL2Y7Lpu2U3GLSTQl9mRxJh
         yVKqMOz3mkogweSKMPCtdFogleAg8jfJ0hWvijR28Hna98I3ShT3SGUiwa26ZwEaED9I
         SPpQ==
X-Forwarded-Encrypted: i=1; AL+hErFnt52m5P+hwxDjDRxPIF09kew4MOvw3Un/u3ensoK0crnucb8KPVmfPRkMusiKCB2fZtaXQJq5CJ/TMabUCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/TTlTiSwUYpX2stVAR9S8xS0AXE+13cQjZEOQmXoCVMH5ITn4d
	gvSzmJD53RtiRLLff3MgnlYZBPQIbgnpSg58yUxKQgpGloWuULNAnQQGPL0FS9IzwuZs+fNcCpc
	Tw0tAJYdQqu/UcG7Q0A==
X-Received: from wrbt15.prod.google.com ([2002:adf:d02f:0:b0:4b8:8528:facc])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:45d5:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bc27a12e06mr37259605e9.16.1796980693503;
 Fri, 11 Dec 2026 01:18:13 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:12 +0000
In-Reply-To: <20261203134353.528455-1-poilandgginchi@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203134353.528455-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211091812.81494-1-aliceryhl@google.com>
Subject: Re: [PATCH v5] rust_binder: unregister shrinker if binderfs
 initialization fails
From: Alice Ryhl <aliceryhl@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Shuai Liu <847807867@qq.com>, 
	"=?UTF-8?q?Arve=20Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 09:43:53PM +0800, Shengqiang Zeng wrote:
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
>
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Reviewed-by: Shuai Liu <847807867@qq.com>
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>

Alice
