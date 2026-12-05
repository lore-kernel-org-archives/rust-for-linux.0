Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491515;
	b=pAUqXfkAYhNw9FfxMFuXBpSPOdiLWKWJ7bXYRb7c91DPxwoYs/OEen+ZafhAPp6IOoQC
	 j6DafFEeJxST7WyUPUHFnULu2cP9pRg2c4U+/2lydxxOwzqdauIBJ/PaSTmMz9m6Wam/r
	 W9iFeUT04LekImfhndILEe3XDo/lNqEMv0DqJY2/Qpa/tFVBkdLmdDB9IGd/i7tzau6q2
	 CMUxyzJ7t0aLdgihY51DrOkFJs6z9OI0100kq1eHBeWCD/4Nhdz44cILeGeKeyGB3acZW
	 y5a1TFteTa7ZPYUzZeJiTtzIryKo/sZihlG4USAjwO+DfeUKxtNfMRGr7Gqdz7rGhbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491515;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
	b=FRGlfG6jvoNW2X0MAhPPB37wleu1Ub/b40+4xPhjbTQ0D8U4lG6bbNwR6WHrp1cAD0ZW
	 yW5w/bqlLCD3SG2M7ZIgjMN8FteXsb5rOPl3MA8BEvWV7u5MTw6OtaOyo6y1d0Oj9TJeD
	 wCsZvte5RkycZ8SFn4QiIeBJItK3MNR3hJ+BYUSWS8ccFqdbmpxXZa2QX9tv84ak6qyoA
	 fS/MbZatEFuqgpkcPOKpbzV561dgx54N8FvaiNW+QkAplhzwCjjtfGA2Gs563FhYfQyxn
	 tva5DpUEnwGDvofh0egazpUDSSCvuy9KM2ETnxpWNGheaVWG97qLNySmqFdFemkeO5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736BB606A31F
	for <rust-for-linux@vger.kernel.org>; Sat,  5 Dec 2026 17:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 736BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w6hjFoP7
X-Envelope-To: rust-for-linux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4fufsDQ1xvC3zbg+yGa1jsAS5bqwuf7ZledZ5/n7XQo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796491511; v=1; x=1797096311;
 b=w6hjFoP7ucyukwRP0Qmgx3KwSj56u3pO4/4EMMjT5/XGeZ1Ea4ZkSbFRu9es4yGBXkLrTxkJ
 zwy01kH/44bf2qmBZjZa24RXYgVZ4FxZbQZGnpAQd3+PvEPOv9PSLGc//5ocTLX9LBA8FKRPP96
 4cloEMCDkXz6zQfaNM0rTLG8=
X-Envelope-To: rust-for-linux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a745f4f3c09128e;
	Sat, 05 Dec 2026 17:25:08 +0000
X-Mizu-Trace-ID: 3a745f4f3c09128e
X-Migadu-Flow: FLOW_OUT
From: Igor Korotin <igor.korotin@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Danilo Krummrich <dakr@kernel.org>,
 Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno Sá <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>,
 Joshua Crofts <crofts@kernel.org>, Markus Probst <markus.probst@posteo.de>,
 Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org,
 linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Subject:
 Re: [RFC PATCH v8 2/4] i2c: rust: implement SMBus access via IoBackend
In-Reply-To: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-3-muchamadcoirulanwar@gmail.com>
Message-ID: <1796491506619.881647aa7cfb4cd9911375a2c6afa7c4@linux.dev>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 17:25:08 +0000

Reviewed-by: Igor Korotin <igor.korotin@linux.dev>

Igor
