Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795948577;
	b=R6/RvoTGakOEpJtxezwopyLj25nVEy6tYWrsQpp3VoqkpkVl5bDComuSeVp19qipW2IH
	 fCFUHx5tiaseoioRaIHWJ4OI3eakGtoGrAEqKiLLsKbGYh6zjaSUDvVH8pXwaRSGg/6WP
	 M3zvp1dDRTzvzgP6KZO/9w4I1GvGZZd0pSBbQeqRyKttEIZ6Ds2gnSBbmjDpjENb9aVb/
	 UC6We6qIijQU2QpQit/pYGsISOa4SphX/SqQDmXCU2q3C02zL4W+NX1tRXSbDZtBECYsy
	 DBpKEURwGYMgajAOz6jbttlJuO6Br1m0+7KkRVq1dMDkKoiWoGoRlkZV6HyH7RvqPGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y01TzdfDX9O134LGzXYnR7z5+9uoXb4q+BFcT4NmQU4=;
	b=ud0KbPTLnYdTk6UkcjafNb2hMj3BmHewfLvjwWlYpxEPDTAYoERfRbnthEU38ZbkasnN
	 RbJ8byhn1Uqd6/wi9KwL5uGWP4E1MYxiKZWIZMQn4CerqYUWF8T9FkX+ePeLoZYCjiA6G
	 Ba1LPIZ4kbnImi5DkX9oYB+E6OPyX5kJ9DUj7RrPLfsXw/L+UJ1rfBBu/pJRgAKshnLW5
	 WIO9pX8Wo2kRrH+FXHPxjahiUQ4sYRsDJJUHGAQGaeqpiD9C+pN9yW9jhekOLeHS/8jWe
	 IgQLSsFD5402jPT6rtpIGz3Qi+mpOUGWa/NHpk1XeDN/CT/xLirfNMRv73/iLBcJ1Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="a96tszR/";
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED410606A31C
	for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 10:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED410606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a96tszR/
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso59662095e9.2
        for <rust-for-linux@vger.kernel.org>; Sun, 29 Nov 2026 02:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795948575; x=1796553375; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y01TzdfDX9O134LGzXYnR7z5+9uoXb4q+BFcT4NmQU4=;
        b=a96tszR/GJ2vZJ3kdpGmZBRZ1Rcorv3Ks7cEZ6rOlV0eNKFbGHI7Co9PWMiyPA4HSs
         RGsFFCV52RfL4H//EPxZoEfnvt8tixmvloWn0Nd17Y54tEv+uMifwRT38iPY9isgp+OB
         Jb5ujbiypJGO7N3p0N5sULleKTcJGf67wtHrNSf1ZyADhv+XdlP9FnGAC3KFgoHvVWgP
         iBVkIv96Sn85oAauhq7mCs64ttJOXJdy8ytAeJflFXp0QnZ5LC6ioInttsBv0KxN91XD
         KK/HEDaN/65FcfRPp359M6zjf1XPf2j1Xilg+5IfJhDUTX6bgT+Fpf6XRauHEW8nrirT
         fk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795948575; x=1796553375;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y01TzdfDX9O134LGzXYnR7z5+9uoXb4q+BFcT4NmQU4=;
        b=lB2uHYV6BtOvE+QyiUIY+Wdy4vZTAAfGJt8CBPbwxCecoHs/UPvjKVOjWwKlt5xV3u
         xUJ/FyMIxS4gXhEBAlXguiDguWXgmubMRpF5aCnjVKS7oWz9RbasiJaUL3DlqzXfE8V0
         Ib8ThAvwXbbd4ZL9952k1/QAKKFTkxjMAF6oZOwNfJamkJew9O+nSgRz6QcdQKcJ1tfb
         K7EdfSaGyk+kHUkuZUPEOoi0P+GzS20IGYdIVuBEKr7WmNNqkSXID6K1X3vLWs1yKRIZ
         fxDc5xnxzEMpDlXh9qjyi/SvGP+cZi/LKznbGUszMn6oxLselpRGeTGWK/y7ixxRBiQ9
         RTrw==
X-Forwarded-Encrypted: i=1; AL+hErGiJOY11PBBj5XHQI2bO75cFmc43djtVtyxf7Ej2FHkXR5bErkmF+/BjWGwXXf3XOM72XpxTFyBiYJFlSPDqg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9RE5hLkIyobK/gstAotJ6nOY4o/yyNQZfEL75XGWMGE8UNPvvC
	omLe0DwEOKjbT9eSgDtGsiD0/fksQEJAh828kb4tLajwZVeHgarEwEkGwTt0YpxCsw18sRfAaOT
	2Ylozy9StcPA+W8h85A==
X-Received: from wmqb19.prod.google.com ([2002:a05:600c:4e13:b0:4a2:677:24c])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:a088:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bb8880b7bamr548953675e9.18.1795948575010;
 Sun, 29 Nov 2026 02:36:15 -0800 (PST)
Date: Sun, 29 Nov 2026 10:36:13 +0000
In-Reply-To: <20261128172738.11747-1-adhyanshverma2010@gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128154528.145825-1-adhyanshverma2010@gmail.com> <20261128172738.11747-1-adhyanshverma2010@gmail.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129103614.919497-1-aliceryhl@google.com>
Subject: Re: [PATCH v2] rust_binder: rollback delivered_deaths and requeue on
 death notification write failure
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
