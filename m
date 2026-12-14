Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224171;
	b=5p0t70EKkktrA3t5P5D01rqR/nwL06gGSmlLc9kTRtFAg48/5FWRiDMz0SxhYA7v1BbV
	 T7K194hQjndYtsXXxpRJ+C22UKTaeGx0sRSh3+2XXGC+eu3dTuEb3BuGqKrb5ccRMbeFA
	 dZBeQXuyZKi5I5EnEEHz5ZIfo5JAF9OxEHEuhEcEunTDc7+AHsRjlR0l/kpHMUgcLqAJJ
	 /9Pp06GyoF7zkIGhfCoMHLXIwPz52i5UOFeQqBnliQBJKUZsrjpPB6uzYIz43JerZpC6V
	 76CXaN8AJYNz0XokEYPJDFCOHPZUyg3PPRYTqAj+KsmW+i3emHUsbkuJXDzQ+OD5qCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PazrnyAwyGavsPSSzx2j0EzNXjJEmpIVoB3W6/6WCIs=;
	b=cNd/2IMfKRoUseeolOdQTur/vnrCxy1OAgHBblKdxzYfcbV+n4NHVE83NjuBicoXkF1U
	 k1vNj3RGUkjtuNFhvjzHdWbkDn6sKXAW26lqy5GRYgYKE3OqRSHbgDRANEax6fJ1qq45c
	 GhZ3c/cuH5Qej5i9nhWzREvjW5xIBHQe1bY9gnToQD8HsvjPg6RlaCQqP5MefSoQ5gTsl
	 WQvE8n/W3UUm5aDzNz9uZqsPxGbEBMPUhoq7ncqYkauZOYiRoW+Y3KUKJyhgVnBQHPNra
	 +74UrFK3SLrb2sHBm9nVEDn4OFIgdQMU6TCvXNUqMlhYYic6RuME7LMpBt4vFaKUF3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x4h+tPoZ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79611606A327
	for <rust-for-linux@vger.kernel.org>; Mon, 14 Dec 2026 04:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79611606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x4h+tPoZ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1242999b3a.0
        for <rust-for-linux@vger.kernel.org>; Sun, 13 Dec 2026 20:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797224171; x=1797828971; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PazrnyAwyGavsPSSzx2j0EzNXjJEmpIVoB3W6/6WCIs=;
        b=x4h+tPoZboARoowO1Ez2cG7PpRuuUSVfXxqx6ilJvPanpb8qNVs43h8Tr+V124KsNp
         kkdgKjgZDn2jWbdl8TVs5f8TK7BlpQ+zLmwzxq0eKr/uAmeqhEdcMP13cmgT2b9Yp37R
         uWesJwe73YpcZXAYVyxhKKX9LrYlxKTZcMeEj2OFN8N2lI4l7Rc7iVAiliCqb/8TAZ/p
         RtyqT7VhOT9zSqLAFf94KbZQ5Wd6aobIrhXy9WE+8GvgqbJFsQKMehWb0xQiBowgCvrI
         ZZ+VjR6qvvbbgM0/Oqdd4hl7pwfr4aVgz74lZIZGbbCUvXHwGO8QHA3hQj1tQi0+V9OY
         PIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797224171; x=1797828971;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PazrnyAwyGavsPSSzx2j0EzNXjJEmpIVoB3W6/6WCIs=;
        b=b1lEvMEFZo8gbwbe0RC9NRAUVYS18ngEwGeJBOZvhEyI6acaSIeW+gUk3FPa9O+iY7
         tOVqKM9Cm3TDa8MFTrePdSqSxlZSu5eHMyD1wRrp72SNxOAn7PsK6y3lIctXqeEpKi/D
         yUZR8vnjl2opO/Vh4T/qBVoc84EZraIhxzizL3FZMUBHjt0asIiZtHpz5ZvnW3u4hQlR
         sCa6MFY+uhMqD2FN/YklYFi5eEUb0g44W2oGj735hSM81f+C6yV7xqV68bWx2OYrpg/o
         MbAfklnukRcQh+/We5uld6/teccuvVqFDm0OPRYjvknKKhpEsJ0/RNvtsqlYcBwgEdah
         W3eQ==
X-Forwarded-Encrypted: i=1; AL+hErHIzcRNz+e3wnaae/tjpzfEa8L7rhgJf0H6S8/GKLqIrG22m9R4I0EpyVhrY5P5tvV8v0bXjBwVACn3i5yjPg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQiKIi+6vQ302kDcE6R5MbrPxQ99yZkKuXdO52SolSk9yUa+n7
	oqAKeNDoFD2//46fhsUPvqvvBgjZMxHnfljgOwojEtcuQ9JW2EJO4XATDWLZfB/qAA8=
X-Gm-Gg: AZFdTZfmyNG3S/OvIQPxOz6Epx54/jfaTfl5bOQ7YfqSavhohKwa2+FFkgqPGBKSzdt
	z4zs7KCGMFvSt73zqfXDaRpa5wlqa3TtPAZnXuR4NYaZksV2CBlmXtUNPykeDh1fvS66XdX+AmP
	5xibE/bcbsb7sZFbLvXCHTMe/kx9d4w3wPhRc3oMmBkIhs+pxFaLW5QoU263i+/+AAONvZPQtj5
	JcO8v9gpgq54hJ6XYiGKyY2Mb+xUKs5fouqQwOPXof2FAT07KTfadl5NoX5VHLOCpKyRItl9VN8
	7VmTaYzt6RvmlGjU56FuGcn4HMMyhrrWziRXVJ3kP5IKrPhtmaNOjchIvw8y53/06SqnJW7545T
	21yPCDdxPqp638NKp4A8dtotEHgeXRuQjAzq37ODsDvHGdaVU6p52fJnBIJBRGEWVWb5in++izV
	lE4ka3yTel47j7gaG1J85fv7IPkkLZhaZujtFu3tnGyx9PggANSRMco/9OwZjdTdEnZ7KuYmhAW
	L7g1q6cVvQAPGUdFvCImBPrU0LzdCsvva2bGKc5VLkQp8zJjlsvOSQDnYBSvfAxkQnXUFQjZaYV
	eWBp3CS3zWkWn3+lN8ol8LqTUAw0Tg==
X-Received: by 2002:a05:6a00:1802:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e983e33111mr3612346b3a.30.1797224170537;
        Sun, 13 Dec 2026 20:56:10 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e413sm2487974b3a.22.2026.12.13.20.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:56:09 -0800 (PST)
Date: Mon, 14 Dec 2026 10:26:07 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Yury Norov <yury.norov@gmail.com>,
	Dirk Behme <dirk.behme@de.bosch.com>,
	Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v4] rust: add a wrapper for the `num_possible_cpus` C
 function
Message-ID: <ax9250MtCDKBY9ij@vireshk-B250M-D3H>
References: <20261030-num-cpus-v4-1-6b59d5470da2@kernel.org>
 <CANiq72nY0jXfbQUH5d1jTTxMSmavwB=nkG4P+h6PLZZwFV7tSA@mail.gmail.com>
X-Mailing-List: rust-for-linux@vger.kernel.org
List-Id: <rust-for-linux.vger.kernel.org>
List-Post: <mailto:rust-for-linux@vger.kernel.org>
List-Help: <mailto:rust-for-linux+help@vger.kernel.org>
List-Subscribe: <mailto:rust-for-linux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rust-for-linux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rust-for-linux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72nY0jXfbQUH5d1jTTxMSmavwB=nkG4P+h6PLZZwFV7tSA@mail.gmail.com>

On 11-12-26, 14:03, Miguel Ojeda wrote:
> On Fri, Oct 30, 2026 at 5:08 PM Andreas Hindborg <a.hindborg@kernel.org> wrote:
> >
> > This function returns the maximum number of CPUs that can be online.
> >
> > Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> > Reviewed-by: Gary Guo <gary@garyguo.net>
> > Assisted-by: LLM
> > Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> 
> Applied to `rust-next` -- thanks everyone!
> 
> Viresh: I am not sure if you wanted me to pick this up given the
> Acked-by (normally you commit these, I believe), but I thought perhaps
> it was due to this coming from a bigger series in earlier versions (?)
> -- please let me know if you prefer that I drop it, thanks!

Thanks Miguel. Please take it via your tree.

-- 
viresh
