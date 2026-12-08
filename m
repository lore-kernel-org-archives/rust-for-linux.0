Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796728769;
	b=CvTlfMAaWKG+Omz7Z96jYqvA/kDUZhUOZvwO6SpOyW4mEK2C1MI2gDUgvs+Eze5o95Ny
	 5rmUeso3JvcrezmGvDC3AZUaA0rD/Nr4YObKLJqcxep/zhCPktVuftkxOlD3DZpleZFBq
	 /u9gEbpKAwPrLVvIDdQVW1zVm6Ph2O2EpWhTxgnwcO3gRCwZRCOVw/T49Ew/MqLeGQ63I
	 HyJVzn/uOZJ9U0Cu/U59UxCjAKQtUUJJui8pODnAx5O7zA1WaMBij7osxNBz/ZkHdag2D
	 6rW1rCsNjDpc0Uu2XPc46RtCDtJTqt4GK8dI3nooKOpkqKoL5wqxuPC5eJKPe4NcZhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
	b=BqynKwaLEFLCp5JFISM6x7+U8Xkh0FBY6e1qrXuOXdUBHw/nDGYip5RCH0CgOmGwtwpj
	 3qiH77lwpMN3Zg8FttKctbF+qNLb973AajMo9l3FxVBG+dLiTH6lhk8wExDGpLLoiCVhw
	 E69D8BW8XJ4rfZo4l/zqg7UM2hjsIPfZ9MYV3QVhu8UCAuFca7h6npNNrde+QLeeVycys
	 oi2sClR5ghF9pEQNVf8rFyxg7uc2Ezxou62l0VD/ZuXpCq9Afp9Wo5SOfUB961BChcUgO
	 zU0xTRrXOvWoF0nC0idVfpTiKAKHVGuWeAMHotv+jPxH4V2W0xKsE1Tj5T0XOz1a2LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btOPE5q1;
	arc=fail smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE07D606A32D
	for <rust-for-linux@vger.kernel.org>; Tue,  8 Dec 2026 11:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE07D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=btOPE5q1
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3573624f8f.0
        for <rust-for-linux@vger.kernel.org>; Tue, 08 Dec 2026 03:19:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728767; cv=none;
        d=google.com; s=arc-20260327;
        b=JaomCf3jdJt0IHElIdp4IqhO/lHpedG99g+hciNC66XgmPbwlIX1FK0xkIAc9uMOZk
         7vfXDj36P2E5Ix9AJ08yM5DQp7rJX6uPCNeyGFvaU5PCaq6xzKI+a4a5F77z6+Pt+bDX
         V7c/Px054x3OA5KeEvqXFWoj6LdlI45Sp+DiPUoR8Vyk/QzFzgCPZPhoSYf/RDIeZ47k
         Vx3nIT6ydVmjQUsVHIFnV7viejoT453BrsVi2/P4h2N3GUxmL9siSe/YaO1S6BsXZ9Os
         L0WbPLYcPrkzoTePdabCMjWpCbZRhklNXhcQIzTFo5ubwfsTdFTJIPMXUNDpOvjpRNjs
         4JSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
        fh=UV5v686PckNL9k/tsnh3ptjpe3UWiCaDxmn87RXr3gM=;
        b=ogn2BeCL8psq/e9qjnHdLa1GIaJObnbqQqYqZVLo2S63u7opOvwBC4GalODRZqOSEK
         a47Xw3Vw3ZwJ6vOXZ4uqThmzw7t3GpIAEc37cuBNtiJejt4rKnulVXT5QPQI4ZHENPU8
         JEPa2e2HtFmuJSUXKXbRYIN9zqa2G6VpCHxhS+IAi7SIJAMLwuNi/WSS8B66LuAwRQBZ
         kmC9ZcGPMLi7zVqhGGT7+KS0I4jYr/ivYM1YZf4EjxBvThVh3rCYbk2sbsuTLqQjWE1P
         ZN2CAawOyoRxLCliv7paYlcp3XbHsDgNW1+/xq8hx30ce5F04LyQLsUq5Gyw+CyeihsW
         2M8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796728767; x=1797333567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
        b=btOPE5q1/7XbpjfE9cxWW4B1RZ1wYlr5beKt6kXT/+jayMuhFNS70cwyf8YQPPwfHu
         M8v9pb4yg2zm2P6V86y0roxiD8Aj/0zTYzUd+I+D8bh/1CRxYa+fkt2xXSNllQjq1Y7F
         KpJQX9EjX4nBoDrDypEGXRtg+Bi2eY3a3Hbmtwpb1v+faBQbKKVEskQzMORHRC/eNWCC
         QBbl5ZnGGMIM8vJ38DjqrBuEifqfKVkSBdZLwgl+ut/dU5qe2cQp6Ub+pvm95Pes8h0/
         Km9HUCw1yWHb80EmUhCzGhlYpGucTkWO6DDHWdS5wcLrCu3ZeZ7rPUexMhXUI4JcWEaq
         +qBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728767; x=1797333567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=16S62dxiPOWLl0k6zjxLVMu3E8SZlHm7kowD/Grjiyg=;
        b=tOOPbO6GS1JEkLOHWSDJ5IYqH/ednW2Vpzy5CNzI9FJ8t8jkU1cO4IMzKcJhAymR/6
         mbuGIri2NjWReUrKvBzfhDG9PA4HtUP2ndSRnzpUJYMIHspsrMR5k1KRf3hHJzsbxZ2s
         k9DmbC1HsRBCQ7L9Y/8Icifrdmm5r/eiCpiYnBIJ56iQEzQuhHgkVqqtdwddPWpM+KNq
         8r7oeJXBXbNqaFcK79P2i4T8yEWzrFWKJgIBAt8u4JwxDddW9kjRHMNlnaxrpx2TkJcQ
         MUgKmhX9Gb5jezA8YqascOkqJ5JON4b4bUg35WXlhi/T1DkDiQvO4ziaNQtDE9tVd3K9
         jd9Q==
X-Forwarded-Encrypted: i=1; AL+hErGk84gL+iBg/b8OKHTT9OqLKaulp2FGqWF4pwZPgHLArPEDnfSc4NOmi+96ETD3aAMPx8J62QymxE8Nj3lfTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFY4i8IMFj2KQN/l5jQumVKbqGorW8OBIYoIOcOdfiERv+0Y6tY
	wo8rLa4K9CpdAnNaBbkrxVcqtvNKRqqlryIYs+kq+jgKz3VZ4c9jtYIcBdqlr/jVYihXBTp/3HQ
	N9pUGqcHVhI/153uiEmAWF5LWYCoFRct7DWA8fnDJ
X-Gm-Gg: AZFdTZeZWbrjkijj25r27OnI9bR2rPOWPU+blz3+XfRf3nQ42/FL8lnqYH83hVAK8Lf
	hHejCTT4UHIE8/ULUrYC48GnXncL2sbaBpB2kGjH/EY6l/1AYknP7lpsOCm8sp3mut4EEL3HtFc
	LYyQU3d0VHWYdoZ1XuFvEV5HQuCg23TJRoeQxIR1okqkWdQwZLTgs7oDbpsJ9lxYsZ5Ob0xO8t5
	rOnrZ/TxCotggIZoNmVR+Y7riH4vigsbE6naVRd9m6UCimVLuCUHjmSzKTxP4PsPVxGzE9xi4fG
	O2ie5cCnZcFbM2+SXqDa3lVwaj2tvVG4i6O/sIHpYGstfB0KQudD8kpgT6nQAODpgM751CU1ZzS
	Aptd+hlkngioKq5UWciKz0pv+wZyCYKflieDtbYt84DCLDxSPGbzBxbL1h2zGPDxbDuA45yZoCc
	+1T/uNTbh3y29N9yq6GsaET33UvcPN1uzVEdK39dVB3J29hMhKArL6PBU=
X-Received: by 2002:a05:6000:178a:b0:4a9:dcdb:2e11 with SMTP id
 ffacd0b85a97d-4d1eae458c8mr28731388f8f.41.1796728766596; Tue, 08 Dec 2026
 03:19:26 -0800 (PST)
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com> <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
In-Reply-To: <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Tue, 8 Dec 2026 12:19:14 +0100
X-Gm-Features: Aa3M54oRiibi9xxBv_1bqHCHMVkYf3zBRYTfV5y3unwFDQN-JA2GquNKnu0xphA
Message-ID: <CAH5fLgiG4XVhxJ=rma-dyb3+3T8ggaguZEmhOFNNR8a0eP0E4w@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/tyr: get preallocated gpuva before mapping starts
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sunke@kylinos.cn, alvin.sun@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:16=E2=80=AFPM Deborah Brouwer
<deborah.brouwer@collabora.com> wrote:
>
> Currently, it is possible for a page table mapping to succeed, while the
> call to obtain a preallocated gpuva could fail, so that an error is
> returned before gpuvm is updated with the new mapping.
>
> Avoid this scenario by obtaining the preallocated gpuva before the page
> table is modified.
>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
