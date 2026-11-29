Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948569;
	b=DbC8P9+PByWVWV/8347ErGzM786hfVcyjdWcpn8d8GkmqHk/bQCJnoYwEnslQyCrAPHy
	 KTG2/ZEnoVaOKBiV0f7V3RFgfMAuqRkETDy55sjdXpBtJeeX2BzBZVCvJTfZgzqmTgseu
	 8FQ01bv1sodKQsXBYL30YJ7DNL/VX0UnQgWVUcSWNVwFs8OjoprLO1P7nMpEFieRsY/y9
	 YKQ0yJeeNQhRR/Vo2u0Z75xBRDQEF75n11JM0wwcxrtAFfSkc9SRMGhdod/btr6e11wAn
	 icfkkN2rUv9d2FEsHdgHjHu3gR0TYyBxKr5+aqjJvT9+15goehBH3QHa0fxwLbw8qmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y01TzdfDX9O134LGzXYnR7z5+9uoXb4q+BFcT4NmQU4=;
	b=i8yyygLtiE2VEKLrlu4n5GVHK/IrDLV8BT9RS5cdS+cxqaLVS7aMGyLapM2jU2T6gWs1
	 s6KrR54Jk9prj/ePMJSIStfD/wDb8Puaaw7ffUDE4LVBs7QhgYJF9WZCcUql/Cz/gZIrI
	 WIilwCzx8oWSTD/MabFF/OasrqZnFNO8ICtgqisBsxXInahHp4mzGxzgXfQsZZHGd1KDM
	 /K761+HSG+Dyup3l/hvOZY4M1faQSrjxAExFpOTKIxejDLjaeHj+gQzSeyTXGDFjgknPT
	 3F5WOQOnc7gGT7s8FDmKMQl1Q6TLXltOqRNgsE8xbw1YRUnEXBrFHkaqGaPUBG5ydHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mn+FuIeX;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E86606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 10:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E86606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mn+FuIeX
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a4654add56so64878745e9.2
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 02:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795948568; x=1796553368; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y01TzdfDX9O134LGzXYnR7z5+9uoXb4q+BFcT4NmQU4=;
        b=Mn+FuIeX5hcPf0Sg5RXuiYx7Lz8y0cTcTdDtN/cc9e9ABIc1kFrsRJ4I8os1I/so64
         fgNE64uSANN7fZxjsB72LUwD/JEfJbkmaIMH7mzAgBxq/vmcafxqDCK6uE1BUJ/XM9Ek
         emLMCouU7dJZgB11pU7zWxEwUErqmrkip7ikZNf9xlChsk+DdbyWq0/oOClQQldQQaqd
         hTMF0wlDcQVmV9qqKqpoWD+80hFQAOYo647qb/xJXIvL+gggziBUy0qFxL6qYn0fHkZU
         KpNOZpMGlqNimEioXqjIoDGFzUtTZ5syZZebU9PVJsmlIDRccuPI3Frdfe6I8doYJs7m
         a0lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795948568; x=1796553368;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y01TzdfDX9O134LGzXYnR7z5+9uoXb4q+BFcT4NmQU4=;
        b=rbmvH/EAtQGshZ53LjNbR0E8J1aEwLbDJ06tId/3+JEiM59zwn2xkA+mv6oTtCXDKI
         /5vDOVlXW5chZx5aaA5m4aHkxD5uCPVaXsptBcNCfYkUIgBl1qe2Fql2+on1OkbhArXd
         TsuWDQgBe+gC0QHtsW8r2m+r/qGunybCVFkazgArrGtMj83mBgCKwuMSFVNkl7m0wOdV
         2XvfB00VqIKc4QqMM3Ag6UgSxhGhunnIQFrXmJaI6FyOQj0QAX8mKG20m1VRjBpWP0U5
         NPqJSTzqwD7bM/DwEekxDmZO48PjBEy29i9aHozZOseGbsyBWCz0xtdl4XSudizsJK2e
         0t/Q==
X-Forwarded-Encrypted: i=1; AL+hErFqZKzekciUoprPNDBtDcOfwUUojVu3zgZZcESLGk8HMfZ6OA4RVPrl/X96o2SYabj7DQ2o2+ZCPygQDIKNYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+O/k6u8i3Y+rKlFDXwfEMeUQSLOlQIXWNpWtXcgds/QIP6HKzg
	tk92d+vEGE4WVcDqrBxf65Se2HHBCCW4ROgSfHTfKjBrF4tAHtsjwnIVUk1spsdte3MfJhmsJ72
	gr7TOcS/uSMbIl/3zhg==
X-Received: from wmxt14-n1.prod.google.com ([2002:a05:600d:864e:10b0:4bb:5dac:6e16])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:5251:b0:4a1:f8cb:7d70 with SMTP id 5b1f17b1804b1-4bb8881e837mr563099235e9.24.1795948567687;
 Sun, 29 Nov 2026 02:36:07 -0800 (PST)
Date: Sun, 29 Nov 2026 10:36:06 +0000
In-Reply-To: <20261128194856.53717-1-adhyanshverma2010@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128175608.27768-1-adhyanshverma2010@gmail.com> <20261128194856.53717-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129103606.919054-1-aliceryhl@google.com>
Subject: Re: [PATCH v3] rust_binder: rollback freeze listener state on
 BR_FROZEN_BINDER write failure
From: Alice Ryhl <aliceryhl@google.com>
To: Adhyansh Verma <adhyanshverma2010@gmail.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Carlos Llamas <cmllamas@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I don't think we should take this patch: in general, -EFAULT from an
illegal userspace buffer is fatal in Binder and we don't need to recover
from it.

See also: https://lore.kernel.org/r/20261129103508.897811-1-aliceryhl@google.com

Alice
