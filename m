Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414766;
	b=kRnUWhHMrsjNM2PqgLe6/jAnJbavbTgGZz4XILoohYWMvxnXzk1y4PtgDTnrbxGsY72s
	 Pg3AfbslzxbbeA9pCxEM4os783L/P8cXfh/x2oo2XgJb4CsKeSGfbq5O80iGMsVTAKGBl
	 /DlQsGcuMqg6U4MYfBY5ElbFbhxBsRbKalvJX+bPyB+9yLrB7R2t4LtXiY3J/8EcO+2QR
	 rm3VKaiXK2qjfrg/QpHWoiNmYA3COL16kExdTBW6EC4uIsV9qpExCaQim/7EHbhVxkbE/
	 73bZYLG66sFPPtS83MihRCXuvVju18FSEQBZ5n6WGzp1F/FwN8w18uLYfJIeZZQZWSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
	b=a+MSqt9VLXDLahc7Iq69oOMcmiaEekzhHm8q4pq0Bsm5emP7oF9IhnUBmsZjqD82UUJR
	 /+p7Q+UsgEWtje/x/ebutHCPI9uDeOe/jaM2cTIzsm1+sEymwCSrnRwXZKXGX76exQOI0
	 hoyOvO0DCSweSCSsPwR9YAKn5BMldH59+skJGN7mKHs2wtkUs0q2LZN30cmsfVAagxQci
	 XwBae+d59z62sraWk4Kp/h3yKnykKvNLPD64y8lX2VQQCKT019ypATV77sWQ1Xy4+3k2G
	 qHhwXsoiCIgeIQEZ0H03JVZoXPy/YlqNJBK3KhF1rMdepyYPcAWHVQRk+LDz3H9OcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DDmNulrL;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC862606A32C
	for <rust-for-linux@vger.kernel.org>; Fri,  4 Dec 2026 20:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC862606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DDmNulrL
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so3067747c88.1
        for <rust-for-linux@vger.kernel.org>; Fri, 04 Dec 2026 12:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796414765; x=1797019565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
        b=DDmNulrLykcwpYKRVRjuSbArTDPh8v9WacTHBYIY88FEV/BBMtjWfby10ZyRcbNELM
         MZdoTurKx2qKOuvv7w72fgeYsPhpHFNQC4fN+yKfAqts63g5xJLKddizSY4WDS5EErFD
         txWIf26/lNd7vahDjU2qIAyf60XvT363SRZOpQHkvfjXkNS3lRQq3AfBJ1UdrOCz0q0s
         v7Vdwvp7MVg3+a1kXXUztp5dQRe49u7Hb3f8WTu7Y2tmMoyfwkjMpZgriGWa2C43LCqN
         kunTRK5ytpqizuCQ1G95PTU56IENZUwzzfHJfmp4sPSb5KiEIuTdo2O4a7hF7ex+v1Fb
         qfoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414765; x=1797019565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
        b=1d9RpiSIzTObLQRq+iVVHJltVrRrp/XDS7v8dshQC2KcP9uXdIP73j2LMNw/H8Q6jV
         AAHiQMPqWEZ9gkVX0HpQbE+xiYpNRRyjdIMLdjtBaZKdvGEUpjNHqE66U/tXI24O8pbH
         fZHUSH0FzuCo3/14LxBrfspiJfLlCZt5e+I/ZIApTmkxqMyfXbZCy4AZq3L5beNGW2sk
         nwJfz+0zmzogTh5F0+oWh1gxx3PeWI9JoW3wYNv8tO5dyCWYpXJ5LLOVoshfpuCMiLh/
         7XNQNfS3CIOA4NRbgwG+bcoNix6QbcUHWT2iv7IpNLqEIwPCLEZ5XmgINU96oODgIxuH
         alnQ==
X-Forwarded-Encrypted: i=1; AL+hErH0dxyCmuFLwnycokWimvELqg3367a+pJvsAItGVXXQSn1rsk6USQv6YQM6Q0JXX/vazn8Mlubw9uSsdqsAfA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+SkI+ZSPZ9e6BokZfPqcklLS5X7ay3F5Aw0VLb5IPZ2EpmkBcq
	u6jtDofO9bY6ylR5r/6ghgXGgxxFJysRVx+7S20gG/444JwEAT95Etj9iIIOBEvtiec=
X-Gm-Gg: AZFdTZcY28RUWn5CDxtwiA3AgKFimohsyUG/AuV4icTmu8psKD1w9iyYE6wmixS/yOu
	s4Gp2QTR2UX9ehZCpmIMbQVlw1pzVWMjoj5wCcwbR+uWo6VX/dlmrGmhrz4fxURrhE9dDlZfLJY
	d5qSQpcYm+zLUDHUfdXizHQ73uyzsR9m56ISTPs0xxWjvjWbM9TN5cqaY+YMs8LHNtKyqgPM+mj
	OT8usbnJrixBDzT0COupy7S1RptD5WDDS5rVvweIVTMfyUYCaeoxsmeXxSvIshDG3zC+MVrTMAW
	LwBdnzBLism5y28UjPhbqwwFDssWwPBNXDhqrUjLhiC8J6QqYIjTdFk3mICdL9cd0tIIuy3roz8
	ZKHMfkoCmtMUTM7eI+MPxbEd/lYCBjWu2zfZiCEVGz3uVgk7OJwIgeRqsxJDFi9ZBAjseXwpy/k
	rvw827210hpJqIydKM1+QA381L2nd5ZE9VNWyNvNoPEnxv/2VGFl+k38IYQZvHIQITISjoUEhFE
	w1jXj1usYtatztIhqHZc8wRA3L0S9n+2h2WHr17HT1uBRQRorSOImhvRrW8trYqZ1a1IG7aIm5v
	vN4j8buKqbP0lfCngbMaSjNuzklsm7AdhB8asFXGU+JkDku24kTw6QQ/dbnut/MSg0HeKEnogjP
	4EKEs8Tr6uBy3a5HjASqT6Qk823U6qcdEuy/8w7YUOwD4WFc=
X-Received: by 2002:a05:7022:1715:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5d70e2b77mr2754832c88.15.1796414764676;
        Fri, 04 Dec 2026 12:06:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm10311399c88.8.2026.12.04.12.06.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:06:03 -0800 (PST)
Message-ID: <9ec17dcb-9a7e-451e-9937-e016948c5f35@kernel.dk>
Date: Fri, 4 Dec 2026 13:06:02 -0700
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
Subject: Re: [PATCH RFC] block: rnull: use range locks for uncached storage
To: peder.bergan@gmail.com, Andreas Hindborg <a.hindborg@kernel.org>,
 linux-block@vger.kernel.org
Cc: Boqun Feng <boqun@kernel.org>, Benno Lossin <lossin@kernel.org>,
 Gary Guo <gary@garyguo.net>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204-rfc-rnull-range-lock-posted-v2-v1-1-05d1181eea5c@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261204-rfc-rnull-range-lock-posted-v2-v1-1-05d1181eea5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

https://lore.kernel.org/linux-block/0987f045-f31c-4866-b044-8305c7fbbe74@kernel.dk/

-- 
Jens Axboe

